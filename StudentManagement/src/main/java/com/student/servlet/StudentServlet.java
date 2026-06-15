package com.student.servlet;

import java.io.IOException;
import java.util.List;

import com.student.dao.impl.StudentDAOImpl;
import com.student.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {

    @Override
protected void doGet(HttpServletRequest request,
                     HttpServletResponse response)
        throws ServletException, IOException {
String action = request.getParameter("action");
if ("edit".equals(action)) {

    int id = Integer.parseInt(
            request.getParameter("id"));

    StudentDAOImpl dao =
            new StudentDAOImpl();

    Student student =
            dao.getStudentById(id);

    request.setAttribute(
            "student",
            student);

    request.getRequestDispatcher(
            "editStudent.jsp")
            .forward(request, response);

    return;
}
if ("delete".equals(action)) {

    int id = Integer.parseInt(
            request.getParameter("id"));

    StudentDAOImpl dao =
            new StudentDAOImpl();

    dao.deleteStudent(id);

    response.sendRedirect("students");
    return;
}
    StudentDAOImpl dao = new StudentDAOImpl();

    List<Student> students = dao.getAllStudents();

    request.setAttribute("students", students);

    request.getRequestDispatcher("students.jsp")
           .forward(request, response);
}
@Override
protected void doPost(HttpServletRequest request,
                      HttpServletResponse response)
        throws ServletException, IOException {

    String action = request.getParameter("action");

    String name = request.getParameter("name");
    String email = request.getParameter("email");
    int age = Integer.parseInt(request.getParameter("age"));

    StudentDAOImpl dao = new StudentDAOImpl();

    if ("update".equals(action)) {

        int id = Integer.parseInt(
                request.getParameter("id"));

        Student student =
                new Student(id, name, email, age);

        dao.updateStudent(student);

    } else {

        Student student =
                new Student(name, email, age);

        dao.addStudent(student);
    }

    response.sendRedirect("students");
}

}