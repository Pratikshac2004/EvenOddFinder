<html>
	<head>
		<title>Even Odd Finder</title>
		<style>
			*{font-size:40px;text-align:center;}
			body{background-color:azure;}
			h1{background-color:#4B9DA9;color:white;}
			.btn{background-color:#91C6BC; border-radius:5px;}
		</style>
		<script>
			
			
			function check()
			{
				let num = document.getElementById("id_num");
				let msg = document.getElementById("id_msg");
				if(num.value === ""){
					alert("please enter integer");
					msg.innerHTML="";
					num.focus();
					return false;
	
				}
				else
				{
					return true;
				}




			}
		</script>
		
	</head>
	<body>
		<h1>Even Odd Finder</h1>
		
		<form onsubmit="return check()">
			<input type="number" name="num" placeholder="Enter Integer" id="id_num">
			</br></br>
			<input type="submit" name="btn" value="Check even/odd" class="btn">
		</form>
		
		<%
			
			if(request.getParameter("btn")!= null)
			{
				try{
					int n = Integer.parseInt(request.getParameter("num"));
					String msg = n%2==0?"even":"odd";
		%>
			<h2 id = "id_msg"><%= msg %></h2>
		<%
				}
				catch(NumberFormatException e)
				{
					out.println("please enter integers only");

				}
				
			}
			

		%>
		
			
	</body>
</html>