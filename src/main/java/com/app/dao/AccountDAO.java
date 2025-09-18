package com.app.dao;

import com.app.config.DBUtil;
import com.app.model.Account;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class AccountDAO {

    public List<Account> findByUser(int userId) throws SQLException {
        String sql = "SELECT id, usuario_id, nombre, tipo, saldo FROM cuentas WHERE usuario_id = ? ORDER BY nombre";
        List<Account> accounts = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    accounts.add(mapRow(rs));
                }
            }
        }
        return accounts;
    }

    public Optional<Account> findById(int accountId, int userId) throws SQLException {
        String sql = "SELECT id, usuario_id, nombre, tipo, saldo FROM cuentas WHERE id = ? AND usuario_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, accountId);
            ps.setInt(2, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return Optional.of(mapRow(rs));
                }
            }
        }
        return Optional.empty();
    }

    public Account save(Account account) throws SQLException {
        String sql = "INSERT INTO cuentas (usuario_id, nombre, tipo, saldo) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, account.getUsuarioId());
            ps.setString(2, account.getNombre());
            ps.setString(3, account.getTipo());
            ps.setDouble(4, account.getSaldo());
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    account.setId(rs.getInt(1));
                }
            }
            return account;
        }
    }

    public boolean update(Account account) throws SQLException {
        String sql = "UPDATE cuentas SET nombre = ?, tipo = ?, saldo = ? WHERE id = ? AND usuario_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, account.getNombre());
            ps.setString(2, account.getTipo());
            ps.setDouble(3, account.getSaldo());
            ps.setInt(4, account.getId());
            ps.setInt(5, account.getUsuarioId());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean delete(int accountId, int userId) throws SQLException {
        String sql = "DELETE FROM cuentas WHERE id = ? AND usuario_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, accountId);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        }
    }

    private Account mapRow(ResultSet rs) throws SQLException {
        Account account = new Account();
        account.setId(rs.getInt("id"));
        account.setUsuarioId(rs.getInt("usuario_id"));
        account.setNombre(rs.getString("nombre"));
        account.setTipo(rs.getString("tipo"));
        account.setSaldo(rs.getDouble("saldo"));
        return account;
    }
}
