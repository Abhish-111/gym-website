<%
	com.entities.User user = (com.entities.User) session.getAttribute("currentUser");
	if(user == null) {
		response.sendRedirect(request.getContextPath() + "/login.html?msg=loginRequired");
		return;
	}
%>