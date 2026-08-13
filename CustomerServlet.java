package com.rental;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/CustomerServlet")
public class CustomerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
                           throws ServletException, IOException {

        String name = request.getParameter("customer_name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String address = request.getParameter("address");

        String sql = "INSERT INTO customers "
                   + "(customer_name, phone, email, address) "
                   + "VALUES (?, ?, ?, ?)";

        response.setContentType("text/html;charset=UTF-8");

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                response.getWriter().println(
                    "<h2>Database Connection Failed!</h2>"
                );
                return;
            }

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, phone);
            ps.setString(3, email);
            ps.setString(4, address);

            int rows = ps.executeUpdate();

            ps.close();
            con.close();

            if (rows > 0) {

                response.getWriter().println(
                    "<h2>Customer Registered Successfully!</h2>"
                );

                response.getWriter().println(
                    "<p>Name: " + name + "</p>"
                );

                response.getWriter().println(
                    "<p>Phone: " + phone + "</p>"
                );

                response.getWriter().println(
                    "<p>Email: " + email + "</p>"
                );

                response.getWriter().println(
                    "<p>Address: " + address + "</p>"
                );

            } else {

                response.getWriter().println(
                    "<h2>Customer Registration Failed!</h2>"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                "<h2>Customer Registration Failed!</h2>"
            );

            response.getWriter().println(
                "<p>Error: " + e.getMessage() + "</p>"
            );
        }
    }
}