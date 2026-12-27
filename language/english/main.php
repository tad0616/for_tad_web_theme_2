<?php
defined('XOOPS_ROOT_PATH') || exit('Restricted access');

include_once XOOPS_ROOT_PATH . '/modules/tadtools/language/' . $GLOBALS['xoopsConfig']['language'] . '/theme_common.php';

/**自訂設定之語系**/
define("_TF_SHOW_VAR", "Display themes vars.");
define("_TF_SHOW_VAR_DESC", "Display all variable of tad_themes module that you could use it to design theme.");
define("_TF_FONT_FAMILY", "Theme fonts");
define("_TF_FONT_FAMILY_DEFAULT", "\"Helvetica Neue\",Helvetica,Arial,sans-serif");
define("_TF_FONT_FAMILY_DESC", "CSS font-family setup.ex:" . _TF_FONT_FAMILY_DEFAULT);
define("_TF_FOOTER_BGCOLOR", "Footer background color");
define("_TF_FOOTER_BGCOLOR_DESC", "Set footer background color.");
define("_TF_FOOTER_IMG", "Footer background image");
define("_TF_FOOTER_IMG_DESC", "Please upload a background image.");
define("_TF_FOOTER_STYLE", "Custom styles");
define("_TF_FOOTER_STYLE_DESC", "You can design footer style by CSS.");
define("_TF_TOPMENU", "Top Menu");
define("_TF_TOPMENU_DEFAULT", '[{"name":"Home","url":"index.php"},\n{"name":"News","url":"/modules/tadnews/"},\n{"name":"Photos","url":"/modules/tadgallery/"},\n{"name":"Files","url":"/modules/tad_uploader/"},\n{"name":"Contact us","url":"/modules/ugm_contact_us/"}]');
define("_TF_TOPMENU_DESC", 'json content：[{"name":"item name","url":"item url"},{...},{...}]');
