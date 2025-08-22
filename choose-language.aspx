<%@ Page Language="C#" AutoEventWireup="true" CodeFile="choose-language.aspx.cs" Inherits="choose_language" %>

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

    </head>

    <body>
        <form id="form1" runat="server">
         <asp:ScriptManager ID="script1" runat="server"></asp:ScriptManager>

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
                    <!-- <li><a class="active" href="choose-language.aspx">Take the Quiz</a></li> -->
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
                        <!-- <li><a href="http://vaikom100.org/#news-updates">News & Updates</a></li> -->
                      </ul>
                    </div>
                  </div>
                </div>
            </div>
        </div>
        <!--======== END: HEADER ========-->

        <!--======== BANNER ========-->
        <div class="banner-section">
            <div class="banner-right">
                <img src="images/inner-banner/banner-img.png">
            </div>
            <div class="banner-title">
                <h4>PERIYAR <span>Quiz</span></h4>
            </div>
            <div class="language_switcher">
                <div class="lang-list">
                    <img onclick="window.location.href='#'" data-toggle="tooltip" data-placement="left" title="Switch to Tamil" src="images/tamil.png">
                </div>
                    <span class="line"></span>
                <div class="lang-list">
                    <img onclick="window.location.href='#'" data-toggle="tooltip" data-placement="left" title="Switch to Malayalam" src="images/malayalam.png">
                </div>
            </div>
        </div>
        <!--======== END: BANNER ========-->

        <!--======== CHOOSE LANGUAGES ========-->
        <div class="row mx-auto col-lg-12 mt-sm-5 mt-3 mb-5">
            <div class="col-lg-9 leftside-img">
                <p>
                    Lorem ipsum dolor sit amet consectetur. A phasellus velit pharetra sollicitudin lacinia diam. Ut faucibus fermentum potenti auctor neque vestibulum in a elementum. Auctor a id ultricies in velit consequat. Fermentum tortor adipiscing id eu in duis. Dictum lobortis quis consequat phasellus interdum eget habitasse 
                </p>

                <div class="mt-sm-5 pt-4">
                    <div class="registrationFieldBox mb-5">
                        <div class="container-fluid pb-4">
                            <div>
                                <div class="d-flex pb-1 justify-content-between registerBorderBottom">
                                    <div>
                                        <div class="pt-sm-4 pt-3 pl-2">
                                            <h4 class="mediumFont " style="text-transform: capitalize;">Languages
                                            </h4>
                                            <!-- <p>
                                                Lorem ipsum Dolor sit
                                            </p> -->
                                        </div>
                                    </div>

                                </div>
                                <div>
                                  

                                    <div class="row mx-0 pt-lg-5 pt-3">
                                        <div class="col-lg-4 col-sm-4 mb-lg-0 mb-3 px-0 px-sm-3">
                                            <div>
                                                <div class="f-18 mediumFont text-center text-sm-left">Select Language <span
                                                        class="starIcon">*</span></div>
                                            </div>
                                        </div>
                                        <div class="col-lg-8 col-sm-8 px-0 px-sm-3">
                                            <div class="d-sm-flex lang-radio">
                                                 <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                <ContentTemplate>  
                                                <asp:RadioButtonList runat="server" ID="rbLanguage" AutoPostBack="true" RepeatDirection="Horizontal" RepeatLayout="Flow" >
                                                    <asp:ListItem Value="Tamil">Tamil</asp:ListItem>
                                                  <asp:ListItem Value="English">English</asp:ListItem>
                                                    <asp:ListItem Value="Malayalam">Malayalam</asp:ListItem>
                                                </asp:RadioButtonList>
                                                        </ContentTemplate>
                                                </asp:UpdatePanel>
                                                <!-- <div class="mr-3">
                                                   <span id="rbLanguage"><input id="rbLanguage_0" type="radio" name="rbLanguage" value="Tamil" /><label for="rbLanguage_0">Tamil</label></span>
                                                </div>
                                                <div class="mr-3">
                                                    <span><input id="rbLanguage_1" type="radio" name="rbLanguage" value="Malayalam" /><label for="rbLanguage_1">Malayalam</label></span>
                                                 </div>
                                                 <div class="">
                                                    <span><input id="rbLanguage_2" type="radio" name="rbLanguage" value="English" /><label for="rbLanguage_2">English</label></span>
                                                 </div> -->
                                                
                                            </div>
                                            <div class="errorMessage">
                                                <asp:RequiredFieldValidator ID="rvLanguage" runat="server" ValidationGroup="UserValidationGroup"
                                                ControlToValidate="rbLanguage" ErrorMessage="Please select language" SetFocusOnError="true"
                                                Display="Dynamic">
                                              </asp:RequiredFieldValidator>                                            </div>
                                        </div>
                                    </div>
                                
                                    <div class="row mx-0 pt-lg-5 pt-3">
                                        <div class="col-lg-12 d-flex justify-content-center">
                                            <div>
                                                <asp:Button ID="btnSubmit" runat="server" Text="Let's Ride" CssClass="submitButton" ValidationGroup="UserValidationGroup"
                                OnClick="btnSubmit_Click" />
                                                <!-- <input onclick="window.location.href='registration.html'" type="submit" name="btnSubmit" value="Submit" id="btnSubmit" class="submitButton" /> -->
                                                
                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>

                    </div>
                </div>
           
            </div>
            <div class="col-lg-3 col-sm-6 mx-auto rightside-img">
                <img src="images/quiz/right-side-img.png">
            </div>
        </div>
        <!--======== END: CHOOSE LANGUAGES ========-->
        
        <!--======== FOOTER SECTION ========-->
        <footer>
            <div class="col-lg-12 row mx-0">
                <div class="col-lg-3 col-sm-3 align-self-center">
                    <p>
                        &#169;
                        <script>
                            document.write(new Date().getFullYear())
                        </script>
                    </p>
                </div>
                <div class="col-lg-6 col-sm-6 align-self-center">
                    <ul>
                        <li><a href="#" target="_blank"><img src="images/icons/facebook.png"></a></li>
                        <li><a href="#" target="_blank"><img src="images/icons/twitter.png"></a></li>
                        <li><a href="#" target="_blank"><img src="images/icons/youtube.png"></a></li>
                    </ul>
                </div>
                <div class="col-lg-3 col-sm-3 align-self-center text-center text-sm-right">
                    <a href="http://duffldigital.com/" class="text-uppercase" target="_blank" style="letter-spacing: 1.5px; font-size: 10px;">Duffl Digital</a>
                </div>
            </div>
        </footer>
        <!--======== END: FOOTER SECTION ========-->
       

        <!-- JS FILES -->

        <script src="js/jquery.min.js"></script>
        <script src="js/popper.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <!--ToolTip-->
        <script src="js/jquery.slim.min.js"></script>
        <script src="js/bootstrap.bundle.min.js"></script>
        <!--End:ToolTip-->
        <script src="js/aos.js"></script>




        <script>  AOS.init();</script>
       

        <script>
            $(function () {
                $('[data-toggle="tooltip"]').tooltip()
            })
        </script>
        

       
       <script>
            jQuery(function($) {
        
            // Function which adds the 'animated' class to any '.animatable' in view
            var doAnimations = function() {
                
                // Calc current offset and get all animatables
                var offset = $(window).scrollTop() + $(window).height(),
                    $animatables = $('.animatable');
                
                // Unbind scroll handler if we have no animatables
                if ($animatables.length == 0) {
                $(window).off('scroll', doAnimations);
                }
                
                // Check all animatables and animate them if necessary
                    $animatables.each(function(i) {
                var $animatable = $(this);
                        if (($animatable.offset().top + $animatable.height() - 20) < offset) {
                    $animatable.removeClass('animatable').addClass('animated');
                        }
                });
            
                };
            
            // Hook doAnimations on scroll, and trigger a scroll
                $(window).on('scroll', doAnimations);
            $(window).trigger('scroll');
            
            });
        </script>
       </form>
    </body>

</html>