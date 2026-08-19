<?php
/**
 * Plugin OCS Inventory NG - Kaspersky Endpoint Security DB Status
 */

function extension_install_kesdbstatus()
{
    $commonObject = new ExtensionCommon;
    $commonObject->sqlQuery("DROP TABLE IF EXISTS `kesdbstatus`");
    $commonObject->sqlQuery("CREATE TABLE `kesdbstatus` (
        `ID`           INT(11)     NOT NULL AUTO_INCREMENT,
        `HARDWARE_ID`  INT(11)     NOT NULL,
        `KESVERSION`   VARCHAR(64) DEFAULT NULL,
        `CURRENTTIME`  VARCHAR(32) DEFAULT NULL,
        `TIMESTART`    VARCHAR(32) DEFAULT NULL,
        `TIMEFINISH`   VARCHAR(32) DEFAULT NULL,
        `UPDATEFAILED` VARCHAR(32) DEFAULT NULL,
        `COMPLETION`   VARCHAR(16) DEFAULT NULL,
        `DLSIZE`       VARCHAR(32) DEFAULT NULL,
        PRIMARY KEY (`ID`, `HARDWARE_ID`)
    ) ENGINE=INNODB;");
}

function extension_delete_kesdbstatus()
{
    $commonObject = new ExtensionCommon;
    $commonObject->sqlQuery("DROP TABLE IF EXISTS `kesdbstatus`");
}

function extension_upgrade_kesdbstatus()
{
}
