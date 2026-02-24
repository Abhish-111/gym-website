
// Login page pe bhejne ke liye

function goToLogin() {
	window.location.href = "login.html";
}

// LOG OUT FUNCTION

function logOut() {
	let confirmLogout = confirm("Are you sure you want to logout?");
	
	if(confirmLogout) {
		fetch("logout", {
			method: "POST"
		})
		.then(response => response.json())
		.then(data => {
			if(data.success){
				window.location.href = "index.jsp";
			}
		})
		.catch(error => {
			console.error("Logout error:", error);
		})
	}
}

