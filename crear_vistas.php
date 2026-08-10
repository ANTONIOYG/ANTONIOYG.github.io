<?php
	echo "<pre>";
    
    $db_host="localhost";
	$db_nombre="horashechas";
	$db_usuario="root";
	$db_contra="";

    $fechaini=$_GET['fechaini'];
    $fechafin=$_GET['fechafin'];
    $vista=$_GET['vista'];
    $conexion=mysqli_connect($db_host, $db_usuario, $db_contra, $db_nombre);
	/*$conexion = new PDO('mysql:$db_host, $db_usuario, $db_contra, $db_nombre');*/
	/*$conexion->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);*/

	/* Creamos una vista a partir de una consulta que nos recupera los usuarios que tienen provincia 
	asignada, con el nombre de dicha provincia. */
	$consulta = "CREATE VIEW IF NOT EXISTS '$vista' AS ";
	$consulta .= "SELECT ";
	$consulta .= "horas.fecha, ";
	$consulta .= "horas.entrada, ";
	$consulta .= "horas.salida, ";
	$consulta .= "dia_semana.nombre_dia ";
	$consulta .= "FROM ";
	$consulta .= "horas ";
	$consulta .= "INNER JOIN dia_semana ";
	$consulta .= "ON horas.dsemana = dia_semana.dsemana ";
	$consulta .= "ORDER BY fecha;";
	$resul=mysqli_query($conexion, $consulta);

	/* Recuperamos el contenido de la vista recién creada. */
	$consulta = "SELECT * FROM ";
	$consulta  = "'$vista' ";
    $consulta = "WHERE horas.fecha>'$fechaini' AND horas.fecha<'$fechafin' ";
	$hacerConsulta = mysqli_query($conexion, $consulta);
	/*$resultadosDeLaVista = $hacerConsulta->fetchAll(PDO::FETCH_ASSOC);
	$hacerConsulta->closeCursor();*/

	/* Mostramos la vista */
	echo "LA VISTA ORIGINAL:<br>";
	echo "==================<br>";
	var_dump($hacerConsulta);

	/* Ahora las tablas originales sufren modificaciones en la aplicación. 
	$consulta = "INSERT INTO provincias (provincia) VALUES ('TOLEDO');";
	$conexion->query($consulta);
	$id_ultima_provincia = $conexion->lastInsertId();
	$consulta = "UPDATE usuarios SET id_provincia = '".$id_ultima_provincia."' WHERE id_provincia = '0';";
	$conexion->query($consulta);

	/* Releemos la vista SIN RECREARLA 
	$consulta = "SELECT * FROM ";
	$consulta .= "usuarios_con_provincia;";
	$hacerConsulta = $conexion->query($consulta);
	$resultadosDeLaVista = $hacerConsulta->fetchAll(PDO::FETCH_ASSOC);
	$hacerConsulta->closeCursor();

	/* Mostramos la vista 
	echo "LA VISTA TRAS MODIFICAR LAS TABLAS:<br>";
	echo "===================================<br>";
	var_dump($resultadosDeLaVista);	*/
?>
<!doctype html>
<html>
<head>
<meta charset="utf-8">
<title>Documento sin título</title>
</head>

<body>
</body>
</html>