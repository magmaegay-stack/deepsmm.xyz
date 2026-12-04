<?php

$symbol = $currency['symbol'];
$currency_value = $currency['value'];
$action = htmlspecialchars($_POST["action"]);
if (isset($_GET["service_id"]) && $_GET["service_id"] != "") {
    $_SESSION["data"]["services"] = $_GET["service_id"];
    die();
}

if (route(1) == "selectize") {
    $symbol = $currency['symbol'];
    $currency_value = $currency['value'];
    $discount_percent = $user["discount_percentage"] / 100;

    // Retrieve POST values
    $search = isset($_POST["searchValue"]) ? trim($_POST["searchValue"]) : '';
    $action = isset($_POST["action"]) ? $_POST["action"] : '';

    if ($action === "selectize" && !empty($search)) {
        $sear = strtolower($search);

        // Prepare and execute the query
        $stmt = $conn->prepare("
            SELECT s.* 
            FROM services s 
            INNER JOIN categories c ON s.category_id = c.category_id 
            WHERE 
                (s.service_id LIKE :search OR LOWER(s.service_name) LIKE :search) 
                AND s.service_type = :type 
                AND s.service_deleted = :deleted 
                AND c.category_type = :categoryType 
                AND c.category_deleted = :categoryDeleted 
            ORDER BY s.service_line
        ");

        $stmt->execute(array(
            ":search" => '%' . $sear . '%',
            ":type" => 2,
            ":deleted" => 0,
            ":categoryType" => 2,
            ":categoryDeleted" => 0,
        ));

        $orders = $stmt->fetchAll(PDO::FETCH_ASSOC);

        // Prepare the data for response
        $data = array();
        foreach ($orders as $service) {
            $price = service_price($service["service_id"]);
            $price = $price - ($price * $discount_percent);
            $final_service_price = format_amount_string(
                $user["currency_type"],
                from_to(get_currencies_array("enabled"), $settings["site_base_currency"], $user["currency_type"], $price)
            );

            $data[] = array(
                "service_id" => $service["service_id"],
                "category_id" => $service["category_id"],
                "service_name" => $service["service_name"] . " - " . '<b>' . $final_service_price . '</b>'
            );
        }

        // Return the response as JSON
        echo json_encode($data);
    } else {
        // Return an empty array if no search term or invalid action
        echo json_encode([]);
    }
    die();
}
if ($action == "services_list"):

$category = $_POST["category"];

$_SESSION["selected_category_id"] = $category;

$services = $conn->prepare("SELECT * FROM services WHERE category_id=:c_id && service_type=:type && service_deleted=:deleted ORDER BY service_line ");
$services->execute(array('c_id' => $category, 'type' => 2,"deleted" => 0));
$services = $services->fetchAll(PDO::FETCH_ASSOC);
if ($services):
$serviceList = "";
else:
$serviceList = "<option value='0'>Service not found in this category</option>";
endif;



$clientId = (int)($user["client_id"] ?? 0);
$allowedServices = [];
if ($clientId > 0 && $services) {
    $csStmt = $conn->prepare("SELECT service_id FROM clients_service WHERE client_id=:c_id");
    $csStmt->execute(["c_id" => $clientId]);
    foreach ($csStmt->fetchAll(PDO::FETCH_COLUMN) as $sid) {
        $allowedServices[$sid] = true;
    }
}
$enabledCurrencies = get_currencies_array("enabled");

$i = 0;
foreach ($services as $service) {
    
$serviceNameLang = $service["name_lang"];

$serviceNameLang = json_decode($serviceNameLang, 1);

if(!$serviceNameLang[$user["lang"]]){
    $service_name = $service["service_name"];
} else {
   $service_name = $serviceNameLang[$user["lang"]];
}

$price = service_price($service["service_id"]);
 $percent = $user["discount_percentage"]/100;
$price81 = $price*$percent;
$price666 = $price-$price81;
$final_service_price = format_amount_string($user["currency_type"],from_to($enabledCurrencies,$settings["site_base_currency"],$user["currency_type"],$price666));

if ($service["service_secret"] == 2 || isset($allowedServices[$service["service_id"]])):
$serviceList.= "<option data-content=\"".htmlentities("<span class=\"badge badge-secondary style-text-primary badge-rounded\">".$service["service_id"]."</span>")." ".$service_name . " - " .$final_service_price." per 1000\" value='" . $service['service_id'] . "' ";
if (isset($_SESSION["data"]["services"])) {$_SESSION["selected_service_id"] = $_SESSION["data"]["services"];}
if (isset($_SESSION["selected_service_id"]) && $_SESSION["selected_service_id"] == $service["service_id"] && $i != 0) :
    $serviceList .= "selected";
elseif ($i == 0):
$serviceList.= "selected";
endif;
$serviceList.= ">#" . $service["service_id"] . " " . htmlspecialchars($service_name) . " - " . $final_service_price . "</option>";
$i++;
endif;
}
    echo json_encode(['services' => $serviceList]);
    elseif ($action == "toggle_favorite") :
    $response = ["error" => true];

    if (!isset($_POST["service_id"]) || !is_numeric($_POST["service_id"])) {
        $response["message"] = "Invalid service ID.";
        echo json_encode($response);
        exit;
    }

    $service_id = intval($_POST["service_id"]);
    $user_id = $user["client_id"]; // Make sure $user is set from session/login

    try {
        $check = $conn->prepare("SELECT id FROM favorite_services WHERE user_id = :uid AND service_id = :sid");
        $check->execute(["uid" => $user_id, "sid" => $service_id]);

        if ($check->rowCount() > 0) {
            // Remove favorite
            $delete = $conn->prepare("DELETE FROM favorite_services WHERE user_id = :uid AND service_id = :sid");
            $delete->execute(["uid" => $user_id, "sid" => $service_id]);
            $response = ["error" => false, "status" => "removed"];
        } else {
            // Add favorite
            $insert = $conn->prepare("INSERT INTO favorite_services (user_id, service_id) VALUES (:uid, :sid)");
            $insert->execute(["uid" => $user_id, "sid" => $service_id]);
            $response = ["error" => false, "status" => "added"];
        }

    } catch (PDOException $e) {
        $response["message"] = "Database error.";
    }

    echo json_encode($response);
    exit;
    
    elseif ($action == "favorite_services_list") :

    $clientId = $user["client_id"];
    $serviceList = "";
    $i = 0;

    $stmt = $conn->prepare("SELECT s.* FROM favorite_services f 
                            INNER JOIN services s ON s.service_id = f.service_id 
                            WHERE f.user_id = :uid AND s.service_deleted = 0 
                            ORDER BY s.service_line ASC");
    $stmt->execute(['uid' => $clientId]);
    $services = $stmt->fetchAll(PDO::FETCH_ASSOC);

    if (empty($services)) {
        $serviceList = "<option value='0'>No favorite services found</option>";
    } else {
        $allowedFavServices = [];
        $csStmt = $conn->prepare("SELECT service_id FROM clients_service WHERE client_id = :cid");
        $csStmt->execute(["cid" => $clientId]);
        foreach ($csStmt->fetchAll(PDO::FETCH_COLUMN) as $sid) {
            $allowedFavServices[$sid] = true;
        }
        $enabledCurrencies = get_currencies_array("enabled");

        foreach ($services as $service) {
            $serviceNameLang = json_decode($service["name_lang"], true);
            $service_name = $serviceNameLang[$user["lang"]] ?? $service["service_name"];

            $price = service_price($service["service_id"]);
            $discount = $price * ($user["discount_percentage"] / 100);
            $final_price = format_amount_string(
                $user["currency_type"],
                from_to($enabledCurrencies, $settings["site_base_currency"], $user["currency_type"], $price - $discount)
            );

            if ($service["service_secret"] == 2 || isset($allowedFavServices[$service["service_id"]])) {
                $serviceList .= "<option data-content=\"" . htmlentities("<span class='badge badge-secondary style-text-primary badge-rounded'>" . $service["service_id"] . "</span> " . $service_name . " - " . $final_price . " per 1000") . "\" value='" . $service["service_id"] . "'";

                if ($i == 0) $serviceList .= " selected";
                $serviceList .= "></option>";
                $i++;
            }
        }
    }

    echo json_encode(["services" => $serviceList]);
    exit;
    


elseif ($action == "service_detail"):
    $s_id = $_POST["service"];
    $service = $conn->prepare("SELECT * FROM services WHERE service_id=:s_id");
    $service->execute(array('s_id' => $s_id));
    $service = $service->fetch(PDO::FETCH_ASSOC);
    $service["service_price"] = service_price($service["service_id"]);
    $serviceDetails = "";
    if ($service["service_description"]):
        $description = str_replace("\n", "<br />", $service["service_description"]);
        $serviceDetails.= '<div class="form-group fields" id="description">
              <label for="service_description" class="control-label">Description</label>
              <div class="panel-body border-solid border-rounded" id="service_description">
              ' . $description . '
              </div>
            </div>';
    endif;

      $multiDesc  =  json_decode($service["description_lang"],true);
        if( $multiDesc[$user["lang"]] ):
          $desc = $multiDesc[$user["lang"]];
        else:
          $desc = $service["service_description"];
        endif;

      
        $description    = str_replace("\n","<br />",$service["service_description"]);
        $time    = str_replace("\n","<br />",$service["time"]);
        $serviceDetails.= '<div class="form-group fields" id="description">
              
			  <label class="control-label"  for="service_description" class="control-label"><span>Average time</span>
                                                    <span class="ml-1 mr-1 fa fa-exclamation-circle" data-toggle="tooltip" data-placement="top" title="The average time is based on 10 latest completed orders per 1000 quantity."></span>
                                               </label>
			  <div class="panel-body border-solid border-rounded" id="service_description">
              '.$time.'
              </div>
</div>
            </div>';

  

    if ($service["service_package"] == 1 || $service["service_package"] == 2 || $service["service_package"] == 3 || $service["service_package"] == 4):
        if ($service["want_username"] == 2):
            $link_type = 'Username';
        else:
            $link_type = 'Link';
        endif;
        $serviceDetails.= '<div class="form-group fields" id="order_link">
                <label class="control-label" for="field-orderform-fields-link">' . $link_type . '</label>
                <input class="form-control" name="link" value="' . $_SESSION["data"]["link"] . '" type="text" id="field-orderform-fields-link">
              </div>';
    endif;
    if ($service["service_package"] == 1):
        $serviceDetails.= '<div class="form-group fields" id="order_quantity">
                  <label class="control-label" for="field-orderform-fields-quantity">Quantity</label>
                  <input class="form-control" name="quantity" value="' . $_SESSION["data"]["quantity"] . '" type="text" id="neworder_quantity">
              </div>
              <small class="help-block min-max">Min: ' . $service["service_min"] . ' - Max: ' . $service["service_max"] . '</small>
              ';
    endif;
    if ($service["service_package"] == 11 || $service["service_package"] == 12 || $service["service_package"] == 13 || $service["service_package"] == 14 || $service["service_package"] == 15):
        $serviceDetails.= '<div class="form-group fields" id="order_link">
                <label class="control-label" for="field-orderform-fields-link">Username</label>
                <input class="form-control" name="username" value="' . $_SESSION["data"]["username"] . '" type="text" id="field-orderform-fields-link">
              </div>';
    endif;
    if ($service["service_package"] == 3):
        $serviceDetails.= '<div class="form-group fields" id="order_quantity">
              <label class="control-label" for="field-orderform-fields-quantity">Quantity</label>
              <input class="form-control" name="quantity" value="" type="text" id="neworder_quantity" disabled="">
          </div>
          <small class="help-block min-max">Min: ' . $service["service_min"] . ' - Max: ' . $service["service_max"] . '</small>
          ';
    endif;
    if ($service["service_package"] == 11 || $service["service_package"] == 12 || $service["service_package"] == 13):
        $serviceDetails.= '<div class="form-group fields" id="order_link">
                <label class="control-label" for="field-orderform-fields-link">How many posts limit would you like?</label>
                <input class="form-control" name="posts" value="' . $_SESSION["data"]["posts"] . '" type="text" id="field-orderform-fields-link">
              </div>';
        $serviceDetails.= '<div class="form-group fields" id="order_min">
              <label class="control-label" for="order_count">Quantity</label>
              <div class="row">
                  <div class="col-xs-6">
                      <input type="text" class="form-control" id="order_count" name="min" value="' . $_SESSION["data"]["min"] . '" placeholder="Minimum">
                  </div>
                  <div class="col-xs-6">
                      <input type="text" class="form-control" id="order_count" name="max" value="' . $_SESSION["data"]["max"] . '" placeholder="Maximum">
                  </div>
              </div>
              <small class="help-block min-max">Min: ' . $service["service_min"] . ' - Max: ' . $service["service_max"] . '</small>
          </div>
          <div class="form-group fields" id="order_delay">
              <div class="row">
                  <div class="col-xs-6">
                      <label class="control-label" for="field-orderform-fields-delay">How long order delay do you want?</label>
                      <select class="form-control" name="delay" id="field-orderform-fields-delay">
                          <option value="0" ';
        if ($_SESSION["data"]["delay"] == 0):
            $serviceDetails.= ' selected';
        endif;
        $serviceDetails.= '>No delay</option>
                          <option value="300" ';
        if ($_SESSION["data"]["delay"] == 300):
            $serviceDetails.= ' selected';
        endif;
        $serviceDetails.= '>5 minutes</option>
                          <option value="600" ';
        if ($_SESSION["data"]["delay"] == 600):
            $serviceDetails.= ' selected';
        endif;
        $serviceDetails.= '>10 minutes</option>
                          <option value="900" ';
        if ($_SESSION["data"]["delay"] == 900):
            $serviceDetails.= ' selected';
        endif;
        $serviceDetails.= '>15 minutes</option>
                          <option value="1800" ';
        if ($_SESSION["data"]["delay"] == 1800):
            $serviceDetails.= ' selected';
        endif;
        $serviceDetails.= '>30 minutes</option>
                          <option value="3600" ';
        if ($_SESSION["data"]["delay"] == 3600):
            $serviceDetails.= ' selected';
        endif;
        $serviceDetails.= '>60 minutes</option>
                          <option value="5400" ';
        if ($_SESSION["data"]["delay"] == 5400):
            $serviceDetails.= ' selected';
        endif;
        $serviceDetails.= '>90 minutes</option>
                      </select>
                  </div>
                  <div class="col-xs-6">
                      <label for="field-orderform-fields-expiry">End Date</label>
                      <div class="input-group" id="datetimepicker">
                          <input class="form-control datetime" name="expiry" id="expiryDate" value="' . $_SESSION["data"]["expiry"] . '" type="text" autocomplete="off">
                          <span class="input-group-btn">
                              <button class="btn btn-default clear-datetime" id="clearExpiry" type="button"> <span class="fa fa-trash-o"></span></button>
                          </span>
                      </div>
                  </div>
              </div>
          </div>';
    endif;
    if ($service["service_package"] == 3 || $service["service_package"] == 4):
        $serviceDetails.= '<div class="form-group fields" id="order_comment">
              <label class="control-label">Comments</label>
              <textarea class="form-control counter" name="comments" id="neworder_comment" cols="30" rows="10" data-related="quantity">' . $_SESSION["data"]["comments"] . '</textarea>
          </div>';
    endif;
    if ($service["service_dripfeed"] == 2):
        if ($_SESSION["data"]["check"]):
            $check = "checked";
        endif;
        $serviceDetails.= '<div id="dripfeed">
                <div class="form-group fields" id="order_check">
                    <label class="control-label has-depends " for="dripfeedcheckbox">
                        <input name="check" value="1" type="checkbox" ' . $check . ' id="dripfeedcheckbox">
                        Drip-feed Order
                    </label>
                    <div class="hidden" id="dripfeed-options">
                        <div class="form-group">
                            <label class="control-label" for="dripfeed-runs">How many times should the process be repeated?</label>
                            <input class="form-control" name="runs" value="' . $_SESSION["data"]["runs"] . '" type="text" id="dripfeed-runs">
                        </div>

                        <div class="form-group">
                            <label class="control-label" for="dripfeed-interval">How many minutes interval? (60*24 = 1440 for daily shipping)</label>
                            <input class="form-control" name="interval" value="' . $_SESSION["data"]["interval"] . '" type="text" id="dripfeed-interval">
                        </div>

                        <div class="form-group">
                            <label class="control-label" for="dripfeed-totalquantity">Total Quantity to be Sent</label>
                            <input class="form-control" name="total_quantity" value="' . $_SESSION["data"]["total_quantity"] . '" type="text" id="dripfeed-totalquantity" readonly="">
                        </div>
                    </div>
                </div>
            </div>
            ';
    endif;
    $runs = $_POST["runs"];
    if (!$runs):
        $runs = 1;
    endif;
    $dripfeed = $_POST["dripfeed"];
    $quantity = $_POST["quantity"];
    if ($s_id != 0 && $dripfeed == "bos"):
 $price = $quantity * $service["service_price"] / 1000;
$data = [
'details' => $serviceDetails,
'price' => format_amount_string($user["currency_type"],from_to(get_currencies_array("enabled"),$settings["site_base_currency"],$user["currency_type"],$price))

];
    elseif ($s_id != 0 && $dripfeed == "var"):
        $price = $runs * $quantity * $service["service_price"] / 1000;
$data = [
'details' => $serviceDetails,
'price' => format_amount_string($user["currency_type"],from_to(get_currencies_array("enabled"),$settings["site_base_currency"],$user["currency_type"],$price))
];
    elseif ($s_id != 0 && !isset($dripfeed)):
$price = $service["service_price"];

           $percent = $user["discount_percentage"]/100;
$price81 = $price*$percent;
$price666 = $price-$price81;

  
  
  
$data = [
'details' => $serviceDetails, 
'price' => format_amount_string($user["currency_type"],from_to(get_currencies_array("enabled"),$settings["site_base_currency"],$user["currency_type"],$price666))

];
    else:
        $data = ['empty' => 1];
    endif;
    if ($service["service_package"] == 11 || $service["service_package"] == 12 || $service["service_package"] == 13):
        $data["sub"] = 1;
    endif;
    echo json_encode($data);
    unset($_SESSION["data"]);
elseif ($action == "service_price"):
    $service = $_POST["service"];
    $quantity = $_POST["quantity"];
    $comments = $_POST["comments"];
    $dripfeed = $_POST["dripfeed"];
    $runs = $_POST["runs"];
    if (!$runs):
        $runs = 1;
    endif;
    $price = service_price($service) / 1000 ;
 $percent = $user["discount_percentage"]/100;
$price81 = $price*$percent;
$price666 = $price-$price81;


    if ($comments):
        $quantity = count(explode("\n", $comments));
    endif;

    if ($quantity == 0) {
        $totalPrice = get_currency_symbol_by_code($user["currency_type"])." ".service_price($service)*0;

    } elseif ($dripfeed == "var") {
$totalPrice = $price666 * $quantity * $runs;
$totalPrice = format_amount_string($user["currency_type"],from_to(get_currencies_array("enabled"),$settings["site_base_currency"],$user["currency_type"],$totalPrice));
$totalPrice.= '';
    } else {
$totalPrice = $price666 * $quantity;;
$totalPrice = format_amount_string($user["currency_type"],from_to(get_currencies_array("enabled"),$settings["site_base_currency"],$user["currency_type"],$totalPrice));
$totalPrice.= '';
    }
    echo json_encode(['price' => $totalPrice, 'commentsCount' => $quantity, 'totalQuantity' => $runs * $quantity]);


endif;



if($_GET["service_id"] != ""){$_SESSION["data"]["services"] = $_GET["service_id"]; die();}
if (route(1) == "selectize"){
$symbol = $currency['symbol'];$currency_value = $currency['value'];
$discount_percent = $user["discount_percentage"]/100;


    $search = $_POST["searchValue"];
    $action = $_POST["action"];
     if($action == "selectize"){
        $s = $_POST["searchValue"]; 
       $sear = strtolower($search);
        $orders = $conn->prepare("SELECT s.* FROM services s INNER JOIN categories c ON s.category_id = c.category_id WHERE (s.service_id LIKE '%".$sear."%' OR LOWER(s.service_name) LIKE '%".$sear."%') AND s.service_type = :type AND s.service_deleted = :deleted AND c.category_type = :categoryType AND c.category_deleted = :categoryDeleted ORDER BY s.service_line"); 
$orders->execute(array("type" => 2,"deleted" => 0,"categoryType" => 2,"categoryDeleted" => 0 ));
$orders = $orders->fetchAll(PDO::FETCH_ASSOC);
$data = array();
foreach ($orders as $service) {
$price = service_price($service["service_id"]);
$price = ($price - ($price * $discount_percent));
$final_service_price = format_amount_string($user["currency_type"],from_to(get_currencies_array("enabled"),$settings["site_base_currency"],$user["currency_type"],$price));
    $data[] = array("service_id"=>$service["service_id"],"category_id"=>$service["category_id"], "service_name"=>$service["service_name"]." - ". '<b> ' . $final_service_price.'</b>');}
 echo json_encode($data);}
  die(); }
  
  

  
  
  