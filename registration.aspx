<%@ Page Language="C#" AutoEventWireup="true" CodeFile="registration.aspx.cs" Inherits="registrationform" %>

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
       <link rel="stylesheet" href="css/jquery-ui.css" />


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

        <!--======== ABT CNT ========-->
        <div class="abt-cnt">
            <p>
                Lorem ipsum dolor sit amet consectetur. A phasellus velit pharetra sollicitudin lacinia diam. Ut faucibus fermentum potenti auctor neque vestibulum in a elementum. Auctor a id ultricies in velit consequat. Fermentum tortor adipiscing id eu in duis. Dictum lobortis quis consequat phasellus interdum eget habitasse 
            </p>
        </div>
        <!--======== END: ABT CNT ========-->

        <!--======== CHOOSE LANGUAGES ========-->
        <div class="row mx-auto col-lg-12 mt-sm-5 mt-3 mb-5">
            <div class="col-lg-9 leftside-img">
            
                <div class="">
                    <div class="registrationFieldBox mb-5">
                        <div class="container-fluid pb-4">
                            <div>
                                <div class="d-flex pb-1 justify-content-sm-between justify-content-center registerBorderBottom flex-wrap">
                                    <div>
                                        <div class="pt-4 pl-2">
                                            <h4 class="mediumFont " style="text-transform: capitalize;">Register with your
                                                details
                                            </h4>
                                            <p>
                                                Please fill all the Mandatory Fields
                                            </p>
                                        </div>
                                    </div>
                                    <!-- <div class="pb-2">
                                        <a class="nav-link px-4 py-2  d-flex align-items-center justify-content-center alreadyRegistered"
                                            href="login.html">
                                            <div class="mb-0 ">Already Registered ?</div>
                                        </a>
                                    </div> -->

                                </div>
                                <div>
                                    <div>
                                        <div class="row mx-0 pt-4">
                                            <div class="col-lg-4 col-sm-4 mb-sm-0 mb-2">
                                                <div>
                                                    <div class="f-18 mediumFont">You Are a <span
                                                            class="starIcon">*</span></div>
                                                </div>
                                            </div>
                                            <div class="col-xl-5 col-lg-8 col-sm-8">
                                                <div class="d-flex">
                                                    <div class="">
                                                        <asp:RadioButtonList runat="server"
                                                        ID="rbYouAre" RepeatDirection="Horizontal"
                                                        RepeatLayout="Flow">
                                                        <asp:ListItem Value="Student">Student
                                                        </asp:ListItem>
                                                        <asp:ListItem Value="Professional">
                                                            Professional</asp:ListItem>
                                                        <asp:ListItem Value="Others">Others
                                                        </asp:ListItem>
                                                    </asp:RadioButtonList>
                                                    </div>

                                                </div>
                                                <div class="errorMessage">
                                                    <asp:RequiredFieldValidator ID="rvYouare"
                                                    runat="server"
                                                    ValidationGroup="UserValidationGroup"
                                                    ControlToValidate="rbYouAre"
                                                    ErrorMessage="Please select option"
                                                    SetFocusOnError="true" Display="Dynamic">
                                                </asp:RequiredFieldValidator>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row mx-0 pt-4">
                                            <div class="col-lg-4">
                                                <div>
                                                    <div class="f-18 mediumFont">First Name<span
                                                            class="starIcon">*</span></div>
                                                </div>
                                            </div>
                                            <div class="col-xl-5 col-lg-8">
                                                <div>
                                                    <asp:TextBox ID="txtFirstName" runat="server"
                                                    autocomplete="off" CssClass="customInput text-capitalize">
                                                </asp:TextBox>
                                                </div>
                                                <div class="errorMessage">
                                                    <asp:RequiredFieldValidator ID="RvFirstName"
                                                    runat="server" ControlToValidate="txtFirstName"
                                                    ErrorMessage="Please enter first name"
                                                    ValidationGroup="UserValidationGroup"
                                                    Display="Dynamic" SetFocusOnError="true">
                                                </asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator
                                                    ID="RegularExpressionValidator1"
                                                    Display="Dynamic" SetFocusOnError="true"
                                                    runat="server"
                                                    ValidationGroup="UserValidationGroup"
                                                    ControlToValidate="txtFirstName"
                                                    ErrorMessage="Please enter a valid first name"
                                                    ValidationExpression="^[a-zA-Z\s.]+$">
                                                </asp:RegularExpressionValidator>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row mx-0 pt-4">
                                            <div class="col-lg-4">
                                                <div>
                                                    <div class="f-18 mediumFont">Last Name<span
                                                            class="starIcon">*</span></div>
                                                </div>
                                            </div>
                                            <div class="col-xl-5 col-lg-8">
                                                <div>
                                                    <asp:TextBox ID="txtLastName" runat="server"
                                                    autocomplete="off" CssClass="customInput text-capitalize">
                                                </asp:TextBox>
                                                </div>
                                                <div class="errorMessage">
                                                    <asp:RequiredFieldValidator
                                                    ID="RequiredFieldValidator1" runat="server"
                                                    ControlToValidate="txtLastName"
                                                    ErrorMessage="Please enter last name"
                                                    ValidationGroup="UserValidationGroup"
                                                    Display="Dynamic" SetFocusOnError="true">
                                                </asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator
                                                    ID="RegularExpressionValidator2"
                                                    Display="Dynamic" SetFocusOnError="true"
                                                    runat="server"
                                                    ValidationGroup="UserValidationGroup"
                                                    ControlToValidate="txtLastName"
                                                    ErrorMessage="Please enter a valid last name"
                                                    ValidationExpression="^[a-zA-Z\s.]+$">
                                                </asp:RegularExpressionValidator>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row mx-0 pt-4">
                                            <div class="col-lg-4">
                                                <div>
                                                    <div class="f-18 mediumFont">Date of Birth<span
                                                            class="starIcon">*</span></div>
                                                </div>
                                            </div>
                                            <div class="col-xl-5 col-lg-8">
                                                <div>
                                                    <asp:TextBox ID="txtDOB" runat="server"
                                                    CssClass="customInput" autocomplete="off" 
                                                    placeholder="Date / Month / Year"></asp:TextBox>
                                                </div>
                                                <div class="errorMessage">
                                                    <asp:RequiredFieldValidator
                                                    ID="RequiredFieldValidator2" runat="server"
                                                    ValidationGroup="UserValidationGroup"
                                                    ControlToValidate="txtDOB"
                                                    ErrorMessage="Please select your Date of Birth"
                                                    Display="Dynamic">
                                                </asp:RequiredFieldValidator>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row mx-0 pt-4">
                                            <div class="col-lg-4">
                                                <div>
                                                    <div class="f-18 mediumFont">Contact<span
                                                            class="starIcon">*</span></div>
                                                </div>
                                            </div>
                                            <div class="col-xl-5 col-lg-8">
                                                <div class="d-flex flex-wrap">
                                                    <div class="w60">
                                                        <asp:TextBox ID="txtEmail" runat="server"
                                                        autocomplete="off" CssClass="customInput"
                                                        placeholder="Enter Your Email">
                                                    </asp:TextBox>
                                                        <div class="errorMessage">
                                                            <asp:RequiredFieldValidator
                                                                                ID="RequiredFieldValidator3"
                                                                                runat="server"
                                                                                ValidationGroup="UserValidationGroup"
                                                                                ControlToValidate="txtEmail"
                                                                                ErrorMessage="Please enter your email "
                                                                                Display="Dynamic">
                                                                            </asp:RequiredFieldValidator>
                                                                            <asp:RegularExpressionValidator
                                                                                ID="RegularExpressionValidator11"
                                                                                Display="Dynamic" SetFocusOnError="true"
                                                                                runat="server"
                                                                                ValidationGroup="UserValidationGroup"
                                                                                ControlToValidate="txtEmail"
                                                                                ErrorMessage="Please enter a valid email address"
                                                                                ValidationExpression="^([a-zA-Z0-9_\-\.]+)@[a-z0-9-]+(\.[a-z0-9-]+)*(\.[a-z]{2,3})$">
                                                                            </asp:RegularExpressionValidator>
                                                        </div>
                                                    </div>
                                                    <div class="w40">
                                                        <asp:TextBox ID="txtMobileNo" runat="server"
                                                        autocomplete="off" CssClass="customInput"
                                                        placeholder="Mobile No" MaxLength="10"></asp:TextBox>
                                                        <div class="errorMessage">
                                                            <asp:RequiredFieldValidator
                                                            ID="RequiredFieldValidator4"
                                                            runat="server"
                                                            ValidationGroup="UserValidationGroup"
                                                            ControlToValidate="txtMobileNo"
                                                            ErrorMessage="Please enter mobile no"
                                                            Display="Dynamic">
                                                        </asp:RequiredFieldValidator>
                                                         <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"  ControlToValidate="txtMobileNo" ValidationGroup="UserValidationGroup" Display="Dynamic" 
                                                   ErrorMessage="Enter valid mobile no" ValidationExpression="[0-9]{10}"></asp:RegularExpressionValidator>  

                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row mx-0 pt-4">
                                            <div class="col-lg-4">
                                                <div>
                                                    <div class="f-18 mediumFont">Address<span
                                                            class="starIcon">*</span></div>
                                                </div>
                                            </div>
                                            <div class="col-xl-5 col-lg-8">
                                                <div>
                                                    <asp:TextBox ID="txtAddrLine" CssClass="customInput"
                                                    autocomplete="off" runat="server"
                                                    placeholder="Address"></asp:TextBox>
                                              <div class="errorMessage">
                                                <asp:RequiredFieldValidator
                                                ID="RequiredFieldValidator5" runat="server"
                                                ValidationGroup="UserValidationGroup"
                                                ControlToValidate="txtAddrLine"
                                                ErrorMessage="Please enter your address"
                                                Display="Dynamic" Font-Size="Small">
                                            </asp:RequiredFieldValidator>
                                                    </div>
                                                </div>
                                                <div class="d-sm-flex pt-4">
                                                    <div class="w50 p-r-10">
                                                        <asp:DropDownList ID="ddlCountry" runat="server"
                                                        CssClass="customSelect">
                                                        <asp:ListItem>Select Country</asp:ListItem>
                                                        <asp:ListItem>Afghanistan</asp:ListItem>
                                                        <asp:ListItem>Albania</asp:ListItem>
                                                        <asp:ListItem>Algeria</asp:ListItem>
                                                        <asp:ListItem>American Samoa</asp:ListItem>
                                                        <asp:ListItem>Andorra</asp:ListItem>
                                                        <asp:ListItem>Angola</asp:ListItem>
                                                        <asp:ListItem>Anguilla</asp:ListItem>
                                                        <asp:ListItem>Antigua and Barbuda
                                                        </asp:ListItem>
                                                        <asp:ListItem>Argentina</asp:ListItem>
                                                        <asp:ListItem>Armenia</asp:ListItem>
                                                        <asp:ListItem>Aruba</asp:ListItem>
                                                        <asp:ListItem>Australia</asp:ListItem>
                                                        <asp:ListItem>Austria</asp:ListItem>
                                                        <asp:ListItem>Azerbaijan</asp:ListItem>
                                                        <asp:ListItem>Bahamas</asp:ListItem>
                                                        <asp:ListItem>Bahrain</asp:ListItem>
                                                        <asp:ListItem>Bangladesh</asp:ListItem>
                                                        <asp:ListItem>Barbados</asp:ListItem>
                                                        <asp:ListItem>Belarus</asp:ListItem>
                                                        <asp:ListItem>Belgium</asp:ListItem>
                                                        <asp:ListItem>Belize</asp:ListItem>
                                                        <asp:ListItem>Benin</asp:ListItem>
                                                        <asp:ListItem>Bermuda</asp:ListItem>
                                                        <asp:ListItem>Bhutan</asp:ListItem>
                                                        <asp:ListItem>Bolivia</asp:ListItem>
                                                        <asp:ListItem>Bosnia-Herzegovina
                                                        </asp:ListItem>
                                                        <asp:ListItem>Botswana</asp:ListItem>
                                                        <asp:ListItem>Bouvet Island</asp:ListItem>
                                                        <asp:ListItem>Brazil</asp:ListItem>
                                                        <asp:ListItem>Brunei</asp:ListItem>
                                                        <asp:ListItem>Bulgaria</asp:ListItem>
                                                        <asp:ListItem>Burkina Faso</asp:ListItem>
                                                        <asp:ListItem>Burundi</asp:ListItem>
                                                        <asp:ListItem>Cambodia</asp:ListItem>
                                                        <asp:ListItem>Cameroon</asp:ListItem>
                                                        <asp:ListItem>Canada</asp:ListItem>
                                                        <asp:ListItem>Cape Verde</asp:ListItem>
                                                        <asp:ListItem>Cayman Islands</asp:ListItem>
                                                        <asp:ListItem>Central African Republic
                                                        </asp:ListItem>
                                                        <asp:ListItem>Chad</asp:ListItem>
                                                        <asp:ListItem>Chile</asp:ListItem>
                                                        <asp:ListItem>China</asp:ListItem>
                                                        <asp:ListItem>Christmas Island
                                                        </asp:ListItem>
                                                        <asp:ListItem>Cocos (Keeling) Islands
                                                        </asp:ListItem>
                                                        <asp:ListItem>Colombia</asp:ListItem>
                                                        <asp:ListItem>Comoros</asp:ListItem>
                                                        <asp:ListItem>Congo, Democratic Republic of
                                                            the (Zaire)</asp:ListItem>
                                                        <asp:ListItem>Congo, Republic of
                                                        </asp:ListItem>
                                                        <asp:ListItem>Cook Islands</asp:ListItem>
                                                        <asp:ListItem>Costa Rica</asp:ListItem>
                                                        <asp:ListItem>Croatia</asp:ListItem>
                                                        <asp:ListItem>Cuba</asp:ListItem>
                                                        <asp:ListItem>Cyprus</asp:ListItem>
                                                        <asp:ListItem>Czech Republic</asp:ListItem>
                                                        <asp:ListItem>Denmark</asp:ListItem>
                                                        <asp:ListItem>Djibouti</asp:ListItem>
                                                        <asp:ListItem>Dominica</asp:ListItem>
                                                        <asp:ListItem>Dominican Republic
                                                        </asp:ListItem>
                                                        <asp:ListItem>Ecuador</asp:ListItem>
                                                        <asp:ListItem>Egypt</asp:ListItem>
                                                        <asp:ListItem>El Salvador</asp:ListItem>
                                                        <asp:ListItem>Equatorial Guinea
                                                        </asp:ListItem>
                                                        <asp:ListItem>Eritrea</asp:ListItem>
                                                        <asp:ListItem>Estonia</asp:ListItem>
                                                        <asp:ListItem>Ethiopia</asp:ListItem>
                                                        <asp:ListItem>Falkland Islands
                                                        </asp:ListItem>
                                                        <asp:ListItem>Faroe Islands</asp:ListItem>
                                                        <asp:ListItem>Fiji</asp:ListItem>
                                                        <asp:ListItem>Finland</asp:ListItem>
                                                        <asp:ListItem>France</asp:ListItem>
                                                        <asp:ListItem>French Guiana</asp:ListItem>
                                                        <asp:ListItem>Gabon</asp:ListItem>
                                                        <asp:ListItem>Gambia</asp:ListItem>
                                                        <asp:ListItem>Georgia</asp:ListItem>
                                                        <asp:ListItem>Germany</asp:ListItem>
                                                        <asp:ListItem>Ghana</asp:ListItem>
                                                        <asp:ListItem>Gibraltar</asp:ListItem>
                                                        <asp:ListItem>Greece</asp:ListItem>
                                                        <asp:ListItem>Greenland</asp:ListItem>
                                                        <asp:ListItem>Grenada</asp:ListItem>
                                                        <asp:ListItem>Guadeloupe (French)
                                                        </asp:ListItem>
                                                        <asp:ListItem>Guam (USA)</asp:ListItem>
                                                        <asp:ListItem>Guatemala</asp:ListItem>
                                                        <asp:ListItem>Guinea</asp:ListItem>
                                                        <asp:ListItem>Guinea Bissau</asp:ListItem>
                                                        <asp:ListItem>Guyana</asp:ListItem>
                                                        <asp:ListItem>Haiti</asp:ListItem>
                                                        <asp:ListItem>Holy See</asp:ListItem>
                                                        <asp:ListItem>Honduras</asp:ListItem>
                                                        <asp:ListItem>Hong Kong</asp:ListItem>
                                                        <asp:ListItem>Hungary</asp:ListItem>
                                                        <asp:ListItem>Iceland</asp:ListItem>
                                                        <asp:ListItem>India</asp:ListItem>
                                                        <asp:ListItem>Indonesia</asp:ListItem>
                                                        <asp:ListItem>Iran</asp:ListItem>
                                                        <asp:ListItem>Iraq</asp:ListItem>
                                                        <asp:ListItem>Ireland</asp:ListItem>
                                                        <asp:ListItem>Israel</asp:ListItem>
                                                        <asp:ListItem>Italy</asp:ListItem>
                                                        <asp:ListItem>Ivory Coast (Cote D`Ivoire)
                                                        </asp:ListItem>
                                                        <asp:ListItem>Jamaica</asp:ListItem>
                                                        <asp:ListItem>Japan</asp:ListItem>
                                                        <asp:ListItem>Jordan</asp:ListItem>
                                                        <asp:ListItem>Kazakhstan</asp:ListItem>
                                                        <asp:ListItem>Kenya</asp:ListItem>
                                                        <asp:ListItem>Kiribati</asp:ListItem>
                                                        <asp:ListItem>Kuwait</asp:ListItem>
                                                        <asp:ListItem>Kyrgyzstan</asp:ListItem>
                                                        <asp:ListItem>Laos</asp:ListItem>
                                                        <asp:ListItem>Latvia</asp:ListItem>
                                                        <asp:ListItem>Lebanon</asp:ListItem>
                                                        <asp:ListItem>Lesotho</asp:ListItem>
                                                        <asp:ListItem>Liberia</asp:ListItem>
                                                        <asp:ListItem>Libya</asp:ListItem>
                                                        <asp:ListItem>Liechtenstein</asp:ListItem>
                                                        <asp:ListItem>Lithuania</asp:ListItem>
                                                        <asp:ListItem>Luxembourg</asp:ListItem>
                                                        <asp:ListItem>Macau</asp:ListItem>
                                                        <asp:ListItem>Macedonia</asp:ListItem>
                                                        <asp:ListItem>Madagascar</asp:ListItem>
                                                        <asp:ListItem>Malawi</asp:ListItem>
                                                        <asp:ListItem>Malaysia</asp:ListItem>
                                                        <asp:ListItem>Maldives</asp:ListItem>
                                                        <asp:ListItem>Mali</asp:ListItem>
                                                        <asp:ListItem>Malta</asp:ListItem>
                                                        <asp:ListItem>Marshall Islands
                                                        </asp:ListItem>
                                                        <asp:ListItem>Martinique (French)
                                                        </asp:ListItem>
                                                        <asp:ListItem>Mauritania</asp:ListItem>
                                                        <asp:ListItem>Mauritius</asp:ListItem>
                                                        <asp:ListItem>Mayotte</asp:ListItem>
                                                        <asp:ListItem>Mexico</asp:ListItem>
                                                        <asp:ListItem>Micronesia</asp:ListItem>
                                                        <asp:ListItem>Moldova</asp:ListItem>
                                                        <asp:ListItem>Monaco</asp:ListItem>
                                                        <asp:ListItem>Mongolia</asp:ListItem>
                                                        <asp:ListItem>Montenegro</asp:ListItem>
                                                        <asp:ListItem>Montserrat</asp:ListItem>
                                                        <asp:ListItem>Morocco</asp:ListItem>
                                                        <asp:ListItem>Mozambique</asp:ListItem>
                                                        <asp:ListItem>Myanmar</asp:ListItem>
                                                        <asp:ListItem>Namibia</asp:ListItem>
                                                        <asp:ListItem>Nauru</asp:ListItem>
                                                        <asp:ListItem>Nepal</asp:ListItem>
                                                        <asp:ListItem>Netherlands</asp:ListItem>
                                                        <asp:ListItem>Netherlands Antilles
                                                        </asp:ListItem>
                                                        <asp:ListItem>New Caledonia (French)
                                                        </asp:ListItem>
                                                        <asp:ListItem>New Zealand</asp:ListItem>
                                                        <asp:ListItem>Nicaragua</asp:ListItem>
                                                        <asp:ListItem>Niger</asp:ListItem>
                                                        <asp:ListItem>Nigeria</asp:ListItem>
                                                        <asp:ListItem>Niue</asp:ListItem>
                                                        <asp:ListItem>Norfolk Island</asp:ListItem>
                                                        <asp:ListItem>North Korea</asp:ListItem>
                                                        <asp:ListItem>Northern Mariana Islands
                                                        </asp:ListItem>
                                                        <asp:ListItem>Norway</asp:ListItem>
                                                        <asp:ListItem>Oman</asp:ListItem>
                                                        <asp:ListItem>Pakistan</asp:ListItem>
                                                        <asp:ListItem>Palau</asp:ListItem>
                                                        <asp:ListItem>Panama</asp:ListItem>
                                                        <asp:ListItem>Papua New Guinea
                                                        </asp:ListItem>
                                                        <asp:ListItem>Paraguay</asp:ListItem>
                                                        <asp:ListItem>Peru</asp:ListItem>
                                                        <asp:ListItem>Philippines</asp:ListItem>
                                                        <asp:ListItem>Pitcairn Island</asp:ListItem>
                                                        <asp:ListItem>Poland</asp:ListItem>
                                                        <asp:ListItem>Polynesia (French)
                                                        </asp:ListItem>
                                                        <asp:ListItem>Portugal</asp:ListItem>
                                                        <asp:ListItem>Puerto Rico</asp:ListItem>
                                                        <asp:ListItem>Qatar</asp:ListItem>
                                                        <asp:ListItem>Reunion</asp:ListItem>
                                                        <asp:ListItem>Romania</asp:ListItem>
                                                        <asp:ListItem>Russia</asp:ListItem>
                                                        <asp:ListItem>Rwanda</asp:ListItem>
                                                        <asp:ListItem>Saint Helena</asp:ListItem>
                                                        <asp:ListItem>Saint Kitts and Nevis
                                                        </asp:ListItem>
                                                        <asp:ListItem>Saint Lucia</asp:ListItem>
                                                        <asp:ListItem>Saint Pierre and Miquelon
                                                        </asp:ListItem>
                                                        <asp:ListItem>Saint Vincent and Grenadines
                                                        </asp:ListItem>
                                                        <asp:ListItem>Samoa</asp:ListItem>
                                                        <asp:ListItem>San Marino</asp:ListItem>
                                                        <asp:ListItem>Sao Tome and Principe
                                                        </asp:ListItem>
                                                        <asp:ListItem>Saudi Arabia</asp:ListItem>
                                                        <asp:ListItem>Senegal</asp:ListItem>
                                                        <asp:ListItem>Serbia</asp:ListItem>
                                                        <asp:ListItem>Seychelles</asp:ListItem>
                                                        <asp:ListItem>Sierra Leone</asp:ListItem>
                                                        <asp:ListItem>Singapore</asp:ListItem>
                                                        <asp:ListItem>Slovakia</asp:ListItem>
                                                        <asp:ListItem>Solomon Islands</asp:ListItem>
                                                        <asp:ListItem>Somalia</asp:ListItem>
                                                        <asp:ListItem>South Africa</asp:ListItem>
                                                        <asp:ListItem>South Georgia and South
                                                            Sandwich Islands</asp:ListItem>
                                                        <asp:ListItem>South Korea</asp:ListItem>
                                                        <asp:ListItem>South Sudan</asp:ListItem>
                                                        <asp:ListItem>Spain</asp:ListItem>
                                                        <asp:ListItem>Sri Lanka</asp:ListItem>
                                                        <asp:ListItem>Sudan</asp:ListItem>
                                                        <asp:ListItem>Suriname</asp:ListItem>
                                                        <asp:ListItem>Svalbard and Jan Mayen Islands
                                                        </asp:ListItem>
                                                        <asp:ListItem>Swaziland</asp:ListItem>
                                                        <asp:ListItem>Sweden</asp:ListItem>
                                                        <asp:ListItem>Switzerland</asp:ListItem>
                                                        <asp:ListItem>Syria</asp:ListItem>
                                                        <asp:ListItem>Taiwan</asp:ListItem>
                                                        <asp:ListItem>Tajikistan</asp:ListItem>
                                                        <asp:ListItem>Tanzania</asp:ListItem>
                                                        <asp:ListItem>Thailand</asp:ListItem>
                                                        <asp:ListItem>Timor-Leste (East Timor)
                                                        </asp:ListItem>
                                                        <asp:ListItem>Togo</asp:ListItem>
                                                        <asp:ListItem>Tokelau</asp:ListItem>
                                                        <asp:ListItem>Tonga</asp:ListItem>
                                                        <asp:ListItem>Trinidad and Tobago
                                                        </asp:ListItem>
                                                        <asp:ListItem>Tunisia</asp:ListItem>
                                                        <asp:ListItem>Turkey</asp:ListItem>
                                                        <asp:ListItem>Turkmenistan</asp:ListItem>
                                                        <asp:ListItem>Turks and Caicos Islands
                                                        </asp:ListItem>
                                                        <asp:ListItem>Tuvalu</asp:ListItem>
                                                        <asp:ListItem>Uganda</asp:ListItem>
                                                        <asp:ListItem>Ukraine</asp:ListItem>
                                                        <asp:ListItem>United Arab Emirates
                                                        </asp:ListItem>
                                                        <asp:ListItem>United Kingdom</asp:ListItem>
                                                        <asp:ListItem>United States</asp:ListItem>
                                                        <asp:ListItem>Uruguay</asp:ListItem>
                                                        <asp:ListItem>Uzbekistan</asp:ListItem>
                                                        <asp:ListItem>Vanuatu</asp:ListItem>
                                                        <asp:ListItem>Venezuela</asp:ListItem>
                                                        <asp:ListItem>Vietnam</asp:ListItem>
                                                        <asp:ListItem>Virgin Islands</asp:ListItem>
                                                        <asp:ListItem>Wallis and Futuna Islands
                                                        </asp:ListItem>
                                                        <asp:ListItem>Yemen</asp:ListItem>
                                                        <asp:ListItem>Zambia</asp:ListItem>
                                                        <asp:ListItem>Zimbabwe</asp:ListItem>
                                                    </asp:DropDownList>

                                                        <div class="errorMessage">
                                                            <asp:RequiredFieldValidator
                                                            ID="RequiredFieldValidator6"
                                                            runat="server"
                                                            ControlToValidate="ddlCountry"
                                                            InitialValue="Select Country"
                                                            ErrorMessage="Please select your country"
                                                            ValidationGroup="UserValidationGroup"
                                                            Display="Dynamic"
                                                            SetFocusOnError="true">
                                                        </asp:RequiredFieldValidator>                                                        </div>
                                                    </div>
                                                    <div class="w50">
                                                        <asp:TextBox ID="txtCity" runat="server"
                                                        placeholder="City" autocomplete="off"
                                                        CssClass="customInput text-capitalize"></asp:TextBox>
                                                        <div class="errorMessage">
                                                            <asp:RequiredFieldValidator
                                                            ID="RequiredFieldValidator7"
                                                            runat="server"
                                                            ControlToValidate="txtCity"
                                                            ErrorMessage="Please enter your city"
                                                            ValidationGroup="UserValidationGroup"
                                                            Display="Dynamic"
                                                            SetFocusOnError="true">
                                                        </asp:RequiredFieldValidator>                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="d-sm-flex pt-4">
                                                    <div class="w50 p-r-10">
                                                        <asp:TextBox ID="txtState" runat="server"
                                                        placeholder="State" autocomplete="off"
                                                        CssClass="customInput text-capitalize"></asp:TextBox>

                                                        <div class="errorMessage">
                                                            <asp:RequiredFieldValidator
                                                            ID="RequiredFieldValidator8"
                                                            runat="server"
                                                            ControlToValidate="txtState"
                                                            ErrorMessage="Please enter your state"
                                                            ValidationGroup="UserValidationGroup"
                                                            Display="Dynamic"
                                                            SetFocusOnError="true">
                                                        </asp:RequiredFieldValidator>
                                                        </div>
                                                    </div>
                                                    <div class="w50">
                                                        <asp:TextBox ID="txtZipcode" runat="server"
                                                        MaxLength="6" autocomplete="off"
                                                        placeholder="Zip Code" 
                                                        CssClass="customInput"></asp:TextBox>
                                                        <div class="errorMessage">
                                                            <asp:RequiredFieldValidator
                                                            ID="RequiredFieldValidator9"
                                                            runat="server"
                                                            ControlToValidate="txtZipcode"
                                                            ErrorMessage="Please enter your zip code"
                                                            ValidationGroup="UserValidationGroup"
                                                            Display="Dynamic"
                                                            SetFocusOnError="true">
                                                        </asp:RequiredFieldValidator>
                                                           <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server"  ControlToValidate="txtZipcode" ValidationGroup="UserValidationGroup" Display="Dynamic" 
                                                   ErrorMessage="Enter valid zip code" ValidationExpression="[0-9]{6}"></asp:RegularExpressionValidator>  

                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="row mx-0 pt-4">
                                            <div class="col-lg-4">

                                            </div>
                                            <div class="col-lg-5 col-lg-8 d-flex justify-content-center">
                                                <div>
                                                    <asp:HiddenField ID="hdncode" runat="server" />
                                                    <strong>
                                                        <asp:Label ID="mainCaptcha" runat="server"
                                                            Font-Size="20px"></asp:Label>
                                                    </strong>
                                                    <button onclick="Captcha();return false;"
                                                        class="capt"><img
                                                            src="images/quiz/refreshicon.png" /></button>
                                                    <%-- <h3 class="paddingTop10" id="mainCaptcha"></h3> --%>
                                                    <div style="padding-left:20px;">
                                                        <div class="marginTop"></div>



                                                    </div>

                                                </div>

                                            </div>
                                        </div>
                                        <div class="row mx-0 pt-4">
                                            <div class="col-lg-4">
                                                <div>
                                                    <div class="f-18 mediumFont">Verification Code<span
                                                            class="starIcon">*</span></div>
                                                </div>
                                            </div>
                                            <div class="col-xl-5 col-lg-8">
                                                <div>
                                                    <asp:TextBox ID="txtVerification" runat="server"
                                                    autocomplete="off" CssClass="customInput">
                                                </asp:TextBox>
                                                </div>
                                                <div class="errorMessage">
                                                    <asp:RequiredFieldValidator
                                                    ID="RequiredFieldValidator10" runat="server"
                                                    ControlToValidate="txtVerification"
                                                    ErrorMessage="Please enter verification code"
                                                    ValidationGroup="UserValidationGroup"
                                                    Display="Dynamic" SetFocusOnError="true">
                                                </asp:RequiredFieldValidator>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row mx-0 pt-4">
                                            <div class="col-lg-12 d-flex" style="justify-content: center;">
                                                <div>
                                                    <asp:Button ID="btnSubmit" runat="server"
                                                    CssClass="submitButton" Text="Submit"
                                                    ValidationGroup="UserValidationGroup"
                                                    OnClick="btnSubmit_Click" OnClientClick=" if (validatepage() ) { this.value='Please wait..';this.style.display='none';getElementById('bWait').style.display = '';}"/>
                    <input type="button" class="btn submit-form" id="bWait" value="Please wait ..." disabled="disabled" style="display:none"/>  

                                                    <!-- <input type="submit" name="btnSubmit" value="Submit" onclick="window.location.href='quiz.html'" id="btnSubmit" class="submitButton" /> -->
                                                    
                                                </div>
                                            </div>
                                        </div>

                                        <div class="popup">
                                            <!-- Button trigger modal -->
                                            <!-- <button type="button" class="btn btn-primary" id="modalButton">
                                                
                                                Launch demo modal
                                            </button> -->

                                            <!-- Modal -->
                                            <div id="exampleModalCenter" class="modal" tabindex="-1"  runat="server"
                                            role="dialog" aria-labelledby="exampleModalCenterTitle" aria-hidden="true">
                                                <div class="modal-dialog modal-dialog-centered"
                                                    role="document">
                                                    <div class="modal-content">
                                                        <div class="modal-header">
                                                            <h5 class="modal-title"
                                                                id="exampleModalLongTitle">Message
                                                            </h5>

                                                        </div>
                                                        <div class="modal-body">
                                                            <asp:Label ID="lblMesg" runat="server">
                                                            </asp:Label>
                                                        </div>
                                                        <div class="modal-footer">
                                                            <button type="button" id="modalcloseButton"
                                                                class="tryAgain">Close</button>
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
            <div class="col-lg-3 col-sm-6 mx-auto rightside-img">
                <div class="stickyMenu">
                    <div>
                        <div class="stepsBox px-3">
                            <div>
                                <div class="d-flex justify-content-center">
                                    <div class="simpleSteps mediumFont">
                                        4 Simple Steps To Quiz
                                    </div>
                                </div>
                                <div class="pt-3">
                                    <ol class="pl-4">
                                        <li class="py-2 registerBorderBottom">
                                            Choose your language preference
                                        </li>
                                        <li class="py-2 registerBorderBottom">
                                            Register with your details                    
                                        </li>
                                        <li class="py-2 registerBorderBottom">
                                            You will receive your Registration Id 
                                        </li>
                                        <!-- <li class="py-2 registerBorderBottom">
                                            Choose your level
                                        </li> -->
                                        <li class="pt-2 pb-3">
                                            Take the quiz ride
                                        </li>
                                    </ol>
                                </div>

                            </div>

                        </div>
                        <div class="py-4">
                            <img src="images/quiz/right-side-img.png">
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
        <!--ToolTip-->
        <script src="js/jquery.slim.min.js"></script>
        <script src="js/bootstrap.bundle.min.js"></script>
        <!--End:ToolTip-->
        <script src="js/aos.js"></script>
     <script src="https://code.jquery.com/jquery-1.12.4.js"></script>

	<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>





        <script>  AOS.init();</script>
       

        <script>
            $(function () {
                $('[data-toggle="tooltip"]').tooltip()
            })


            function Captcha() {
                var alpha = new Array('A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z',
                    'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z',
                    '1', '2', '3', '4', '5', '6', '7', '8', '9');
                var i;
                for (i = 0; i < 6; i++) {
                    var a = alpha[Math.floor(Math.random() * alpha.length)];
                    var b = alpha[Math.floor(Math.random() * alpha.length)];
                    var c = alpha[Math.floor(Math.random() * alpha.length)];
                    var d = alpha[Math.floor(Math.random() * alpha.length)];
                    var e = alpha[Math.floor(Math.random() * alpha.length)];
                    var f = alpha[Math.floor(Math.random() * alpha.length)];
                    var g = alpha[Math.floor(Math.random() * alpha.length)];
                }
                var code = a + ' ' + b + ' ' + ' ' + c + ' ' + d + ' ' + e + ' ' + f + ' ' + g;
                document.getElementById("mainCaptcha").innerHTML = code
                document.getElementById("mainCaptcha").value = code
                $("#hdncode").val(code);


            }

            function validateNumber(event) {

                var key = window.event ? event.keyCode : event.which;

                if (event.keyCode == 8 || event.keyCode == 46
                    || event.keyCode == 37 || event.keyCode == 39) {
                    return true;
                }
                else if (key < 48 || key > 57) {
                    return false;
                }
                else return true;
            };
            function validateName(e) {
             var keyCode = e.keyCode || e.which;
            var emailReg = /^[a-zA-Z\s.]+$/;
            var isValid = emailReg.test(String.fromCharCode(keyCode));
            return isValid;
            }
            $(function () {
                Captcha();
                $('[id^=txtMobileNo]').keypress(validateNumber);
                $('[id^=txtZipcode]').keypress(validateNumber);
                $('[id^=txtFirstName]').keypress(validateName);
                 $('[id^=txtLastName]').keypress(validateName);
                
                $("#txtDOB").datepicker({
                    changeMonth: true,
                    changeYear: true,
                    yearRange: '1960:2020',
                    dateFormat: 'dd/mm/yy',
                });
            });

    function validatepage() {
        var flag = window.Page_ClientValidate('UserValidationGroup');
        return flag;
    } 


        </script>

<script>
    $("#modalButton").click(function () {
        $(".modal").css("display", "block");
        $(".modal").css("background-color", "rgba(0, 0, 0, 0.62)");
    });
    $("#modalcloseButton").click(function () {
        $(".modal").css("display", "none");
    });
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