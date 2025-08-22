<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Error.aspx.cs" Inherits="Error" %>

<!DOCTYPE html>

<html lang="en" xmlns="http://www.w3.org/1999/xhtml">

    <head runat="server">
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
        <title>Vaikom</title>
        <meta name="description" content="">
        <meta name="keywords" content="">
    
        <!-- SOCIAL MEDIA META -->
        <meta property="og:description" content="Vaikom">
        <meta property="og:image" content="images/meta-img.jpg">
        <meta property="og:site_name" content="Vaikom">
        <meta property="og:title" content="Vaikom">
        <meta property="og:type" content="website">
        <meta property="og:url" content="images/meta-img.jpg">
    
        <!-- TWITTER META -->
        <meta name="twitter:card" content="summary">
        <meta name="twitter:site" content="@Vaikom">
        <meta name="twitter:creator" content="@Vaikom">
        <meta name="twitter:title" content="Vaikom">
        <meta name="twitter:description" content="Vaikom">
        <meta name="twitter:image" content="images/meta-img.jpg">
    
        <!-- FAVICON FILES -->
        <link href="images/fav-icon.png" rel="shortcut icon">

        <!-- CSS FILES -->
        <link rel="stylesheet" href="css/font-awesome.min.css">
        <link rel="stylesheet" href="css/bootstrap.min.css">
        <link rel="stylesheet" href="css/aos.css">
        <link rel="stylesheet" href="css/common.css">
        <link rel="stylesheet" href="css/animate.min.css">
        <link rel="stylesheet" href="css/hamburger.css">

        <link rel="stylesheet" href="css/quiz.css">
        <link rel="stylesheet" href="css/quiz-section.css">

        <link rel="stylesheet" href="css/pie-chart.css">

    </head>

    <body>
        <form id="form1" runat="server">
        <!--======== HEADER ========-->
        <div class="header">
            <div class="logo">
                <img src="images/logo.png">
            </div>
            <div class="menuList">
                <ul>
                    <li><a href="http://vaikom100.org/">Home</a></li>
                    <li><a href="the-history.html">The History</a></li>
                    <li><a href="periyar-and-vaikom.html">Periyar & Vaikom</a></li>
                    <li><a href="vaikom-centenary.html">Vaikom 100 Centenary</a></li>
                    <!-- <li><a href="choose-language.aspx">Take the Quiz</a></li> -->
                    <!-- <li><a href="http://vaikom100.org/#news-updates">News & Updates</a></li> -->
                </ul>
            </div>
            <div class="language_switcher_mob">
                <div class="lang-list">
                    <img onclick="window.location.href='#'" data-toggle="tooltip" data-placement="bottom" title="Switch to Tamil" src="images/tamil.png">
                </div>
                    <span class="line"></span>
                <div class="lang-list">
                    <img onclick="window.location.href='#'" data-toggle="tooltip" data-placement="bottom" title="Switch to Malayalam" src="images/malayalam.png">
                </div>
            </div>
            <div class="menu-wrap">
                <input type="checkbox" class="toggler">
                <div class="hamburger"><div></div></div>
                <div class="menu">
                  <div>
                    <div>
                      <ul>
                        <li><a href="http://vaikom100.org/">Home</a></li>
                        <li><a href="the-history.html">The History</a></li>
                        <li><a href="periyar-and-vaikom.html">Periyar & Vaikom</a></li>
                        <li><a href="vaikom-centenary.html">Vaikom 100 Centenary</a></li>
                        <!-- <li><a href="choose-language.aspx">Take the Quiz</a></li> -->
                        <li><a href="http://vaikom100.org/#news-updates">News & Updates</a></li>
                      </ul>
                    </div>
                  </div>
                </div>
            </div>
        </div>
        <!--======== END: HEADER ========-->

     

        <div><asp:Label ID="lblmsg" runat="server" Text=""></asp:Label> 
        </div>
    </form>
</body>
</html>
