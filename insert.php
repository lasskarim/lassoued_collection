<?php 
session_start();
if(!isset($_SESSION['email']))
{
    header("location:login.php");
}
include("connexion.php");
$prix=$_POST['prix'];
$desc=$_POST['desc'];
$nom=$_POST['nom'];   
$file_name = $_FILES['image']['name'];
$file_extenstion=strrchr($file_name,".");
$file_tmp =$_FILES['image']['tmp_name'];
$file_dest='image/'.$file_name;
move_uploaded_file($file_tmp,$file_dest);
 $res="INSERT INTO `produits`(`image`, `nom`, `prix`, `description`, `nom_img`) VALUES ('$file_dest','$nom','$prix','$desc','$file_name')";
 $resq=$projet->exec($res);
 header("location:afficher.php");
?>