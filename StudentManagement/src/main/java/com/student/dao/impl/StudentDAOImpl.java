package com.student.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.student.dao.StudentDAO;
import com.student.model.Student;
import com.student.util.DBConnection;

public class StudentDAOImpl implements StudentDAO {

    private Connection con;

    public StudentDAOImpl() {
        con = DBConnection.getConnection();
    }

    @Override
    public void addStudent(Student student) {

        try {

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO students(name,email,age) VALUES(?,?,?)");

            ps.setString(1, student.getName());
            ps.setString(2, student.getEmail());
            ps.setInt(3, student.getAge());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Student> getAllStudents() {

        List<Student> list = new ArrayList<>();

        try {

            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery(
                    "SELECT * FROM students");

            while (rs.next()) {

                Student s = new Student();

                s.setId(rs.getInt("id"));
                s.setName(rs.getString("name"));
                s.setEmail(rs.getString("email"));
                s.setAge(rs.getInt("age"));

                list.add(s);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

   @Override
public Student getStudentById(int id) {

    Student student = null;

    try {

        PreparedStatement ps =
                con.prepareStatement(
                        "SELECT * FROM students WHERE id=?");

        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            student = new Student();

            student.setId(rs.getInt("id"));
            student.setName(rs.getString("name"));
            student.setEmail(rs.getString("email"));
            student.setAge(rs.getInt("age"));
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return student;
}

    @Override
public void updateStudent(Student student) {

    try {

        PreparedStatement ps =
                con.prepareStatement(
                        "UPDATE students SET name=?, email=?, age=? WHERE id=?");

        ps.setString(1, student.getName());
        ps.setString(2, student.getEmail());
        ps.setInt(3, student.getAge());
        ps.setInt(4, student.getId());

        ps.executeUpdate();

    } catch (Exception e) {
        e.printStackTrace();
    }
}

   @Override
public void deleteStudent(int id) {

    try {

        PreparedStatement ps =
                con.prepareStatement(
                        "DELETE FROM students WHERE id=?");

        ps.setInt(1, id);

        ps.executeUpdate();

    } catch (Exception e) {
        e.printStackTrace();
    }
}
}