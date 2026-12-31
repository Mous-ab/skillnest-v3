<?php
declare(strict_types=1);

require_once __DIR__ . '/classes/Category.php';

$web = new Category(1, 'Développement web', null);
$design = new Category(2, 'Design', null);

echo $web->getName();
echo '<br>';
echo $design->getName();