<?php

session_start();
ob_start();

$config = require __DIR__.'/config.php';
require_once __DIR__.'/db.php';

try {
  $conn = create_db_connection($config["db"]);
//$conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

} catch (PDOException $e) {
  die($e->getMessage());
}

// Check early if request is targeting admin panel (bypass cache on admin and clear cache on mutations)
$reqPath = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH) ?: '/';
$bootStatic = deepsmm_cache_remember('boot_static', 120, function () use ($conn) {
  $settingsStmt = $conn->prepare("SELECT * FROM settings WHERE id=:id");
  $settingsStmt->execute(["id" => 1]);

  $generalStmt = $conn->prepare("SELECT * FROM General_options WHERE id=:id");
  $generalStmt->execute(["id" => 1]);

  $decorationStmt = $conn->prepare("SELECT * FROM decoration WHERE id=:id");
  $decorationStmt->execute(["id" => 1]);

  $panelStmt = $conn->prepare("SELECT * FROM panel_info WHERE panel_id=:id");
  $panelStmt->execute(["id" => 1]);

  $currStmt = $conn->prepare("SELECT * FROM currencies");
  $currStmt->execute();

  return [
    'settings' => $settingsStmt->fetch(PDO::FETCH_ASSOC) ?: [],
    'general' => $generalStmt->fetch(PDO::FETCH_ASSOC) ?: [],
    'decoration' => $decorationStmt->fetch(PDO::FETCH_ASSOC) ?: [],
    'panel' => $panelStmt->fetch(PDO::FETCH_ASSOC) ?: [],
    'currencies_all' => $currStmt->fetchAll(PDO::FETCH_ASSOC) ?: [],
  ];
});

$settings = $bootStatic['settings'];
$general = $bootStatic['general'];
$decoration = $bootStatic['decoration'];
$panel = $bootStatic['panel'];
$currenciesAll = $bootStatic['currencies_all'];
$GLOBALS['__deepsmm_currencies_all'] = $currenciesAll;

$adminSlug = $settings['oldadminname'] ?? 'admin';
$isAdminRequest = ($reqPath === '/' . $adminSlug || strpos($reqPath, '/' . $adminSlug . '/') === 0);
if ($isAdminRequest) {
  $GLOBALS['__deepsmm_bypass_cache'] = true;
  if ($_SERVER['REQUEST_METHOD'] !== 'GET' || !empty($_GET)) {
    deepsmm_cache_clear();
  }
  // Refresh settings fresh for admin view
  $settingsStmt = $conn->prepare("SELECT * FROM settings WHERE id=:id");
  $settingsStmt->execute(["id" => 1]);
  $settings = $settingsStmt->fetch(PDO::FETCH_ASSOC) ?: $settings;
  $generalStmt = $conn->prepare("SELECT * FROM General_options WHERE id=:id");
  $generalStmt->execute(["id" => 1]);
  $general = $generalStmt->fetch(PDO::FETCH_ASSOC) ?: $general;
  $decorationStmt = $conn->prepare("SELECT * FROM decoration WHERE id=:id");
  $decorationStmt->execute(["id" => 1]);
  $decoration = $decorationStmt->fetch(PDO::FETCH_ASSOC) ?: $decoration;
  $panelStmt = $conn->prepare("SELECT * FROM panel_info WHERE panel_id=:id");
  $panelStmt->execute(["id" => 1]);
  $panel = $panelStmt->fetch(PDO::FETCH_ASSOC) ?: $panel;
  $currStmt = $conn->prepare("SELECT * FROM currencies");
  $currStmt->execute();
  $currenciesAll = $currStmt->fetchAll(PDO::FETCH_ASSOC) ?: $currenciesAll;
  $GLOBALS['__deepsmm_currencies_all'] = $currenciesAll;
}

$currenciesByCode = [];
$currencies = [];
$offline_currencies = [];
foreach ($currenciesAll as $cRow) {
  $currenciesByCode[$cRow['currency_code']] = $cRow;
  if ((int)$cRow['is_enable'] === 1) {
    $currencies[] = $cRow;
    if ((int)$cRow['id'] !== 1) {
      $offline_currencies[] = $cRow;
    }
  }
}

function get_currency_hash($code){
  global $currenciesByCode;
  return $currenciesByCode[$code]["currency_hash"] ?? null;
}

function is_user_currency_enable($currency_code){
  global $currenciesByCode;
  return isset($currenciesByCode[$currency_code]) ? $currenciesByCode[$currency_code]["is_enable"] : null;
}

$loggedUserRow = null;
if( !empty($_COOKIE["u_id"]) && !empty($_COOKIE["u_login"]) && !empty($_COOKIE["u_password"]) ):

  $stmt = $conn->prepare("SELECT * FROM clients WHERE client_id=:id");
  $stmt->execute(array("id"=>$_COOKIE["u_id"] ));
  $row = $stmt->fetch(PDO::FETCH_ASSOC);
  
  $password = $row["password"] ?? null;

  if( $row && @$_COOKIE["u_password"] == $password ):
    $loggedUserRow = $row;
    $_SESSION["msmbilisim_userlogin"]      = 1;
    $_SESSION["msmbilisim_userid"]         = $row["client_id"];
    $_SESSION["msmbilisim_userpass"]       = $row["password"];
      if( !empty($access["admin_access"]) ):
        $_SESSION["msmbilisim_adminlogin"] = 1;
$_SESSION["currency_hash"] = get_currency_hash($row["currency_type"]);


if(empty($_COOKIE["currency_hash"])){
    $_SESSION["currency_hash"] = get_currency_hash($row["currency_type"]);
    setcookie("currency_hash",get_currency_hash($row["currency_type"]),strtotime('+28 days'),'/',null,null,true);
}
      endif;
  else:
    unset($_SESSION["msmbilisim_userlogin"]);
    unset($_SESSION["msmbilisim_userid"]);
    unset($_SESSION["msmbilisim_userpass"]);
    unset($_SESSION["msmbilisim_adminlogin"]);
    unset($_SESSION);
    setcookie("u_id", $row["client_id"] ?? '', time()-(60*60*24*7), '/', null, null, true );
    setcookie("u_password", $row["password"] ?? '', time()-(60*60*24*7), '/', null, null, true );
    setcookie("u_login", 'ok', time()-(60*60*24*7), '/', null, null, true );
    setcookie("currency_hash",get_currency_hash($row["currency_type"] ?? ''),time() - (60*60*24*7),'/',null,null,true);
    session_destroy();
  endif;

endif;

$admin = [];
if( !empty($_COOKIE["a_id"]) && !empty($_COOKIE["a_login"]) && !empty($_COOKIE["a_password"]) ):

  $adminStmt  = $conn->prepare("SELECT * FROM admins WHERE admin_id=:id");
  $adminStmt  ->execute(array("id"=>$_COOKIE["a_id"] ));
  $admin      = $adminStmt->fetch(PDO::FETCH_ASSOC);
  $access     = json_decode($admin["access"] ?? '',true);
  $password   = $admin["password"] ?? null;

  if( $admin && @$_COOKIE["a_password"] == $password ):
    $_SESSION["msmbilisim_adminslogin"]     = 1;
    $_SESSION["msmbilisim_adminid"]         = $admin["admin_id"];
    $_SESSION["msmbilisim_adminpass"]       = $admin["password"];
      if( !empty($access["admin_access"]) ):
        $_SESSION["msmbilisim_adminlogin"] = 1;
      endif;
  else:
    unset($_SESSION["msmbilisim_adminlogin"]);
    unset($_SESSION["msmbilisim_adminid"]);
    unset($_SESSION["msmbilisim_adminpass"]);
    unset($_SESSION["msmbilisim_adminlogin"]);
    unset($_SESSION);
    setcookie("a_id", $admin["admin_id"] ?? '', time()-(60*60*24*7), '/', null, null, true );
    setcookie("a_password", $admin["password"] ?? '', time()-(60*60*24*7), '/', null, null, true );
    setcookie("a_login", 'ok', time()-(60*60*24*7), '/', null, null, true );
    session_destroy();
  endif;

endif;

define('THEME', $settings["site_theme"]);

$loader   = new Twig_Loader_Filesystem(__DIR__.'/views/'.THEME);
$twig     = new Twig_Environment($loader, [
  'autoescape' => false,
  'cache' => deepsmm_cache_dir() . DIRECTORY_SEPARATOR . 'twig',
  'auto_reload' => true,
]);

if ($loggedUserRow === null && !empty($_SESSION["msmbilisim_userid"])) {
  $uStmt = $conn->prepare("SELECT * FROM clients WHERE client_id=:id");
  $uStmt->execute(["id" => $_SESSION["msmbilisim_userid"]]);
  $loggedUserRow = $uStmt->fetch(PDO::FETCH_ASSOC) ?: null;
}

if ($loggedUserRow) {
  $row = $loggedUserRow;
  if(is_user_currency_enable($row["currency_type"]) == "0"){
    $update = $conn->prepare("UPDATE clients SET currency_type=:currency_type WHERE client_id=:id ");
    $update->execute(array("id"=>$row["client_id"],"currency_type"=>$settings["site_base_currency"]));
    $row["currency_type"] = $settings["site_base_currency"];
  }
  if($settings["site_currency_converter"] == "0" && $row["currency_type"] !== $settings["site_base_currency"]){
    $update = $conn->prepare("UPDATE clients SET currency_type=:currency_type WHERE client_id=:id ");
    $update->execute(array("id"=>$row["client_id"],"currency_type"=>$settings["site_base_currency"]));
    $row["currency_type"] = $settings["site_base_currency"];
  }
  $user = $row;
} else {
  $user = [];
}

$user['auth'] = $_SESSION["msmbilisim_userlogin"] ?? null;
if( ($user["auth"] ?? null) != 1 && strpos($reqPath, '/resetpassword') === 0 && !empty($route[1]) ):
  $uStmt = $conn->prepare("SELECT * FROM clients WHERE passwordreset_token=:id");
  $uStmt->execute(array("id"=> $route[1] ));
  $user = $uStmt->fetch(PDO::FETCH_ASSOC) ?: $user;
endif;

if (empty($admin) && !empty($_SESSION["msmbilisim_adminid"])) {
  $adminStmt = $conn->prepare("SELECT * FROM admins WHERE admin_id=:id");
  $adminStmt->execute(array("id"=>$_SESSION["msmbilisim_adminid"] ));
  $admin = $adminStmt->fetch(PDO::FETCH_ASSOC) ?: [];
}
if (!empty($admin)) {
  $admin['auth']   = $_SESSION["msmbilisim_adminslogin"] ?? null;
  $admin["access"] = is_array($admin["access"] ?? null) ? $admin["access"] : json_decode($admin["access"] ?? '',true);
} else {
  $admin = ['auth' => $_SESSION["msmbilisim_adminslogin"] ?? null, 'access' => []];
}

$currencies_item = "";
for($i = 0;$i < count($currencies);$i++){
  $x = $currencies[$i];
  $currency_code = $x["currency_code"];
  $currency_sym = $x["currency_symbol"];
  if($currency_code != ($user["currency_type"] ?? null)){
    $currencies_item .= '<li class="balance-dropdown__item">
<a href="javascript:void(0)" class="currencies-item balance-dropdown__link" data-rate-key="'.$currency_code.'" data-rate-symbol="'.$currency_sym.'">'.$currency_code.' '.$currency_sym.'</a></li>';
  }
}

$offline_currencies_item = "";
$offline_currencies_item_with_li = "";
for($i = 0;$i < count($offline_currencies);$i++){
  $x = $offline_currencies[$i];
  $currency_code = $x["currency_code"];
  $currency_sym = $x["currency_symbol"];
  $offline_currencies_item .= '<a class="dropdown-item" href="service/'.$currency_code.'">'.$currency_code.' '.$currency_sym.'</a>';
  $offline_currencies_item_with_li .= '<li><a class="dropdown-item" href="service/'.$currency_code.'">'.$currency_code.' '.$currency_sym.'</a></li>';
}

foreach ( glob(__DIR__.'/helper/*.php') as $helper ) {
  require $helper;
}

foreach ( glob(__DIR__.'/classes/*.php') as $class ) {
  require $class;
}

$currencies_array = get_currencies_array("all");

$timezones  = [
    
  ["label"=>"(UTC -12:00) Baker/Howland Island","timezone"=>"-54000"],
  ["label"=>"(UTC -11:00) Niue","timezone"=>"-50400"],
  ["label"=>"(UTC -10:00) Hawaii-Aleutian Standard Time, Cook Islands, Tahiti","timezone"=>"-46800"],
  ["label"=>"(UTC -9:30) Marquesas Islands","timezone"=>"-45000"],
  ["label"=>"(UTC -9:00) Alaska Standard Time, Gambier Islands","timezone"=>"-43200"],
  ["label"=>"(UTC -8:00) Pacific Standard Time, Clipperton Island","timezone"=>"-39600"],
  ["label"=>"(UTC -7:00) Mountain Standard Time","timezone"=>"-36000"],
  ["label"=>"(UTC -6:00) Central Standard Time","timezone"=>"-32400"],
  ["label"=>"(UTC -5:00) Eastern Standard Time, Western Caribbean Standard Time","timezone"=>"-28800"],
  ["label"=>"(UTC -4:30) Venezuelan Standard Time","timezone"=>"-27000"],
  ["label"=>"(UTC -4:00) Atlantic Standard Time, Eastern Caribbean Standard Time","timezone"=>"-25200"],
  ["label"=>"(UTC -3:30) Newfoundland Standard Time","timezone"=>"-23400"],
  ["label"=>"(UTC -3:00) Argentina, Brazil, French Guiana, Uruguay","timezone"=>"-21600"],
  ["label"=>"(UTC -2:00) South Georgia/South Sandwich Islands","timezone"=>"-18000"],
  ["label"=>"(UTC -1:00) Azores, Cape Verde Islands","timezone"=>"-14400"],
  ["label"=>"(UTC) Greenwich Mean Time, Western European Time","timezone"=>"-10800"],
  ["label"=>"(UTC +1:00) Central European Time, West Africa Time","timezone"=>"-7200"],
  ["label"=>"(UTC +2:00) Central Africa Time, Eastern European Time, Kaliningrad Time","timezone"=>"-3600"],
  ["label"=>"(UTC +3:00) Moscow Time, East Africa Time, Arabia Standard Time","timezone"=>"0"],
  ["label"=>"(UTC +3:30) Iran Standard Time","timezone"=>"1800"],
  ["label"=>"(UTC +4:00) Azerbaijan Standard Time, Samara Time","timezone"=>"3600"],
  ["label"=>"(UTC +4:30) Afghanistan","timezone"=>"5400"],
  ["label"=>"(UTC +5:00) Pakistan Standard Time, Yekaterinburg Time","timezone"=>"7200"],
  ["label"=>"(UTC +5:30) Indian Standard Time, Sri Lanka Time","timezone"=>"9000"],
  ["label"=>"(UTC +5:45) Nepal Time","timezone"=>"9900"],
  ["label"=>"(UTC +6:00) Bangladesh Standard Time, Bhutan Time, Omsk Time","timezone"=>"10800"],
  ["label"=>"(UTC +6:30) Cocos Islands, Myanmar","timezone"=>"12600"],
  ["label"=>"(UTC +7:00) Krasnoyarsk Time, Cambodia, Laos, Thailand, Vietnam","timezone"=>"14400"],
  ["label"=>"(UTC +8:00) Australian Western Standard Time, Beijing Time, Irkutsk Time","timezone"=>"18000"],
  ["label"=>"(UTC +8:45) Australian Central Western Standard Time","timezone"=>"20700"],
  ["label"=>"(UTC +9:00) Japan Standard Time, Korea Standard Time, Yakutsk Time","timezone"=>"21600"],
  ["label"=>"(UTC +9:30) Australian Central Standard Time","timezone"=>"23400"],
  ["label"=>"(UTC +10:00) Australian Eastern Standard Time, Vladivostok Time","timezone"=>"25200"],
  ["label"=>"(UTC +10:30) Lord Howe Island","timezone"=>"27000"],
  ["label"=>"(UTC +11:00) Srednekolymsk Time, Solomon Islands, Vanuatu","timezone"=>"28800"],
  ["label"=>"(UTC +11:30) Norfolk Island","timezone"=>"30600"],
  ["label"=>"(UTC +12:00) Fiji, Gilbert Islands, Kamchatka Time, New Zealand Standard Time","timezone"=>"32400"],
  ["label"=>"(UTC +12:45) Chatham Islands Standard Time","timezone"=>"35100"],
  ["label"=>"(UTC +13:00) Samoa Time Zone, Phoenix Islands Time, Tonga","timezone"=>"36000"],
  ["label"=>"(UTC +14:00) Line Islands","timezone"=>"39600"]
];