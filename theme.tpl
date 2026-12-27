<!DOCTYPE html>
<html lang="<{$xoops_langcode|default:''|escape}>">
    <head>
        <{assign var="bootstrap" value=$smarty.session.bootstrap|default:5}>
        <!--目前$_SESSION['bootstrap']="<{$bootstrap|default:''|escape}>"; -->
        <!--將目前的資料夾名稱，設定為樣板標籤變數 theme_name-->
        <{assign var="theme_name" value=$xoTheme->folderName}>
        <!--目前佈景=<{$theme_name|default:''|escape}> -->
        <{assign var="bootstrap" value=5}>

        <{include file="$xoops_rootpath/modules/tadtools/themes_common/meta.tpl"}>
        <!-- 網站的標題及標語 -->
        <title><{$xoops_sitename|default:''|escape:'html':'UTF-8':false}> - <{$xoops_pagetitle|default:''|escape:'html':'UTF-8':false}></title>

        <{$module_css|default:''}>
        <{include file="$xoops_rootpath/modules/tadtools/themes5_tpl/link_css.tpl"}>
        <link href="<{$xoops_url|default:''|escape}>/modules/tadtools/css/iconize.css" rel="stylesheet" media="screen" type="text/css" />
        <link rel="stylesheet" type="text/css" media="all"  href="<{$xoops_imageurl|default:''|escape}>/css/style.css" />

        <!-- 給模組套用的樣板標籤 -->
        <{$xoops_module_header|default:''}>

        <style>
            <{assign var="web_id_safe" value=$WebID|default:''}>
            <{if $theme_display_mode|default:'' !="blank"}>
                body{
                font-family: "Microsoft JhengHei UI";
                <{if $bg_color|default:false}>background-color: <{$bg_color|default:''|escape}>;<{/if}>
                <{if $web_bg|default:false}>
                    <{if $web_bg|replace:"bg_`$web_id_safe`_":'' != $web_bg}>
                        background-image: url('<{$xoops_url|default:''|escape}>/uploads/tad_web/<{$web_id_safe|escape}>/bg/<{$web_bg|default:''|escape}>');
                    <{else}>
                        background-image: url('<{$xoops_url|default:''|escape}>/modules/tad_web/images/bg/<{$web_bg|default:''|escape}>');
                    <{/if}>
                <{/if}>
                <{if $bg_repeat|default:false}>background-repeat: <{$bg_repeat|default:''|escape}>;<{/if}>
                <{if $bg_attachment|default:false}>background-attachment: <{$bg_attachment|default:''|escape}>;<{/if}>
                <{if $bg_postiton|default:false}>background-position: <{$bg_postiton|default:''|escape}>;<{/if}>
                <{if $bg_size|default:false}>background-size: <{$bg_size|default:''|escape}>;<{/if}>
                }
            <{else}>
                body{
                font-family: "Microsoft JhengHei UI";
                }
            <{/if}>

            .sf-menu a{
                color: <{$navbar_color|default:''|escape}>;
            }
            .sf-menu a:hover{
                color: <{$navbar_color_hover|default:''|escape}>;
            }

            .sf-menu{
                width: 100%;
                float: none;
            }
            .sf-menu, .sf-menu * {
                font-size: <{$menu_font_size|default:''|escape}>;
            }

            #tad_sf_menu{
                background-color: <{$navbar_bg_top|default:''|escape}>;
                z-index:197;
            }

            .web_center_block {
                color: <{$center_text_color|default:''|escape}> ;
            }

            .web_center_block a{
                color: <{$center_link_color|default:''|escape}> ;
            }

            .web_center_block a:hover{
                color: <{$center_hover_color|default:''|escape}> ;
            }

            .web_center_block h1,.web_center_block h2,.web_center_block h3{
                color: <{$center_header_color|default:''|escape}>;
                text-shadow: 1px 1px 0 <{$center_border_color|default:''|escape}>, -1px -1px 0 <{$center_border_color|default:''|escape}>, 1px -1px 0 <{$center_border_color|default:''|escape}>, -1px 1px 0 <{$center_border_color|default:''|escape}>,1px 0px 0 <{$center_border_color|default:''|escape}>, -1px 0px 0 <{$center_border_color|default:''|escape}>, 0px -1px 0 <{$center_border_color|default:''|escape}>, 0px 1px 0 <{$center_border_color|default:''|escape}>;
            }

            .web_side_block {
                color: <{$side_text_color|default:''|escape}> ;
            }

            .web_side_block a{
                color: <{$side_link_color|default:''|escape}> ;
            }

            .web_side_block a:hover{
                color: <{$side_hover_color|default:''|escape}> ;
            }

            .web_side_block h1,.web_side_block h2,.web_side_block h3{
                color: <{$side_header_color|default:''|escape}>;
                text-shadow: 1px 1px 0 <{$side_border_color|default:''|escape}>, -1px -1px 0 <{$side_border_color|default:''|escape}>, 1px -1px 0 <{$side_border_color|default:''|escape}>, -1px 1px 0 <{$side_border_color|default:''|escape}>,1px 0px 0 <{$side_border_color|default:''|escape}>, -1px 0px 0 <{$side_border_color|default:''|escape}>, 0px -1px 0 <{$side_border_color|default:''|escape}>, 0px 1px 0 <{$side_border_color|default:''|escape}>;
            }

            .list-group, .list-group-item, .well{
                background: transparent url('<{$xoops_imageurl|default:''|escape}>/images/tran50.png');
            }

            .sf-menu a{
                color: <{$navbar_color|default:''|escape}>;
                border-top: none;
            }

            .sf-arrows .sf-with-ul:after {
                border-top-color: <{$navbar_color|default:''|escape}>;
            }

            .sf-arrows > li > .sf-with-ul:focus:after,
            .sf-arrows > li:hover > .sf-with-ul:after,
            .sf-arrows > .sfHover > .sf-with-ul:after {
                border-top-color: <{$navbar_color_hover|default:''|escape}>; /* IE8 fallback colour */
            }

            .sf-arrows ul .sf-with-ul:after {
                border-left-color: <{$navbar_color|default:''|escape}>;
            }

            .sf-arrows ul li > .sf-with-ul:focus:after,
            .sf-arrows ul li:hover > .sf-with-ul:after,
            .sf-arrows ul .sfHover > .sf-with-ul:after {
                border-left-color: <{$navbar_color_hover|default:''|escape}>;
            }

        </style>
    </head>

    <body <{$prism_setup|default:''}>>
        <{if $web_display_mode|default:''=="no"}>
            <h1 class="visually-hidden">Site closed</h1>
            <div class="container" id="container" style="background-color: <{$container_bg_color|default:''|escape}>;">
                <div id="top" style="height:1px;"></div>
                <header style="margin-top: 10px;">
                    <{include file="$xoops_rootpath/modules/tad_web/templates/tad_web_header.tpl"}>
                </header>

                <div class="row">
                    <nav aria-label="主選單">
                        <{include file="$xoops_rootpath/modules/tadtools/themes_common/menu/superfish/menu.tpl"}>
                    </nav>

                    <main class="col-sm-12 text-center" id="web_center_block">
                        <a href="index.php">
                            <img src="<{$xoops_url|default:''|escape}>/modules/tad_web/images/site_close.png" alt="The web does not exist!">
                        </a>
                    </main>
                </div>
            </div>
        <{elseif $theme_display_mode|default:'' =="blank"}>
            <{if $blank_kind|default:''=="content"}>
                <{include file="$xoops_rootpath/modules/tad_web/templates/tad_web_blank.tpl"}>
            <{else}>
                <{include file="$xoops_rootpath/modules/tad_web/templates/tad_web_blocks_demo.tpl"}>
            <{/if}>
        <{else}>
            <div class="container" id="container" style="background-color: <{$container_bg_color|default:''|escape}>;">
                <div id="top" style="height:1px;"></div>
                <header style="margin-top: 10px;">
                    <{include file="$xoops_rootpath/modules/tad_web/templates/tad_web_header.tpl"}>
                </header>
                <div class="row">
                    <div class="col-sm-12">
                        <nav aria-label="主選單">
                            <{include file="$xoops_rootpath/modules/tadtools/themes_common/menu/superfish/menu.tpl"}>
                        </nav>
                    </div>
                </div>

                <{if $theme_side|default:''=="none"}>
                    <main class="web_center_block" id="web_center_block">
                        <{include file="$xoops_rootpath/modules/tad_web/templates/tad_web_blocks_center.tpl"}>
                    </main>
                <{else}>
                    <div class="row">
                        <{if $theme_side|default:''=="left"}>
                            <aside class="col-sm-3 web_side_block" id="web_side_block">
                                <div <{if $side_bg_color|default:''!=$container_bg_color|default:'' }>style="background: <{$side_bg_color|default:''|escape}>; border-radius: 5px; padding: 20px 10px; margin-bottom: 20px;"<{/if}>>
                                <{include file="$xoops_rootpath/modules/tad_web/templates/tad_web_blocks_side.tpl"}>
                                </div>
                            </aside>
                        <{/if}>

                        <main class="col-sm-9 web_center_block" id="web_center_block">
                            <{include file="$xoops_rootpath/modules/tad_web/templates/tad_web_blocks_center.tpl"}>
                        </main>

                        <{if $theme_side|default:''=="right"}>
                            <aside class="col-sm-3 web_side_block" id="web_side_block">
                                <div <{if $side_bg_color|default:''!=$container_bg_color|default:''}>style="background: <{$side_bg_color|default:''|escape}>; border-radius: 5px; padding: 20px 10px; margin-bottom: 20px;"<{/if}>>
                                <{include file="$xoops_rootpath/modules/tad_web/templates/tad_web_blocks_side.tpl"}>
                                </div>
                            </aside>
                        <{/if}>
                    </div>
                <{/if}>
            </div>

            <footer id="tad_web_footer" style="background: #000000; color: #fcfcfc; font-size: 0.8em; font-family: Arial, Tahoma, Helvetica, Comic Sans MS, Georgia; padding: 5px; margin-top: 30px;">

                <{if $_IS_EZCLASS|default:false}>
                <div class="row">
                    <div class="col-sm-6 text-start"><a href="https://class.tn.edu.tw/<{$WebID|default:''|escape}>" target="_blank" rel="noopener noreferrer">本站網址：<span style="color:#60FF88;">https://class.tn.edu.tw/<{$WebID|default:''|escape}></span><span class="visually-hidden">（另開新視窗）</span></a></div>
                    <div class="col-sm-6 text-end"><a href="https://class.tn.edu.tw" target="_blank" rel="noopener noreferrer">本站使用「班網輕鬆架」服務架設<span class="visually-hidden">（另開新視窗）</span></a></div>
                </div>
                <{else}>
                <div class="text-center">
                    <a href="http://campus-xoops.tn.edu.tw/modules/tad_modules/index.php?module_sn=16" target="_blank" rel="noopener noreferrer">tad web<span class="visually-hidden">（另開新視窗）</span></a> version: <{$your_version|default:''|escape}>
                </div>
                <{/if}>
            </footer>
        <{/if}>

        <!-- 載入bootstrap -->
        <{include file="$xoops_rootpath/modules/tadtools/themes5_tpl/bootstrap_js.tpl"}>

        <!-- 載入自訂js -->
        <{include file="$xoops_rootpath/modules/tadtools/themes5_tpl/my_js.tpl"}>

        <script type="text/javascript" src="<{$xoops_url|default:''|escape}>/modules/tadtools/jquery.sticky/jquery.sticky.js"></script>
        <script type='text/javascript'>
            $(document).ready(function(){
                $('#tad_sf_menu').sticky({topSpacing:0 , zIndex: 100});
            });
        </script>
        <{$my_code|default:''}>
        <!-- 顯示參數，開發用，開發完可刪除 -->
        <{if $show_var|default:false}>
            <{include file="$xoops_rootpath/modules/tadtools/themes_common/show_var.tpl"}>
        <{/if}>
    </body>
</html>