<%@ Page Language="C#" AutoEventWireup="true" CodeFile="quizscore.aspx.cs" Inherits="quizscore" %>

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

     

        <!--======== CHOOSE LANGUAGES ========-->
        <div class="row mx-auto col-lg-12 mt-sm-3 mt-3 mb-5">
           
            <div class="registerBgColor col-lg-12 px-0">
                <div class="container-fluid">
                    <div class="row py-3 justify-content-center">
                        <div class="col-lg-9 pt-5">
                            <div>
                                <div class="registrationBox p-3">
                                    <div class="text-uppercase">
                                        <h3 class="whiteColor mediumFont text-center mb-0">Congratulations !</h3>
                                    </div>
                                </div>
    
                                <div class="mt-5">
                                    <div class="registrationFieldBox mb-5">
                                        <div>
                                           <div class="p-lg-5 p-3 stripeBg registrationBox1">
                                               <div class="text-center">
                                                   <h2 class="mb-4 semiBold">You Have Scored </h2>  
                                               </div>
                                               <div>
                                                   <div class="d-flex justify-content-center">
                                                <div class="dynamic-pie__container">

                                                        <asp:PlaceHolder ID="phScrore" runat="server"></asp:PlaceHolder>
                                                 
                                                   
                                                  </div>
                                               </div>
                                                  
                                                 <div class="pt-3">
                                                     <div class="row mx-0">
                                                         <div class="col-sm-4 d-flex align-items-center pt-2 justify-content-sm-end justify-content-start jusStart">
                                                             <div>
                                                                 <div class="d-flex">
                                                                     <div class="pr-3">
                                                                         <img src="./images/quiz/close-2.svg" />
                                                                     </div>
                                                                     <div class="blackColor mediumFont">
                                                                        <asp:Label ID="lblNoOfQuestionAttempted" runat="server"></asp:Label> / <asp:Label ID="lblNoOfQuestion"
                                                                        runat="server"></asp:Label> Answered                                                                     </div>
                                                                 </div>
                                                             </div>
                                                         </div>
                                                         <div class="col-sm-4 d-flex align-items-center pt-2 justify-content-sm-center justify-content-start jusStart">
                                                            <div>
                                                                <div class="d-flex">
                                                                    <div class="pr-3">
                                                                        <img src="./images/quiz/close-1.svg" />
                                                                    </div>
                                                                    <div class="blackColor mediumFont">
                                                                        <asp:Label ID="lblCorrectAns" runat="server"></asp:Label> Correct
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="col-sm-4 d-flex align-items-center pt-2 justify-content-sm-start justify-content-start jusStart">
                                                            <div>
                                                                <div class="d-flex">
                                                                    <div class="pr-3">
                                                                        <img src="./images/quiz/close.svg" />
                                                                    </div>
                                                                    <div class="blackColor mediumFont">
                                                                        <asp:Label ID="lblWrongAns" runat="server"></asp:Label> Incorrect
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                     </div>
                                                  
                                                 </div>
                                                 <div class="pt-5 d-flex justify-content-center flex-wrap">
                                                     <div class="flexColumn text-center">

                                                        <asp:Button ID="btnsubmit" runat="server" Text="Review Answers" CssClass="submitButton mx-5 mt-3 marginRight0"
                                                        OnClick="btnReview_Click" />
                                                        
                                                       <%-- <asp:Button ID="btntryAgain" runat="server" Text="Try Again!" CssClass="tryAgain mr-5 mt-3 marginRight0"
                                                        OnClick="btnsubmit_Click" /> --%>
                                                        
                                                        <asp:Button ID="btnViewCertificate" runat="server" Text="View Certificate" CssClass="submitButton mx-5 mt-3 marginRight0" OnClientClick="target ='_blank';" Visible="false"
                                                        OnClick="btnViewCertificate_Click" />

                                                         <!-- <input type="submit" name="btnsubmit" value="Review Answers" id="btnsubmit" class="submitButton mr-sm-5 mt-3 marginRight0" />
                                                   
                                                          <input type="submit" name="btntryAgain" value="Try Again!" id="btntryAgain" class="tryAgain mr-sm-5 mt-3 marginRight0" />
                                                      -->
                                                     </div>
                                                 </div>
                                               </div>
    
                                           </div>
                                        </div>
    
                                    </div>
                                </div>
                            </div>
                        </div>
                        
    
                    </div>
                </div>
    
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
        <script src="js/aos.js"></script>





        <script>  AOS.init();</script>
       

       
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