package com.student.util;

import com.student.dao.impl.StudentDAOImpl;
import com.student.model.Student;

public class TestInsert {

    public static void main(String[] args) {

        Student student =
                new Student("Myada",
                            "myada@test.com",
                            21);

        StudentDAOImpl dao =
                new StudentDAOImpl();

        dao.addStudent(student);

        System.out.println("Student Added Successfully!");
    }
}