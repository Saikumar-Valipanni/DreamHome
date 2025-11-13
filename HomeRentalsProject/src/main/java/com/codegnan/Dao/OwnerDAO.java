package com.codegnan.Dao;

import com.codegnan.model.Owner;
import java.sql.*;

public class OwnerDAO {

    public boolean registerOwner(Owner owner) {
        boolean inserted = false;

        String sql = "INSERT INTO owners(name,email,phone,city,password) VALUES(?,?,?,?,?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, owner.getName());
            ps.setString(2, owner.getEmail());
            ps.setString(3, owner.getPhone());
            ps.setString(4, owner.getCity());
            ps.setString(5, owner.getPassword());

            inserted = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return inserted;
    }

    public Owner loginOwner(String email, String password) {
        Owner owner = null;
        String sql = "SELECT * FROM owners WHERE email=? AND password=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                owner = new Owner();
                owner.setId(rs.getInt("id"));
                owner.setName(rs.getString("name"));
                owner.setEmail(rs.getString("email"));
                owner.setPhone(rs.getString("phone"));
                owner.setCity(rs.getString("city"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return owner;
    }
    public Owner getOwnerById(int id) {
        Owner o = null;
        String sql = "SELECT * FROM owners WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                o = new Owner();
                o.setId(rs.getInt("id"));
                o.setName(rs.getString("name"));
                o.setPhone(rs.getString("phone"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return o;
    }

}
