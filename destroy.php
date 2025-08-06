<?php 
session_start();

if (isset($_SESSION['email'])){

    $_SESSION['email'] = array();

    session_destroy();

    header("Location:index.php");
}

?>
