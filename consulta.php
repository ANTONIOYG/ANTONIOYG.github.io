<?php

	/*$db_host="localhost";
	$db_nombre="horashechas";
	$db_usuario="ANTONIO";
	$db_contra="";*/
    include("conector.php");
    $fechaini=$_GET['fechaini'];
    $fechafin=$_GET['fechafin'];
    $vista=$_GET['vista'];
	$connexion=mysqli_connect($host,$user,$contra,$db);
    $consulta="CREATE VIEW ".$vista." AS";
	$consulta="SELECT * FROM horas WHERE fecha>'$fechaini' AND fecha<'$fechafin'";
    
    $resultado=mysqli_query($connexion, $consulta);
?>
	
<!DOCTYPE html>
<html>
<head>
    <title>LISTADO</title>
</head>
<body>
    <h1 align="center">LISTADO DE HORAS <?php echo $vista ?></h1>
    <table width="50%" border="1px" align="center">

    <tr align="center" bgcolor="#5AD538">
        <td>FECHA</td>
        <td>PROVINCIA</td>
        <td>ENTRADA</td>
        <td>SALIDA</td>
        <td>OBRA</td>
        <td>DSEMANA</td>
        
    </tr>
    <?php 
        while($fila=mysqli_fetch_array($resultado)){
        ?>
            <tr align="center">
                <td><?php echo $fila[0]?></td>
                <td><?php echo $fila[1]?></td>
                <td><?php echo $fila[2]?></td>
                <td><?php echo $fila[3]?></td>
                <td><?php echo $fila[4]?></td>
                <td><?php echo $fila[5]?></td>
                
            </tr>
            <?php   
        }
        mysqli_close($connexion)

     ?>
    </table>

</body>
</html>