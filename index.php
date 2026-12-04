<?php
header_remove("X-Powered-By");
define("BASEPATH", TRUE);
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\SMTP;
use PHPMailer\PHPMailer\Exception;

require __DIR__ . '/vendor/autoload.php';
$mail = new PHPMailer(true);
require __DIR__ . '/app/init.php';
$first_route = explode('?', $_SERVER["REQUEST_URI"]);
$gets = explode('&', $first_route[1]);
foreach ($gets as $get) {
  $get = explode('=', $get);
  $_GET[$get[0]] = $get[1];
}

//require __DIR__.'/logger.php';
// Primary colors and settings
$pc_1 = $settings['pc_1'];
$pc_2 = $settings['pc_2'];
$ph   = $settings['ph'];
$pd   = $settings['pd'];

// Secondary colors and settings
$sc_1 = $settings['sc_1'];
$sc_2 = $settings['sc_2'];
$sh   = $settings['sh'];
$sd   = $settings['sd'];
// Admin font
$adminFont = $settings['admin_font'] ?? 'Inter';
$adminFontType = $settings['admin_font_type'] ?? 'sans-serif';
$adminFontUrlPart = str_replace(' ', '+', $adminFont);
$adminFontImport = "@import url('//fonts.googleapis.com/css2?family={$adminFontUrlPart}:ital,wght@0,400;0,700&display=swap');";

$domain = $_SERVER['SERVER_NAME'];
$panel_master = $conn->prepare("SELECT * FROM panel_master WHERE panel_domain = :domain LIMIT 1");
$panel_master->execute(["domain" => $domain]);
$panel_master = $panel_master->fetch(PDO::FETCH_ASSOC);
$amountINR = $panel_master["razorpay_payment_amount"];
$rentaladmin = $settings['oldadminname'];
$routes = array_filter(explode('/', $first_route[0]));

if (SUBFOLDER === true) {
  array_shift($routes);
  $route = $routes;
} else {
  foreach ($routes as $index => $value):
    $route[$index - 1] = $value;
  endforeach;
}
$panel_orders = deepsmm_cache_remember('panel_orders_count', 60, function () {
  return countRow(["table" => "orders"]);
});

if (!empty($_GET["lang"])) {
  $requested_lang = preg_replace('/[^a-zA-Z0-9_\-]/', '', $_GET["lang"]);
  $valid_lang = null;
  if (file_exists('app/language/' . $requested_lang . '.php')) {
    $valid_lang = $requested_lang;
  } elseif (file_exists('app/language/it.php')) {
    $valid_lang = 'it';
  } else {
    $valid_lang = 'en';
  }

  $_SESSION["lang"] = $valid_lang;
  setcookie("site_lang", $valid_lang, time() + (365 * 86400), "/", null, null, false);
  if (!empty($user['client_id'])) {
    $up_lang = $conn->prepare("UPDATE clients SET lang=:lang WHERE client_id=:id");
    $up_lang->execute(["lang" => $valid_lang, "id" => $user["client_id"]]);
    $user["lang"] = $valid_lang;
  }

  // Preserve current page when switching language
  $req_uri = strtok($_SERVER["REQUEST_URI"], '?');
  $q_params = $_GET;
  unset($q_params["lang"]);
  $new_qs = !empty($q_params) ? ('?' . http_build_query($q_params)) : '';
  header("Location: " . $req_uri . $new_qs);
  exit;
}

// Determine current language
if (!empty($user['auth']) && $user['auth'] == 1 && !empty($user['lang']) && file_exists('app/language/' . $user['lang'] . '.php')) {
  $language = $user['lang'];
} elseif (!empty($_SESSION["lang"]) && file_exists('app/language/' . $_SESSION["lang"] . '.php')) {
  $language = $_SESSION["lang"];
} elseif (!empty($_COOKIE["site_lang"]) && file_exists('app/language/' . $_COOKIE["site_lang"] . '.php')) {
  $language = $_COOKIE["site_lang"];
  $_SESSION["lang"] = $language;
} else {
  $language = 'it';
  if (!file_exists('app/language/' . $language . '.php')) {
    $language = 'en';
  }
}

if (!file_exists('app/language/' . $language . '.php')) {
  $language = 'en';
}

include 'app/language/' . $language . '.php';
$selectedLang = $language;
$_SESSION["lang"] = $selectedLang;

if($selectedLang == "ar"){
  $body_rtl = "body-rtl";
  $table_rtl = "table-rtl";
} else {
  $body_rtl = "";
  $table_rtl = "";
}

$langRowsAll = deepsmm_cache_remember('languages_all', 120, function () use ($conn) {
  return $conn->query("SELECT * FROM languages")->fetchAll(PDO::FETCH_ASSOC) ?: [];
});
$selectedLangName = '';
foreach ($langRowsAll as $lr) {
  if (($lr['language_code'] ?? '') === $selectedLang) {
    $selectedLangName = $lr['language_name'];
    break;
  }
}

if (!isset($route[0]) && $_SESSION["msmbilisim_userlogin"] == true) {
  $route[0] = "dashboard";
  $routeType = 0;
} elseif (!isset($route[0]) && $_SESSION["msmbilisim_userlogin"] == false) {
  
  if ($settings["homepage"] === "custom") {
    include 'app/views/landing_page.php';
    exit;
  } else {
    $route[0] = "auth";
  }

  $routeType = 1;
}
 elseif ($route[0] == "auth" && $_SESSION["msmbilisim_userlogin"] == false) {
  $routeType = 1;
} else {
  $routeType = 0;
}


$pageshh = $_SERVER["REQUEST_URI"];
$pageshh2 = $_SERVER['HTTP_HOST'];

$link = (isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] === 'on' ?

  "https" : "http") . "://" . $_SERVER['HTTP_HOST'] .

  $_SERVER['REQUEST_URI'];



$pageurl = $link;






$guardBoot = deepsmm_cache_remember('index_guard_boot', 120, function () use ($conn) {
  $ips = $conn->query("SELECT ip_address FROM blacklisted_ips")->fetchAll(PDO::FETCH_COLUMN) ?: [];
  $pr = $conn->prepare("SELECT paidRent FROM admin_constants WHERE id=?");
  $pr->execute([1]);
  return [
    'blacklisted_ips' => $ips,
    'paid_rent' => $pr->fetchColumn(),
  ];
});

$blacklistedIPs = $guardBoot['blacklisted_ips'];
$user_ip = $_SERVER['REMOTE_ADDR'];

if (in_array($user_ip, $blacklistedIPs)) :
    include 'app/views/access_denied.php';
    exit();
endif;


if (route(0) != "$rentaladmin" && $settings["site_maintenance"] == 1):
  include 'app/views/maintenance.php';
  exit();
endif;

$paidRent = $guardBoot['paid_rent'];

if (!$paidRent && route(0) != "$rentaladmin") {
  include 'app/views/suspended.php';
  exit();
}


if ($settings["service_list"] == 2):
  $serviceList = 1;
endif;

require controller($route[0]);
if ($settings["snow_effect"] == 1) {
  $snow_effect = true;
}
if ($settings["recaptcha"] == 1) {
  $captcha = false;
} elseif (($settings["recaptcha"] == 2 && (route(0) == "signup" || route(0) == "resetpassword")) || $_SESSION["recaptcha"]) {
  $captcha = true;
}

if ($settings["resetpass_page"] == 2) {
  $resetPage = true;
}

if ($settings["register_page"] == 2) {
  $Signup = true;
}

if ($settings["childpanel_selling"] == 2) {
  $ChildPanel = true;
}

if ($settings["referral_status"] == 2) {
  $affiliatessystem = true;
}
if ($settings["promotion"] == 2) {
  $Promotion = true;
}
if ($general["updates_show"] == 2) {
  $updates = true;
}
if (route(0) == "auth"):
  $active_menu = route(1);
else:
  $active_menu = route(0);
endif;
if (route(0) != "$rentaladmin" && route(0) != "ajax_data") {
  $languages = array_values(array_filter($langRowsAll, function ($l) {
    return (int)($l['language_type'] ?? 0) === 2;
  }));
  $languagesL = [];
  foreach ($languages as $language) {
    $l["name"] = $language["language_name"];
    $l["code"] = $language["language_code"];
    if ($_SESSION["lang"] && $language["language_code"] == $_SESSION["lang"]) {
      $l["active"] = 1;
    } elseif (!$_SESSION["lang"]) {
      $l["active"] = $language["default_language"];
    } else {
      $l["active"] = 0;
    }
    array_push($languagesL, $l);
  }

  if (!$templateDir) {
    $templateDir = route($routeType);
  }
  if ($templateDir == "login" || $templateDir == "register"):
    $contentGet = "auth";
  else:
    $contentGet = $templateDir;
  endif;

  $siteContentCache = deepsmm_cache_remember('index_site_content', 120, function () use ($conn) {
    $pagesRows = $conn->query("SELECT * FROM pages")->fetchAll(PDO::FETCH_ASSOC) ?: [];
    $pagesByGet = [];
    foreach ($pagesRows as $pr) {
      $pagesByGet[$pr['page_get']] = $pr;
    }

    $blogsRows = $conn->query("SELECT * FROM blogs")->fetchAll(PDO::FETCH_ASSOC) ?: [];
    $blogsActive = [];
    $blogsByGet = [];
    foreach ($blogsRows as $br) {
      $blogsByGet[$br['blog_get']] = $br;
      if ((int)($br['status'] ?? 0) === 1) {
        $blogsActive[] = $br;
      }
    }

    $menusRows = $conn->query("SELECT * FROM menus ORDER BY menu_line ASC")->fetchAll(PDO::FETCH_ASSOC) ?: [];
    $menusInternal = [];
    $menusExternal = [];
    foreach ($menusRows as $mr) {
      if (($mr['visible'] ?? '') === 'Internal') {
        $menusInternal[] = $mr;
      } elseif (($mr['visible'] ?? '') === 'External') {
        $menusExternal[] = $mr;
      }
    }

    $lastOrder = $conn->query("SELECT * FROM orders ORDER BY order_id DESC LIMIT 1")->fetchAll(PDO::FETCH_ASSOC) ?: [];
    $newsRows = $conn->query("SELECT * FROM news ORDER BY news_date DESC")->fetchAll(PDO::FETCH_ASSOC) ?: [];
    $intRows = $conn->query("SELECT * FROM integrations WHERE status=2")->fetchAll(PDO::FETCH_ASSOC) ?: [];

    return [
      'pages_by_get' => $pagesByGet,
      'blogs_active' => $blogsActive,
      'blogs_by_get' => $blogsByGet,
      'menus_internal' => $menusInternal,
      'menus_external' => $menusExternal,
      'last_order' => $lastOrder,
      'news' => $newsRows,
      'integrations' => $intRows,
    ];
  });

  $content = $siteContentCache['pages_by_get'][$contentGet] ?? [];
  $pageactive = $content["page_status"] ?? null;
  $seo_description = $content["seo_description"] ?? null;
  $seo_title = $content["seo_title"] ?? null;
  $seo_keywords = $content["seo_keywords"] ?? null;
  $content1 = $content["page_content"] ?? null;
  $content2 = $content["page_content2"] ?? null;

  if ($pageactive == 1) {
    $PageText = true;
  }

  $blogGet = $route[1] ?? '';
  $blog = $siteContentCache['blogs_by_get'][$blogGet] ?? [];
  $blogcontent = $blog["content"] ?? null;
  $blogtitle = $blog["title"] ?? null;
  $blogimage = $blog["image_file"] ?? null;

  $blogs = $siteContentCache['blogs_active'];

  if (is_array($user) && $user["auth"]):

    $menus = $siteContentCache['menus_internal'];
    $menuslug = $menus["slug"] ?? null;
    
    for($i = 0; $i < count($menus); $i++){
        $menu_lang_name = json_decode($menus[$i]["menu_name_lang"],1)[$user["lang"]] ?? null;
        if(!$menu_lang_name){
          $menus[$i]["menu_name"] = $menus[$i]["name"];
        } else {
          $menus[$i]["menu_name"] = $menu_lang_name;
        }
    }

    $panel_info = [$panel];

  else:

    $menus = $siteContentCache['menus_external'];
    $menuslug = $menus["slug"] ?? null;
    
    for($i = 0; $i < count($menus); $i++){
        $menu_lang_name = json_decode($menus[$i]["menu_name_lang"],1)[$selectedLang] ?? null;
        if(!$menu_lang_name){
          $menus[$i]["menu_name"] = $menus[$i]["name"];
        } else {
          $menus[$i]["menu_name"] = $menu_lang_name;
        }
    }
    
  endif;
  $allorders = $siteContentCache['last_order'];
  $totalorder = "1";
  $news = $siteContentCache['news'];


  $panel_orders_pattern = json_decode($settings["panel_orders_pattern"], true);

  $order_count = $panel_orders_pattern["panel_orders_prefix"] . $settings["panel_orders"] . $panel_orders_pattern["panel_orders_suffix"];


  if (is_array($user) && $user["auth"]):

    $bid_from_db = $user["broadcast_id"] ?? null;

    $user["balance"] = format_amount_string(
      $user["currency_type"],
      from_to($currencies_array, $settings["site_base_currency"], $user["currency_type"], $user["balance"])
    );
    $user["spent"] = format_amount_string($user["currency_type"], from_to($currencies_array, $settings["site_base_currency"], $user["currency_type"], $user["spent"]));

  endif;

  $startYear = 2021;
  $currentYear = date('Y');
  $copyright_year = $startYear . '-' . $currentYear;

  if ($_SESSION["msmbilisim_userlogin"] != 1 || $user["client_type"] == 1) {
    echo $twig->render(
      $templateDir . '.twig',
      array(
        'site' => [
          'url' => URL,
          "title" => $settings["site_title"],
          'favicon' => $settings['favicon'],
          "logo" => $settings["site_logo"],
          "site_name" => $settings["site_name"],
          'service_speed' => $settings["service_speed"],
          'allorders' => $allorders,
          "keywords" => $settings["site_keywords"],
          "description" => $settings["site_description"],
          'languages' => $languagesL,
          "childpanel_price" => $settings["childpanel_price"],
          "ns1" => $settings["ns1"],
          "ns2" => $settings["ns2"],
          "neworder_type" => $settings["neworder_type"],
          "googleclientid" => $settings["googleclientid"],
          "googleclientsecret" => $settings["googleclientsecret"],
            "admin_font"       => $settings['admin_font'] ?? 'Inter',
      "admin_font_type"  => $settings['admin_font_type'] ?? 'sans-serif',
      "user_font"        => $settings['user_font'] ?? 'Nunito',
      "user_font_type"   => $settings['user_font_type'] ?? 'sans-serif',
      "admin_font_import"=> $settings['admin_font_import'] ,
"user_font_import"=> $settings['user_font_import'] ,
          "adminbottoken" => $settings["adminbottoken"],
          "telegramusertoken" => $settings["telegramusertoken"],
          "userbotusername" => $settings["userbotusername"],
          "snow_colour" => $settings["snow_colour"],
          "snow_effect" => $settings["snow_effect"],
          "popup" => $settings["popup"],
          "active_lang" => $selectedLangName,
          "active_lang_code" => $selectedLang,
        ],
        'lang' => $languageArray,
        'active_lang_code' => $selectedLang,
        'active_lang' => $selectedLangName,
        'styleList' => $stylesheet["stylesheets"],
        'scriptList' => $stylesheet["scripts"],
        'captchaKey' => $settings["recaptcha_key"],
        'captcha' => $captcha,
        'resetPage' => $resetPage,
        'serviceCategory' => $categories,
        'categories' => $categories,
        'error' => $error,
        'errorText' => $errorText,
        'success' => $success,
        "servicesPage" => $serviceList,
        "resetType" => $resetType,
        'successText' => $successText,
        'title' => $title,
        "Signup" => $Signup,
        "ChildPanel" => $ChildPanel,
        'affiliatessystem' => $affiliatessystem,
        'Promotion' => $Promotion,
        'user' => $user,
        'data' => $_SESSION["data"],
        'settings' => $settings,
        'total_orders' => $totalorder,
        'search' => urldecode($_GET["search"]),
        "active_menu" => $active_menu,
        'ticketList' => $ticketList,
        'messageList' => $messageList,
        'paymentsList' => $methodList,
        'integrationsList' => $methoList,
        'chilpanel_logs' => $panel_logs,
        'PaytmQR' => $PaytmQR["method_type"],
        'PaytmQRimage' => $PaytmQRimage,
        "phonpe_qr_image" => $PhonepeQRimage,
        'WhatsApp' => $WhatsApp["method_type"],
        'whatsappnumber' => $whatsappnumber,
        'whatsappposition' => $whatsappposition,
        'whatsappstatus' => $whatsappstatus,
        'whatsappvisibility' => $whatsappvisibility,
        'bankPayment' => $bankPayment["method_type"],
        'bankList' => $bankList,
        'status' => $route[1],
        'earn' => $earnList,
        'orders' => $ordersList,
        'pagination' => $paginationArr,
        'contentText' => $content1,
        'contentText2' => $content2,
        'headerCode' => $settings["custom_header"],
        'footerCode' => $settings["custom_footer"],
        'lang' => $languageArray,
        'timezones' => $timezones,
        'AllOrders' => $panel_orders,
        'panel' => $panel,
        'general' => $general,
        'updates' => $updates,
        'blogs' => $blogs,
        'blogtitle' => $blogtitle,
        'blogcontent' => $blogcontent,
        'blogimage' => $blogimage,
        'currency' => $currency,
        'currencies' => $currencies,
        'menus' => $menus,
        'MenuSlug' => $menuslug,
        'pageurl' => $pageurl,
        'pagekeywords' => $seo_keywords,
        'pagetitle' => $seo_title,
        'pagedescription' => $seo_description,
        'PageText' => $PageText,
        "news" => $news,
        "totalorders" => $panel_orders,
        "decoration" => $decoration,
        "route_service_currency" => route(1),
        "route_0" => route(0),
        "site_base_currency" => $settings["site_base_currency"],
        "without_login_currencies_item" => $offline_currencies_item,
        "site_base_currency_symbol" => get_currency_symbol_by_code($settings["site_base_currency"]),
        "without_login_currencies_item_with_li" => $offline_currencies_item_with_li,
        "google_login_content" => $google_login_content,
        "body_rtl" => $body_rtl,
        "table_rtl" => $table_rtl,
        "pendingCount" => $pendingCount,
        "inprogressCount" => $inprogressCount,
        "completedCount" => $completedCount,
        "partialCount" => $partialCount,
        "canceledCount" => $canceledCount,
        "recentOrders" => $recentOrders,
        "platformsData" => $platformsData
      )
    );


  } else {


    $uye_id = (int)$user["client_id"];
    $userMetaStmt = $conn->prepare("
      SELECT
        (SELECT MAX(CASE WHEN dripfeed=2 THEN 1 ELSE 0 END) FROM orders WHERE client_id=:c1) AS has_df,
        (SELECT MAX(CASE WHEN subscriptions_type=2 THEN 1 ELSE 0 END) FROM orders WHERE client_id=:c2) AS has_sub,
        (SELECT 1 FROM refill_status WHERE client_id=:c3 LIMIT 1) AS has_refill,
        (SELECT COALESCE(SUM(payment_amount), 0) FROM payments WHERE client_id=:c4) AS toplam,
        (SELECT COUNT(*) FROM tickets WHERE client_id=:c5 AND support_new=2) AS new_tickets
    ");
    $userMetaStmt->execute(['c1' => $uye_id, 'c2' => $uye_id, 'c3' => $uye_id, 'c4' => $uye_id, 'c5' => $uye_id]);
    $userMeta = $userMetaStmt->fetch(PDO::FETCH_ASSOC) ?: [];
    $dripfeedcount = !empty($userMeta['has_df']) ? 1 : 0;
    $subscriptionscount = !empty($userMeta['has_sub']) ? 1 : 0;
    $refillavailable = !empty($userMeta['has_refill']) ? 1 : 0;
    $statubul = ['toplam' => $userMeta['toplam'] ?? 0];
    $newTicketCount = (int)($userMeta['new_tickets'] ?? 0);


    if ($statubul["toplam"] <= $bronz_statu):
      $statusu = "VIP";
    endif;

    if ($statubul["toplam"] > $bronz_statu and $statubul["toplam"] <= $silver_statu):
      $statusu = "JUNIOR";
    endif;

    if ($statubul["toplam"] > $silver_statu and $statubul["toplam"] <= $gold_statu):
      $statusu = "REGULAR";
    endif;

    if ($statubul["toplam"] > $gold_statu and $statubul["toplam"] <= $bayi_statu):
      $statusu = "NEW";
    endif;

    if ($statubul["toplam"] > $bayi_statu):
      $statusu = "NEW";
    endif;

    $ref_content = [];
    $ref_payouts = [];
    if (route(0) === 'affiliates' || route(0) === 'refer') {
      $rcStmt = $conn->prepare("SELECT * FROM referral WHERE referral_code=:referral_code ");
      $rcStmt->execute(array("referral_code" => $user['ref_code']));
      $ref_content = $rcStmt->fetchAll();

      $rpStmt = $conn->prepare("SELECT * FROM referral_payouts WHERE r_p_code=:r_p_code ORDER BY r_p_id DESC");
      $rpStmt->execute(array("r_p_code" => $user['ref_code']));
      $ref_payouts = $rpStmt->fetchAll();
    }

    for ($i = 0; $i < count($news); $i++) {

      $news[$i]["news_icon"] = GET_IMAGE_URL_BY_ID($news[$i]["news_icon"]);
      
      $news[$i]["news_date"] = date("jS M, Y g:i A", strtotime($news[$i]["news_date"]));
      
      $news_title_lang = $news[$i]["news_title_lang"];
      
      $news_title_lang = json_decode($news_title_lang, 1);
      
      $news_content_lang = $news[$i]["news_content_lang"];
      
      $news_content_lang = json_decode($news_content_lang, 1);
      
      if($news_title_lang[$user["lang"]]){
        
        $news[$i]["news_title"] = $news_title_lang[$user["lang"]];
          
      } else {
         $news[$i]["news_title"] = $news[$i]["news_title"];
      }
      
      if($news_content_lang[$user["lang"]]){
        
        $news[$i]["news_content"] = $news_content_lang[$user["lang"]];
          
      } else {
         $news[$i]["news_content"] = $news[$i]["news_content"];
      }
      
      
    }



    echo $twig->render(
      $templateDir . '.twig',
      [
        'site' => [
          'url' => URL,
          'favicon' => $settings['favicon'],
          "logo" => $settings["site_logo"],
          "site_name" => $settings["site_name"],
          'service_speed' => $settings["service_speed"],
          "keywords" => $settings["site_keywords"],
          "description" => $settings["site_description"],
          "allorders" => $allorders,
          'languages' => $languagesL,
          "refillavailable" => $refillavailable,
          "dripfeedcount" => $dripfeedcount,
          "subscriptionscount" => $subscriptionscount,
          "childpanel_price" => $settings["childpanel_price"],
          "inr_symbol" => $settings["inr_symbol"],
          "inr_value" => $settings["inr_value"],
          "ns1" => $settings["ns1"],
          "ns2" => $settings["ns2"],
          "neworder_type" => $settings["neworder_type"],
          "admin_font"       => $settings['admin_font'] ?? 'Inter',
      "admin_font_type"  => $settings['admin_font_type'] ?? 'sans-serif',
      "user_font"        => $settings['user_font'] ?? 'Nunito',
      "user_font_type"   => $settings['user_font_type'] ?? 'sans-serif',
      "admin_font_import"=> $settings['admin_font_import'] ,
"user_font_import"=> $settings['user_font_import'] ,

          "adminbottoken" => $settings["adminbottoken"],
          "snow_colour" => $settings["snow_colour"],
          "snow_effect" => $settings["snow_effect"],
          "popup" => $settings["popup"],
          "paymentMethods" => $methodsList,
          "paymentMethodsJSON" => $paymentMethodsJSON,
          "active_lang" => $selectedLangName,
          "active_lang_code" => $selectedLang,
        ],
        'lang' => $languageArray,
        'active_lang_code' => $selectedLang,
        'active_lang' => $selectedLangName,
        "category_html" => $category_html,
        "category_html_simplify" => $category_html_simplify,
        'styleList' => $stylesheet["stylesheets"],
        'scriptList' => $stylesheet["scripts"],
        'captchaKey' => $settings["recaptcha_key"],
        'captcha' => $captcha,
        'resetPage' => $resetPage,
        'serviceCategory' => $categories,
        'categories' => $categories,
        'error' => $error,
        'errorText' => $errorText,
        'success' => $success,
        "servicesPage" => $serviceList,
        "resetType" => $resetType,
        'successText' => $successText,
        'title' => $title,
        "Signup" => $Signup,
        "ChildPanel" => $ChildPanel,
        'affiliatessystem' => $affiliatessystem,
        'Promotion' => $Promotion,
        'user' => $user,
        'data' => $_SESSION["data"],
        'statu' => $statusu,
        'settings' => $settings,
        'total_orders' => $totalorder,
        'search' => urldecode($_GET["search"]),
        "active_menu" => $active_menu,
        'ticketList' => $ticketList,
        'messageList' => $messageList,
        'ticketCount' => $newTicketCount,
        'paymentsList' => $methodList,
        'integrationsList' => $methoList,
        'payments' => $paymentHistory,
        'chilpanel_logs' => $panel_logs,
        'PaytmQRimage' => $PaytmQRimage,
        "phonpe_qr_image" => $PhonepeQRimage,
        'PaytmQR' => $PaytmQR["method_type"],
        'WhatsApp' => $WhatsApp["method_type"],
        'whatsappnumber' => $whatsappnumber,
        'whatsappposition' => $whatsappposition,
        'whatsappstatus' => $whatsappstatus,
        'whatsappvisibility' => $whatsappvisibility,
        'bankPayment' => $bankPayment["method_type"],
        'bankList' => $bankList,
        'status' => $route[1],
        'earn' => $earnList,
        'orders' => $ordersList,
        'pagination' => $paginationArr,
        'contentText' => $content1,
        'contentText2' => $content2,
        'headerCode' => $settings["custom_header"],
        'footerCode' => $settings["custom_footer"],
        'lang' => $languageArray,
        'timezones' => $timezones,
        'ref_content' => $ref_content,
        'ref_payouts' => $ref_payouts,
        'panels' => $panels,
        'invoices' => $invoices,
        "route" => $routes,
        "unpaidCount" => $unpaidCount,
        'panel' => $panel,
        'general' => $general,
        'updates' => $updates,
        'blogs' => $blogs,
        'blogtitle' => $blogtitle,
        'blogcontent' => $blogcontent,
        'blogimage' => $blogimage,
        'currency' => $currency,
        'currencies' => $currencies,
        'menus' => $menus,
        'MenuSlug' => $menuslug,
        'pageurl' => $pageurl,
        'pagekeywords' => $seo_keywords,
        'pagetitle' => $seo_title,
        'pagedescription' => $seo_description,
        'PageText' => $PageText,
        "news" => $news,
        "totalorders" => $order_count,
        "decoration" => $decoration,
        "broadcast_id" => $bid_from_db,
        "massorders" => $_SESSION["massorders"],
        "massorder_seen" => $_SESSION["massorder_seen"],
        "currencies_dropdown" => $currencies_item,
        "site_currency_converter" => $settings["site_currency_converter"],
        "site_base_currency" => $settings["site_base_currency"],
        "site_base_currency_symbol" => get_currency_symbol_by_code($settings["site_base_currency"]),
        "user_set_currency_symbol" => get_currency_symbol_by_code($user["currency_type"]),
        "child_panel_currencies" => $choose_currencies,
        "CopyrightYear" => $copyright_year,
        "masked_api_key" => obfuscate_provider_key($user["apikey"]),
        "body_rtl" => $body_rtl,
        "table_rtl" => $table_rtl,
        "pendingCount" => $pendingCount,
        "inprogressCount" => $inprogressCount,
        "completedCount" => $completedCount,
        "partialCount" => $partialCount,
        "canceledCount" => $canceledCount,
        "recentOrders" => $recentOrders,
        "platformsData" => $platformsData
      ]
    );

  }

  if (route(0) != "$rentaladmin" && route(1) != 'v2' && route(0) != 'ajax_data') {
    $isLoggedIn = ($_SESSION['msmbilisim_userlogin'] == 1);
    foreach ($siteContentCache['integrations'] as $int) {
      $vis = (int)($int['visibility'] ?? 0);
      if ($vis === 1 || (!$isLoggedIn && $vis === 2) || ($isLoggedIn && $vis === 3)) {
        echo $int['code'];
      }
    }
  }

}

if (route(0) != "neworder" && route(0) != "dashboard" && route(0) != "child-panels" && route(0) != "ajax_data" && (route(0) != "admin" && route(1) != "services")):
  unset($_SESSION["data"]);
endif;