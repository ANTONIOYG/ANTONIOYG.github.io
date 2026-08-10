<?php

	$db_host="localhost";
	$db_nombre="horashechas";
	$db_usuario="root";
	$db_contra="";

    $fechaini=$_GET['fechaini'];
    $fechafin=$_GET['fechafin'];
	$connexion=mysqli_connect($db_host, $db_usuario, $db_contra, $db_nombre);
	/*$consulta="SELECT * FROM horas WHERE fecha>'$fechaini' AND fecha<'$fechafin'";
    $consulta1="SELECT "; 
    $consulta1="fecha, ";
    $consulta1="entrada, ";
    $consulta1="salida, ";
    $consulta1="nombre_dia as dia ";
    $consulta1="FROM horas ";
    $consulta1="INNER JOIN dia_semana ";
    $consulta1="ON horas.dsemana = dia_semana.dsemana ";
    /*$consulta1="WHERE fecha>'$fechaini' AND fecha<'$fechafin'";
    $consulta1="ORDER BY fecha";*/
    $resultado=mysqli_query($connexion, "SELECT fecha, entrada, salida, nombre_dia AS dia FROM horas INNER JOIN dia_semana ON horas.dsemana = dia_semana.dsemana WHERE fecha>'$fechaini' AND fecha<'$fechafin'");
    $dif = mysqli_query($connexion, "SELECT TIMEDIFF('salida', 'entrada')");
?>
	
<!DOCTYPE html>
<html>
<head>
    <title>LISTADO</title>
</head>
<body>
    <h1 align="center">LISTADO DE HORAS</h1>
    <table width="70%" border="1px" align="center">

    <tr align="center" background-color:green;>
        <td>FECHA</td>
        <td>ENTRADA</td>
        <td>SALIDA</td>
        <td>DIA</td>
        <td>DIFERENCIA</td>
    </tr>
    <?php 
        while($fila=mysqli_fetch_array($resultado)){
        ?>
            <tr align="center">
                <td><?php echo $fila[0]?></td>
                <td><?php echo $fila[1]?></td>
                <td><?php echo $fila[2]?></td>
                <td><?php echo $fila[3]?></td>
                <td><?php echo $fila[$dif] ?></td>                
            </tr>
            <?php   
        }
        mysqli_close($connexion)

     ?>
    </table>

</body>
</html>