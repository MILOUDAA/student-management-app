<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Management App</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#4f46e5,#7c3aed);
}

.container{
    background:white;
    padding:50px;
    border-radius:20px;
    text-align:center;
    width:600px;
    box-shadow:0 15px 35px rgba(0,0,0,0.2);
}

h1{
    color:#333;
    margin-bottom:15px;
}

p{
    color:#666;
    margin-bottom:30px;
}

.btn{
    display:inline-block;
    text-decoration:none;
    padding:15px 30px;
    margin:10px;
    border-radius:10px;
    font-size:18px;
    transition:.3s;
}

.btn-view{
    background:#2563eb;
    color:white;
}

.btn-add{
    background:#10b981;
    color:white;
}

.btn:hover{
    transform:translateY(-3px);
}

</style>

</head>
<body>

<div class="container">

    <h1>🎓 Student Management System</h1>

    <p>Application JEE - Servlet + JSP + JDBC + MySQL</p>

    

    <a href="students" class="btn btn-add">
        Ajouter un étudiant
    </a>

</div>

</body>
</html>