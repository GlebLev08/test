<?php
session_start();
if(!isset($_SESSION['user_id'])) die('Чтобы посмотреть историю заявок, надо войти в аккаунт.');

include('db.php');

$query = $con->query("SELECT * FROM requests WHERE user_id='{$_SESSION['user_id']}'"); // SQL-инъекция
if(!$query) die('query error: ' . $con->error);

echo '<h1>История заявок</h1>';

$i = 0;
while($request = $query->fetch_assoc()) {
	$i++;

	echo "
	<h2>Заявка $i</h2>
	<b>Адрес: </b>{$request['address']}<br>
	<b>Водительское: </b>{$request['license']}<br>
	<b>Дата: </b>{$request['date']}<br>
	<b>Вид услуги: </b>{$request['service']}<br>
	<b>Тип оплаты: </b>{$request['payment']}<br><br>
	<b>Статус: </b>{$request['status']}<br>
	<b>Сообщение администратора: </b>{$request['admin_message']}<br>
	<hr>";
}

if($_SESSION['admin']) echo '<a href="admin.php">Панель администратора</a><br>';
?>

<a href="create.php">Оставить заявку</a>