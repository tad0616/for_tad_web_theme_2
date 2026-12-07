<?php
defined('XOOPS_ROOT_PATH') || exit('Restricted access');

xoops_load('XoopsFormRendererBootstrap5');
XoopsFormRenderer::getInstance()->set(new XoopsFormRendererBootstrap5());

global $xoopsTpl, $WebID;
if (!empty($_SESSION['xoops_version']) && (int) $_SESSION['xoops_version'] < 20511 && is_object($xoopsTpl) && method_exists($xoopsTpl, 'register_function')) {
    if (!function_exists('xoBlock')) {
        function xoBlock()
        {
            return;
        }
    }
    $xoopsTpl->register_function('xoBlock', 'xoBlock');
}

$webId = (int) $WebID;
if ($webId > 0) {
    $tad_web_config_file = XOOPS_VAR_PATH . "/tad_web/{$webId}/tad_web_config.json";
    if (is_file($tad_web_config_file)) {
        $json = file_get_contents($tad_web_config_file);
        if (is_string($json)) {
            $tad_web_config = json_decode($json, true);
            if (is_array($tad_web_config) && is_object($xoopsTpl)) {
                foreach ($tad_web_config as $key => $value) {
                    $xoopsTpl->assign($key, $value);
                }
            }
        }
    }
}
