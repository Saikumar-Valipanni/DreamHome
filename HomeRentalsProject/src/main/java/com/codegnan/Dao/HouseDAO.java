package com.codegnan.Dao;

import com.codegnan.model.House;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HouseDAO {

	// Add house
	public boolean addHouse(House house) {
		boolean inserted = false;

		String sql = "INSERT INTO houses(owner_id,city,location,rent,image_url) VALUES(?,?,?,?,?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, house.getOwnerId());
			ps.setString(2, house.getCity());
			ps.setString(3, house.getLocation());
			ps.setDouble(4, house.getRent());
			ps.setString(5, house.getImageUrl());
			inserted = ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}
		return inserted;
	}

	// Fetch houses by city
	public List<House> getHousesByCity(String city) {
		List<House> list = new ArrayList<>();

		String sql = "SELECT * FROM houses WHERE city=?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, city);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				House h = new House();
				h.setId(rs.getInt("id"));
				h.setOwnerId(rs.getInt("owner_id"));
				h.setCity(rs.getString("city"));
				h.setLocation(rs.getString("location"));
				h.setRent(rs.getDouble("rent"));
				h.setImageUrl(rs.getString("image_url"));
				list.add(h);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	// Fetch all houses
	public List<House> getAllHouses() {
		List<House> list = new ArrayList<>();
		String sql = "SELECT * FROM houses";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {
				House h = new House();
				h.setId(rs.getInt("id"));
				h.setOwnerId(rs.getInt("owner_id"));
				h.setCity(rs.getString("city"));
				h.setLocation(rs.getString("location"));
				h.setRent(rs.getDouble("rent"));
				h.setImageUrl(rs.getString("image_url"));
				list.add(h);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	// Fetch a single house by ID
	public House getHouseById(int id) {
		House h = null;
		String sql = "SELECT * FROM houses WHERE id=?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, id);

			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				h = new House();
				h.setId(rs.getInt("id"));
				h.setOwnerId(rs.getInt("owner_id"));
				h.setCity(rs.getString("city"));
				h.setLocation(rs.getString("location"));
				h.setRent(rs.getDouble("rent"));
				h.setImageUrl(rs.getString("image_url"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return h;
	}

	// Update house details
	public boolean updateHouse(House house) {
		boolean updated = false;

		String sql = "UPDATE houses SET city=?, location=?, rent=? WHERE id=? image_url=?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, house.getCity());
			ps.setString(2, house.getLocation());
			ps.setDouble(3, house.getRent());
			ps.setInt(4, house.getId());
			ps.setString(5, house.getImageUrl());
			 ps.setString(5, house.getStatus());
			updated = ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return updated;
	}

	// Delete a house
	public boolean deleteHouse(int houseId) {
		boolean result = false;
		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement("DELETE FROM houses WHERE id = ?")) {
			ps.setInt(1, houseId);
			int rows = ps.executeUpdate();
			result = (rows > 0);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return result;
	}

	public List<House> getHousesByOwner(int ownerId) {
		List<House> list = new ArrayList<>();
		String sql = "SELECT * FROM houses WHERE owner_id=?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, ownerId);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				House h = new House();
				h.setId(rs.getInt("id"));
				h.setOwnerId(rs.getInt("owner_id"));
				h.setCity(rs.getString("city"));
				h.setLocation(rs.getString("location"));
				h.setRent(rs.getDouble("rent"));
				h.setImageUrl(rs.getString("image_url"));
				list.add(h);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	

}
