package com.codegnan.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.codegnan.model.Tenant;

public class TenantDAO {

	public boolean registerTenant(Tenant tenant) {
		boolean inserted = false;

		String sql = "INSERT INTO tenants(name,email,phone,city,password) VALUES(?,?,?,?,?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, tenant.getName());
			ps.setString(2, tenant.getEmail());
			ps.setString(3, tenant.getPhone());
			ps.setString(4, tenant.getCity());
			ps.setString(5, tenant.getPassword());

			inserted = ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}
		return inserted;
	}

	public Tenant loginTenant(String email, String password) {
		Tenant tenant = null;

		String sql = "SELECT * FROM tenants WHERE email=? AND password=?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, email);
			ps.setString(2, password);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				tenant = new Tenant();
				tenant.setId(rs.getInt("id"));
				tenant.setName(rs.getString("name"));
				tenant.setEmail(rs.getString("email"));
				tenant.setPhone(rs.getString("phone"));
				tenant.setCity(rs.getString("city"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return tenant;
	}

}
