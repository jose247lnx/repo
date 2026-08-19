<?php
/**
 * Plugin OCS Inventory NG - Kaspersky Endpoint Security DB Status
 * Vista en la consola web - pestaña en el detalle del equipo
 */

print_item_header('Kaspersky - Estado de Actualizacion');

$form_name  = "affich_kesdbstatus";
$table_name = $form_name;

echo "<form name='" . $form_name . "' id='" . $form_name . "' method='POST' action=''>";

$list_fields = array(
    'Version KES'         => 'KESVERSION',
    'Hora Consulta'       => 'CURRENTTIME',
    'Inicio Actualizacion'=> 'TIMESTART',
    'Fin Actualizacion'   => 'TIMEFINISH',
    'Error Update'        => 'UPDATEFAILED',
    'Completado'          => 'COMPLETION',
    'Descargado'          => 'DLSIZE',
);

$list_col_cant_del = $list_fields;
$default_fields    = $list_fields;

$queryDetails = "SELECT * FROM kesdbstatus WHERE (HARDWARE_ID = $systemid)";

tab_req($table_name, $list_fields, $default_fields, $list_col_cant_del, $queryDetails, $form_name, 80, array());

echo "</form>";
?>
