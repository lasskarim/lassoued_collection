<?php
session_start();
include ("connexion.php");
$email=$_POST['email'];
$pass=$_POST['motdepasse'];
$csql="SELECT * FROM `admin` WHERE `email`='$email' AND `motdepasse`='$pass'";
$reqS=$projet->query($csql);
$l=$reqS->rowCount();
echo $l;
if($l==1)
{
    $_SESSION['email']=$email;
    header("location:afficher.php");
}
else
{
    header("location:login.php?errur=1");
}

?>