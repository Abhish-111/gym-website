<jsp:include page = "check.jsp"/>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="CSS/style.css">

   <link
    rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Abril+Fatface&family=Catamaran:wght@200&family=Courgette&family=Edu+TAS+Beginner:wght@700&family=Lato:wght@300;900&family=Mukta:wght@700&family=Mulish:wght@300&family=Open+Sans&family=PT+Sans:ital,wght@1,700&family=Poppins:wght@300&family=Raleway:wght@100&family=Roboto&family=Roboto+Condensed:wght@700&family=Roboto+Slab&display=swap"
    >
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />

</head>


<body>
    <div class="container">

        <nav>
            <div class="logo">
                <h1>FitLife</h1>
            </div>
			
			<% 
                Object user = session.getAttribute("currentUser");
            %>
			
            <ul id="menuList">
                <li><a href="#main"  id="homes" onclick="home()" class="nav-link">HOME</a></li>
                <li><a href="#program" id="pro" onclick="program()" class="nav-link">PROGRAM</a></li>
                <li><a href="#plan"  id="plans"  onclick="plan()" class="nav-link">PLAN</a></li>
                <li><a href="#blog" id="blogs" onclick="blog()" class="nav-link">BLOG</a></li>
                <li><a href="#contact" id="contacts" onclick="contact()" class="nav-link">CONTACT US</a></li>
                
               <li id="log">
               		<% if(user == null) { %>
              		 	<a href="login.html" id="logInBtn">Log In</a>
               		<% } else { %>
               			<button id="logOutBtn" onclick="logOut()">Log Out</button>
              		<% } %>
               </li>
            </ul>
            <div class="icon">
                    <i class="fa-solid fa-bars-staggered" onclick="toggleMenu()"></i>
                </div>
        </nav>


        <div class="main" id="main">
            <div class="mainText">
                <h1 >Your Fitness Journey Start Here</h1>
                <h3>Train Hard,Stay Fit,live Better</h3>
                <p>Strong isn’t about lifting heavy weights; it’s about lifting yourself every day, especially when quitting seems easier than trying.</p>
                <a href="signup.html" class="join-btn">Join Now</a>
            </div>

            <img class="men" src="photo/men (1).png" alt="Photo">

        </div>
        <!-- chat icon -->
        <div id="chat">
            <a href="chatbot.html" onclick="return validateAccess(event, this.href)"><i class="fa-solid fa-message fa-bounce" style="color: #daae10;"></i>
       <!--<p id="me">Chatme</p> -->
		    </a>
        </div>

        <!-- program-->

         <div class="program" id="program">
            <div class="head">
                <h1>Our <span>Program's</span></h1>
            </div>
            <div class="ourProgram">
                 
                    <div class="crd">
                        <img src="photo/dance (2).webp" alt="photo">
                        <a href="/MineProject/zumba.html" onclick="return validateAccess(event, this.href)"><h2>Dance</h2></a>
                    </div>
                    <div class="crd">
                        <img src="photo/cardio (2).webp" alt="photo">
                        <a href="/MineProject/cardio.html" onclick="return validateAccess(event, this.href)"><h2>Cardio</h2></a>
                    </div>
                    <div class="crd">
                        <img src="photo/heavy (1).webp" alt="photo">
                        <a href="/MineProject/heavy.html" onclick="return validateAccess(event, this.href)"><h2>Heavy Workout</h2></a>
                    </div>
 
            </div>
        </div> 

        <!-- plans -->

        <div class="plans" id="plan">
            <div class="head">
                <h1>Our <span> Plan's</span></h1>
            </div>
            <div class="ourPlans">
                <div class="card">
                    <i class="fa-brands fa-simplybuilt"></i>
                    <h3>Baic Package</h3>
                    <h1>30 Day in $10</h1>
                    <p>No Personal Trainer</p>
                    <p>Valid for 30 Days</p>
                    <p>Full Day valid</p>
                    <p>Lorem, ipsumipsum.</p>
                    <p>Lorem, ipsumipsum.</p>
                    <a href="/MineProject/https://rzp.io/rzp/EW8NX5d" onclick="return validateAccess(event, this.href)">Buy Plan</a>

                </div>
                <div class="card">
                    <i class="fa-solid fa-right-to-bracket"></i>
                    <h3>Premium Package</h3>
                    <h1>30 Day in $30</h1>
                    <p>Personal Trainer</p>
                    <p>Valid for 30 Days</p>
                    <p>Full Day valid</p>
                    <p>Lorem, ipsumipsum.</p>
                    <p>Lorem, ipsumipsum.</p>
                    <a href="/MineProject/https://rzp.io/rzp/EW8NX5d" onclick="return validateAccess(event, this.href)">Buy Plan</a>

                </div>
                <div class="card">
                    <i class="fa-solid fa-diamond"></i>
                    <h3>Diamond Package</h3>
                    <h1>30 Day in $20</h1>
                    <p>1 Week Personal Trainer</p>
                    <p>Valid for 30 Days</p>
                    <p>Full Day valid</p>
                    <p>Lorem, ipsumipsum.</p>
                    <p>Lorem, ipsumipsum.</p>
                    <a href="/MineProject/https://rzp.io/rzp/EW8NX5d" onclick="return validateAccess(event, this.href)">Buy Plan</a>

                </div>
            </div>
        </div>

        <!-- Blogs -->
        <div class="blog" id="blog">
            <div class="head">
                <h1>Read <span>Blogs</span></h1>
            </div>
            <div class="ourBlog">
                <div class="blogCard">
                    <img src="photo/blog4 (1).jpg" alt="photo">
                    <div class="blogText">
                        <h2>How To Make Abs ?</h2>
                    <p>Abs need clean diet, calorie control, intense core training, and consistent workouts every single day.</p>
                    </div>
                     <a href="/MineProject/abs.html" onclick="return validateAccess(event, this.href)">Read More</a>
                </div>

                <div class="blogCard">
                    <img src="photo/upperBody.jpg" alt="photo">
                    <div class="blogText">
                        <h2>How To Make Upper Body ?</h2>
                    <p>To build your upper body, do push-ups, pull-ups, rows, presses, and dips. Train 2–3 times a week, keep good form, and increase reps or weight over time.</p>
                    </div>
                    <a href="/MineProject/upper.html" onclick="return validateAccess(event, this.href)">Read More</a>
                </div>
                <div class="blogCard">
                    <img src="photo/legs0.jpg" alt="photo">
                    <div class="blogText">
                        <h2>How To Make Legs ?</h2>
                    <p>To build your legs, do exercises like squats, lunges, leg presses, and deadlifts. Train 2–3 times a week, focus on good form, and slowly increase weight or reps.</p>
                     
                    </div>
                    <a href="/MineProject/legs.html" onclick="return validateAccess(event, this.href)">Read More</a>
                </div>
                
            </div>
        </div>
        <!-- galeery section -->
         <h1 id="g">GALLERY SECTION</h1>
         <div id ="gallery">
            <div id="div1" ></div>
             <div id="div2"></div>
              <div id="div3"></div>
              <div id="div4"></div>
              
         </div>
        <div id="gallery2">
             <div id="box1" ></div>
             <div id="box2"></div>
              <div id="box3"></div>
              <div id="box4"></div>
        </div>

   <!-- coach section -->
    


        <!-- conatct -->

        <div class="contact" id="contact">
            <div class="head">
                <h1>Let's <span> Begin ...</span></h1>
                <h2>Contact <span>US</span></h2>
            </div>
            <div class="start">
                <div class="startText">
                    <h1>Let's Go...</h1>
                    <h2>Start Your Journey Now!</h2>
                </div>
                <img src="photo/girl (1).png" alt="">
            </div>

            <div class="connect">
                <h3>Connect US</h3>
                <div class="data">
                    <input type="text"  placeholder="Enter Name" id="name" value=""> <br>
                    <input type="text" placeholder="Enter Mobile Number" id="number" value=""> <br>
                    <button onclick="submit()">Submit</button>
                </div>
            </div>
        </div>

        <!-- Footer -->

        <div class="footer">
            <div class="footerText">
                    <h2>About us</h2><br>
                    <p>Lorem ipsum dolor sit amet consectetur <br> adipisicing elit. Cupiditate voluptatem <br> necessitatibus atque sapiente quia asper? <br> Beatae voluptates dicta fuga dolorum <br>nihil fugit.</p>

            </div>
            <div class="footerText">
                    <h2>Plans</h2> <br>
                    <p>Transaarent</p>  <br>
                    <p>Account</p> <br>
                    <p>Valid</p> <br>
                    <p>Ends</p> <br>

            </div>
            <div class="footerText">
                    <h2>Program</h2><br>
                    <p>Dance</p> <br>
                    <p>Cardio </p> <br>
                    <p>Heavy Weight</p> <br>
                    <p>Fun more</p> <br>

            </div>
            <div class="footerText">
                    <h2>Contact US</h2><br>
                    <p>Membership</p> <br>
                    <p>Plas</p> <br>
                    <p>Diamond Plan</p> <br>
                    <p>Join Now</p> <br>

            </div>
        </div>
    </div>

     
  
</body>
	
	<script src="javaScript/jss.js"></script>
  <script src="javaScript/logInOut.js"></script> 
    
</html>

<!-- me mere project ke andar pehle user sign in kare dusre feature ko dekhne se pehle mtlb jiase hi user kissi bhi button ya kissi bhi dusre feature pr click kre to ek messege pop up hona chahiye ki first you will sign in the page kre asia kuch accha sa message . Aur phir jaise hi vo sign in krle waise hi sign out ka button show ho jaye aur phir agr jiase koi bhi user sign out ke button ko click krta h vaise hi user sign out ho jaye frontend se bhi aur backend se bhi. Aur me html, css, javascript, servlet, hibernate ye programming language use kr rha hu. -->