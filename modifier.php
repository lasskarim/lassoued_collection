<?php 
session_start();
if(!isset($_SESSION['email']))
{
    header("location:login.php");
}
include ("connexion.php");
$id=$_GET['id'];
$nom=$_POST['nom'];
$prix=$_POST['prix'];
$desc=$_POST['desc'];
$file_name = $_FILES['image']['name'];
if($file_name!="")
{
$file_extenstion=strrchr($file_name,".");
$file_tmp =$_FILES['image']['tmp_name'];
$file_dest='image/'.$file_name;
move_uploaded_file($file_tmp,$file_dest);
$csql="UPDATE `produits` SET `image`='$file_dest',`nom`='$nom',`prix`='$prix',`description`='$desc', `nom_img`='$file_name' WHERE id='$id'";
}
else
{
    $csql="UPDATE `produits` SET `nom`='$nom',`prix`='$prix',`description`='$desc'  WHERE id='$id'";
}
$req=$projet->exec($csql);
header("location:afficher.php");
?>