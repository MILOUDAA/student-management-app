<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.student.model.Student" %>

<%
Student student =
(Student) request.getAttribute("student");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Modifier Étudiant</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

body{
    background: linear-gradient(135deg,#4f46e5,#7c3aed);
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.card{
    width:500px;
    border:none;
    border-radius:20px;
    box-shadow:0 10px 30px rgba(0,0,0,.2);
}

.card-header{
    background:#2563eb;
    color:white;
    text-align:center;
    font-size:24px;
    font-weight:bold;
    border-radius:20px 20px 0 0 !important;
}

.btn-update{
    background:#198754;
    color:white;
}

.btn-update:hover{
    background:#157347;
    color:white;
}

.btn-back{
    background:#6c757d;
    color:white;
}

</style>

</head>

<body>

<div class="card">

    <div class="card-header">

        <i class="fas fa-user-edit"></i>
        Modifier Étudiant

    </div>

    <div class="card-body p-4">

        <form action="students" method="post">

            <input type="hidden"
                   name="id"
                   value="<%= student.getId() %>">

            <input type="hidden"
                   name="action"
                   value="update">

            <div class="mb-3">

                <label class="form-label">
                    Nom
                </label>

                <input type="text"
                       name="name"
                       class="form-control"
                       value="<%= student.getName() %>"
                       required>

            </div>

            <div class="mb-3">

                <label class="form-label">
                    Email
                </label>

                <input type="email"
                       name="email"
                       class="form-control"
                       value="<%= student.getEmail() %>"
                       required>

            </div>

            <div class="mb-3">

                <label class="form-label">
                    Age
                </label>

                <input type="number"
                       name="age"
                       class="form-control"
                       value="<%= student.getAge() %>"
                       required>

            </div>

            <div class="d-flex justify-content-between">

                <a href="students"
                   class="btn btn-back">

                    <i class="fas fa-arrow-left"></i>
                    Retour

                </a>

                <button type="submit"
                        class="btn btn-update">

                    <i class="fas fa-save"></i>
                    Enregistrer

                </button>

            </div>

        </form>

    </div>

</div>

</body>
</html>