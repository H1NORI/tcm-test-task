<?php

require 'ReportApp.php';

$orders = [
    ["id" => 1, "user" => "Ivan", "status" => "paid", "amount" => 100],
    ["id" => 2, "user" => "Oksana", "status" => "paid", "amount" => -50],
    ["id" => 3, "user" => "Ivan", "status" => "pending", "amount" => 200],
    ["id" => 4, "user" => "Petro", "status" => "paid", "amount" => 300],
];

$app = new ReportApp($orders, "report.txt");
$app->process();
echo $app->summary();
$app->write();