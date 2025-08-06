<?php  
include ("connexion.php");
$id=$_GET['id'];
$nom=$_POST['nom'];
$prenom=$_POST['prenom'];
$adress=$_POST['adress'];
$tel=$_POST['tel'];
$sql="INSERT INTO `commende`( `nom`, `prenom`, `adress`, `tel`, `idp`) VALUES ('$nom','$prenom','$adress','$tel','$id')";
$res=$projet->exec($sql);
header("location:index.php");
?>