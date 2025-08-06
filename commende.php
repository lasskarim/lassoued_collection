<?php  
include ("connexion.php");
$id=$_GET['pdt'];
$sql="SELECT * FROM `produits` WHERE `id`='$id'";
$res=$projet->query($sql);
$p=$res->fetchAll(PDO::FETCH_ASSOC);
foreach($p as $s)
{
    $nomp=$s['nom'];
    $img=$s['image'];
}
?>
<!DOCTYPE HTML>
<head>
    </head>
    <body>
        <table>
<form name="form" method="post" action="commender.php?id=<?= $id ; ?>">
<tr>
    
   <td> <label for="nom">Nom</label></td>
    <td><input type="text" name="nom" placeholder="donner votre nom"  required></td>
</tr>
<tr>
    <td><label for="prenom">Prenom</label></td>
   <td> <input type="text" name="prenom" placeholder="donner votre prenom"  required></td>
</tr>
<tr>
    <td><label for="adress">adress</label></td>
    <td><input type="text" name="adress" placeholder="donner votre adress"  required><td>
</tr>
<tr>
    <td><label for="nom">Numero telephone</label></td>
   <td> <input type="text" name="tel" placeholder="donner votre Numero telephone "  required></td>
</tr>
<tr>
    <td><label for="nom">Nom de produit</label></td>
    <td><input type="text" name="nomP" value="<?= $nomp ; ?>"></td>
</tr>
<tr>
   <td> <img src="<?= $img ; ?>"></td>

    
</tr>

</table>
<input type="submit" value="commende">
</form>
    </body>
</html>