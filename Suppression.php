<?php
session_start();
if(!isset($_SESSION['email']))
{
    header("location:login.php");
}
include ("connexion.php");
$id=$_GET['id'];
$csql="DELETE FROM `produits`  WHERE id='$id'";
$req=$projet->exec($csql);
header("location:afficher.php");
?>