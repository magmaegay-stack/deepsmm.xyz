<?php
session_start();
ob_start();
$config = require __DIR__.'/app/config.php';
require_once __DIR__.'/app/db.php';
try {
  $conn = create_db_connection($config["db"]);
} catch (PDOException $e) {
  die($e->getMessage());
}
$url = $_SERVER["SERVER_NAME"];  
$settings = $conn->prepare("SELECT * FROM settings WHERE id=:id");
$settings->execute(array("id"=>1));
$settings = $settings->fetch(PDO::FETCH_ASSOC);

$old = $settings['oldadminname'];
if(isset($_POST['newadminname'])){
     $new = $_POST['newadminname'];
   define('psw_admin_url', "https://$url/$new/settings"); 
   $oldfile = "app/controller/".$old.".php";
             $newfile = "app/controller/".$new.".php";
    rename($oldfile,$newfile);
    if(rename){
    $conn->beginTransaction();
            $update = $conn->prepare("UPDATE settings SET oldadminname=:old WHERE id=:id ");
            $update = $update->execute(array(
                "old" => $new,
                "id" => 1
            ));
    header('Location: ' . filter_var(psw_admin_url));
  }

  
}