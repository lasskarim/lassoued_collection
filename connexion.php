<?php

try {
		$projet=new pdo("mysql:host=localhost;dbname=jdid;charset=utf8", "root", "");
		
		$projet->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_WARNING);

} catch (Exception $e) 
{
	$e->getMessage();
}
    
    


?>