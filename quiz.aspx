<%@ Page Language="C#" AutoEventWireup="true" CodeFile="quiz.aspx.cs" Inherits="quiz" %>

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
<style>
    .overlay-popup-bg {
	position: fixed;
	top: 0;
	bottom: 0;
	left: 0;
	right: 0;
	background: rgba(0, 0, 0, 0.7);
	transition: opacity 500ms;
	display: none;
	z-index: 11111;
}
.popup {
	margin: 35px auto;
	padding: 30px 20px;
	background: #fff;
	border-radius: 5px;
	width: 30%;
	position: relative;
	transition: all .5s ease-in-out;
	top: 100px;
}
.popup .close {
	position: absolute;
	top: 6px;
	right: 10px;
	transition: all 200ms;
	font-size: 23px;
	font-weight: bold;
	text-decoration: none;
	color: #333;
    cursor: pointer;
}
.popup .close:hover {
  	color: #C54E47;
}
.popup .content {
  	max-height: 30%;
  	overflow: auto;
/*	margin-top: 5%;*/
	text-align: center;
/*	font-weight: bold;*/
padding: 5px;
}
.popup .content h3 {
    font-size: 20px;
    margin: auto;
}
.popup .content a {
    font-size: 15px;
}
.popup .content a:hover {
    text-decoration: none;
}
</style>
    </head>

    <body>
        <form id="form1" runat="server">
            <input type="hidden" id="refresh" value="no">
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
                    <div class="row pb-3 justify-content-center wrap-reverse">
                        <div class="col-xl-8 col-lg-10 pt-4">
                            <div>
                                <div class="registrationBox p-3">
                                    <div class="row mx-0">
                                        <div class="col-lg-4 col-md-4 col-sm-4 col-xs-12 d-flex justify-content-sm-start justify-content-center centerBottom">
                                            <div>
                                                <div class="f-18 whiteColor  text-uppercase">
                                                   <span id="lblLevels" style="display: none;">Level 1</span>
                                                    <!-- <span
                                                        class="px-3">|</span> -->
                                                        <asp:Label ID="lblLanguage" runat="server"></asp:Label>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-lg-4 col-md-4 col-sm-4 col-xs-12 d-flex justify-content-center centerBottom">
                                            <div>
                                                <div class="f-18 whiteColor mediumFont " style="text-transform: capitalize;">
                                                    Enjoy your Quiz Ride !
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-lg-4 col-md-4 col-sm-4 col-xs-12 d-flex justify-content-sm-end justify-content-center centerBottom">
                                            <div>
                                                <div class="f-18 whiteColor  text-uppercase">
                                                    Total Questions :  <asp:Label ID="lblTotQuestion" runat="server"></asp:Label>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
    
                                <div class="mt-4">
                                    <!-- <div class="registrationFieldBox mb-5">
    
                                    </div> -->
                                    <div>
                                        <asp:Label ID="Label1" runat="server" Visible="False"></asp:Label>
                                        <asp:Label ID="Label2" runat="server" Visible="False"></asp:Label>
                                        
                                        
                                        <input type="hidden" id="lefttime" value="01:00" runat="server" />
                                        <input type="hidden" id="statusid" value="0" runat="server" />
                                        <input type="hidden" id="hdntakentime" runat="server" />
                                        
                                        <asp:Label ID="lblRegID" runat="server" Visible="False"></asp:Label>

                                        <input type="hidden" id="hdnRegID" runat="server" />
                                        <input type="hidden" id="hdnQuizNo" runat="server" />

                                        <div id="resultsContentWrapOne">
                                            <asp:Label ID="lblResult" runat="server" Visible="False"></asp:Label>
                                            
                                            <input type="hidden" class="current_page" />
                                            <input type="hidden" class="show_per_page" />
                                            <input type='hidden' class='total_no_pages' />

                                            <asp:Repeater ID="rprQuiz" runat="server">
                                                <ItemTemplate>
                                                    <asp:HiddenField ID="hdnQuestionsID"
                                                        Value='<%# DataBinder.Eval(Container.DataItem,"Sno") %>'
                                                        runat="server" />
                                                    <asp:HiddenField ID="hdnCorrectAns"
                                                        Value='<%# DataBinder.Eval(Container.DataItem,"Answer") %>'
                                                        runat="server" />
                                                    <div class="registrationFieldBox mb-4">
                                                        <div class="line-content p-3 position-relative">
                                                            <div>
                                                                <div class="questionNumber"> <%#Container.ItemIndex +1 %>
                                                                </div>
                                                            </div>
                                                            <div class="pl-3 pb-3 registerBorderBottom mediumFont">
                                                                <asp:Label ID="lblQuestions" CssClass="quest" runat="server"
                                                                    Text='<%# DataBinder.Eval(Container.DataItem,"Questions") %>'>
                                                                </asp:Label>
                                                            </div>
                                                            <div class="pt-3">
                                                                <div class="d-flex flex-wrap">
                                                                    <div class="answerWidth">
                                                                        <asp:RadioButton CssClass="rdb" ID="rbOptions1"
                                                                            GroupName="options" runat="server"
                                                                            Text='<%# DataBinder.Eval(Container.DataItem,"OptionsA") %>' />
                                                                        <br />
                                                                        <asp:RadioButton CssClass="rdb" ID="rbOptions2"
                                                                            GroupName="options" runat="server"
                                                                            Text='<%# DataBinder.Eval(Container.DataItem,"OptionsB") %>' />
                                                                        <br />
                                                                        <asp:RadioButton CssClass="rdb" ID="rbOptions3"
                                                                            GroupName="options" runat="server"
                                                                            Text='<%# DataBinder.Eval(Container.DataItem,"OptionsC") %>' />
                                                                        <br />
                                                                        <asp:RadioButton CssClass="rdb" ID="rbOptions4"
                                                                            GroupName="options" runat="server"
                                                                            Text='<%# DataBinder.Eval(Container.DataItem,"OptionsD") %>' />
                                                                        <br />
                                                                    </div>
    
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:Repeater>


                                                
                                        </div>
                                        <div id="page_navigation"
                                            class="d-sm-flex d-block justify-content-center jusCenter align-items-center py-4 flex-wrap">
    
                                            
                                        </div>
    
                                    </div>
                                </div>
                            </div>
                        </div>
    
                        <div class="col-lg-12 px-0">
                            <div class="stickyMenu">
                                <div class="col-xl-8 col-lg-10 pt-4 mx-auto">
                                    <div class="d-flex justify-content-between">
                                        <div class="d-flex">
                                            <div class="countdown-label mediumFont align-self-center mr-2">
                                                <h5 class="mb-0">Time Left </h5>
                                            </div>
                                            <div id="showlefttime">
                                            </div>
                                        </div>
                                        <div id="dvfinish" class="align-self-center" style="display:none;">
                                            <asp:Button ID="btnFinish" runat="server" OnClientClick="javascript:return confirmSubmit();" Text="Finish Quiz"
                                            OnClick="btnFinish_Click" CssClass="submitButton ml-auto" />
                                            <!-- <input type="submit" name="btnFinish" value="Finish Quiz" onclick="javascript:return confirmSubmit();" id="btnFinish" class="submitButton ml-2" /> -->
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
        <div id="dvtimeUp" class="overlay-popup-bg" style="display:none">
        <div class="popup">
            <div class="content">
             
                <h3>Sorry ! Your Time is Over</h3>
                <br />
                <div class="login-form" >
                
                     <div class="group">
                  <asp:Button ID="Button2" runat="server" CssClass="btn btn-success py-0 px-2 mr-2" Text="Submit Test" 
                                            CausesValidation="true" OnClick="btntimeup_Click" ClientIDMode="Static" OnClientClick=" this.value='Please wait..';this.style.display='none';getElementById('bWait21').style.display = '';"      /> 
                    <input type="button" class="btn btn-success py-0 px-2 mr-2" id="bWait21"  value="Please wait ..." disabled="disabled" style="display:none" />
                        
                                  
          </div>
                         </div>
            </div>
                           
        </div>
    </div>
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

        <script src="js/quiz-pagination.js"></script>




        <script>  AOS.init();</script>
       

        <script>
            $(function () {
                $('[data-toggle="tooltip"]').tooltip()
            })
        </script>
        

        <script language="javascript">
            $(document).ready(function () {
                paginateit('#resultsContentWrapOne');
            });
            var str1 = new String();
            var lmin;
            var lsec;
            var leftmin = 01;
            var leftsec = 59;
            var i = 0;
            $(document).ready(function () {
                str1 = document.getElementById("lefttime").value;                
                if (parseInt(document.getElementById("statusid").value) > 0) {
                    leftmin = str1.substring(0, 2);
                    leftsec = str1.substring(3, 5)
                    getremainingtim();
                }
                else {

                }
            });
            var timleft;
            function getremainingtim() {

                if (parseInt(leftsec) > 0) {
                    leftsec = parseInt(leftsec) - 1;
                    document.getElementById("showlefttime").innerHTML = "00:" + String(leftmin).padStart(2, '0') + ":" + String(leftsec).padStart(2, '0') + "";
                    document.getElementById("hdntakentime").value = leftmin + ":" + leftsec;
                }
                else {
                    if (parseInt(leftsec) == 0) {

                        if (parseInt(leftmin) != 0)
                            leftmin = parseInt(leftmin) - 1;
                        if (parseInt(leftmin) == 0 && i == 1) {
                            //alert("Sorry ! Your Time is Over");
                             $("#dvtimeUp").attr("style", "display:block");
                            document.getElementById("showlefttime").innerHTML = "Your Time is Over";
                            clearTimeout(timleft);
                        }
                        else {
                            leftsec = 59;
                            if (parseInt(leftmin) == 0)
                                i = 1;
                            document.getElementById("showlefttime").innerHTML = "00:" + String(leftmin).padStart(2, '0') + ":" + String(leftsec).padStart(2, '0') + "";
                            document.getElementById("hdntakentime").value = leftmin + ":" + leftsec;
                        }
                    }
                    //document.getElementById("showlefttime").innerHTML = "Your Left Time  is :" + leftmin + " Minutes ," + leftsec + " Seconds";
                }
                timleft = setTimeout("getremainingtim()", 1000);
            }
            function clearTimeout(timleft) {
                timleft = 0;
                //var regID = document.getElementById("hdnRegID").value;
                //var qzno = document.getElementById("hdnQuizNo").value;
                //location.href = "quizscore.aspx?RegID=" + regID + "&QzNo=" + qzno + "";
            }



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


$(document).ready(function(e) {
    var $input = $('#refresh');

    $input.val() == 'yes' ? location.reload(true) : $input.val('yes');
});
        </script>
       </form>
    </body>

</html>