let menuList = document.getElementById("menuList");

if(menuList) {
	menuList.style.maxHeight = ("0px");
}

function toggleMenu() {
	if(!menuList) return;
	
    if(menuList.style.maxHeight == ("0px")) {
        menuList.style.maxHeight = ("300px");
    }
    else{
        menuList.style.maxHeight = ("0px");
    }
}


function home(){
    document.getElementById("homes").style.color="rgb(143, 158, 30)";
    document.getElementById("plans").style.color="white";
    document.getElementById("contacts").style.color="white";
    document.getElementById("blogs").style.color="white";
    document.getElementById("pro").style.color="white";

}

function program(){
    document.getElementById("homes").style.color="white";
    document.getElementById("plans").style.color="white";
    document.getElementById("contacts").style.color="white";
    document.getElementById("blogs").style.color="white";
    document.getElementById("pro").style.color="rgb(143, 158, 30)";

}
function plan(){
    document.getElementById("homes").style.color="white";
    document.getElementById("plans").style.color="rgb(143, 158, 30)";
    document.getElementById("contacts").style.color="white";
    document.getElementById("blogs").style.color="white";
    document.getElementById("pro").style.color="white";

}
function blog(){
    document.getElementById("homes").style.color="white";
    document.getElementById("plans").style.color="white";
    document.getElementById("contacts").style.color="white";
    document.getElementById("blogs").style.color="rgb(143, 158, 30)";
    document.getElementById("pro").style.color="white";

}
function contact(){
    document.getElementById("homes").style.color="white";
    document.getElementById("plans").style.color="white";
    document.getElementById("contacts").style.color="rgb(143, 158, 30)";
    document.getElementById("blogs").style.color="white";
    document.getElementById("pro").style.color="white";

}



//SIGN UP PROCESS

const signUpForm = document.querySelector("form");

if(signUpForm) {
	signUpForm.addEventListener('submit',async function(e) {
		e.preventDefault();
		
		const formData = new FormData(signUpForm);
		const params = new URLSearchParams(formData);
		
		try {
			const response = await fetch('/MineProject/signUpForm',{
				method:'POST',
				body:params
			});
			
			if(!response.ok) {
				throw new Error("Server Error");
			}
			
			const result = await response.text();
				
				if(result.includes("success")) {
					
					alert("Signup Successful!");
					window.location.href = "/MineProject/index.jsp";
				}
				else {
					alert(result);
				   // window.location.href = "/MineProject/index.jsp";
				}
		}
		catch(error) {
			console.error("Error:",error);
		}
	});
}

// VALIDATION ACCESS

function validateAccess(event, url) {
	event.preventDefault();
	
	fetch("checkSession")
	.then(response => response.json())
	.then(data => {
		
		if(data.loggedIn) {
			
			window.location.href = url;
		}
		else {
			alert("Please Login / Signup first!");
		}
	})
	.catch(error => {
		console.error("Error: ", error);
	});
}

//submit

function submit(){
    let name = document.getElementById("name");
    let number = document.getElementById("number");

    if(name.value == ""){
        alert("Please Enter Name")
    }else if(number.value == ""){
        alert("Please Enter Number")
    }else{
        alert("Thanks For Join : " + name.value)
    }
}


