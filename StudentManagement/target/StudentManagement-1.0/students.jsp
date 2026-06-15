<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.student.model.Student" %>

<%
List<Student> students =
(List<Student>) request.getAttribute("students");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Liste des Étudiants</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

body{
    background:#f4f6f9;
}

.title{
    font-weight:bold;
    margin-top:30px;
    margin-bottom:20px;
}

.table thead{
    background:#198754;
    color:white;
}

.btn-action{
    margin-right:5px;
}

</style>

</head>

<body>

<div class="container mt-5">

    <h1 class="title">
        <i class="fas fa-clipboard-list"></i>
        Liste des Étudiants
    </h1>

    <!-- Formulaire Ajout -->

    <div class="card mb-4">

        <div class="card-header bg-success text-white">

            <i class="fas fa-user-plus"></i>
            Ajouter un étudiant

        </div>

        <div class="card-body">

            <form action="students" method="post">

                <div class="row">

                    <div class="col-md-4">

                        <input type="text"
                               name="name"
                               class="form-control"
                               placeholder="Nom"
                               required>

                    </div>

                    <div class="col-md-4">

                        <input type="email"
                               name="email"
                               class="form-control"
                               placeholder="Email"
                               required>

                    </div>

                    <div class="col-md-2">

                        <input type="number"
                               name="age"
                               class="form-control"
                               placeholder="Age"
                               required>

                    </div>

                    <div class="col-md-2">

                        <button type="submit"
                                class="btn btn-success w-100">

                            <i class="fas fa-plus"></i>
                            Ajouter

                        </button>

                    </div>

                </div>

            </form>

        </div>

    </div>

    <!-- Tableau -->

    <table class="table table-bordered table-hover bg-white">

        <thead>

        <tr>

            <th>ID</th>
            <th>Nom</th>
            <th>Email</th>
            <th>Age</th>
            <th>Actions</th>

        </tr>

        </thead>

        <tbody>

        <%
        if(students != null){

            for(Student s : students){
        %>

        <tr>

            <td><%= s.getId() %></td>

            <td><%= s.getName() %></td>

            <td><%= s.getEmail() %></td>

            <td><%= s.getAge() %></td>

            <td>

                <a href="students?action=edit&id=<%= s.getId() %>"
                   class="btn btn-primary btn-sm btn-action">

                    <i class="fas fa-pen"></i>
                    Modifier

                </a>

                <a href="students?action=delete&id=<%= s.getId() %>"
                   class="btn btn-danger btn-sm"
                   onclick="return confirm('Supprimer cet étudiant ?')">

                    <i class="fas fa-trash"></i>
                    Supprimer

                </a>

            </td>

        </tr>

        <%
            }
        }
        %>

        </tbody>

    </table>

</div>

</body>
</html>
