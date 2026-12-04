<?php
if(!defined('BASEPATH')) {
   die('Direct access to the script is not allowed');
}
$id = route(1);
$_SESSION['cur'] = $id;
$title .= $languageArray["services.title"];

if( $settings["service_list"] == 1 && !$_SESSION["msmbilisim_userlogin"] ):
  header("Location:".site_url());
endif;

$categories = build_public_services_catalog($conn, $settings, is_array($user) ? $user : [], $id);
