package com.example.dao;

import com.example.model.Account;
import org.springframework.jdbc.core.RowMapper;

import java.sql.ResultSet;
import java.sql.SQLException;

public class AccountRowMapper implements RowMapper<Account> {
    @Override
    public Account mapRow(ResultSet rs, int rowNum) throws SQLException {
        Account a = new Account();
        a.setId(rs.getInt("id"));
        a.setAccountName(rs.getString("account_name"));
        a.setBalance(rs.getDouble("balance"));
        a.setCreatedBy(rs.getString("created_by"));
        Object statusObj = rs.getObject("status");
        a.setStatus(statusObj == null ? null : ((Number) statusObj).intValue());
        a.setApprovedBy(rs.getString("approved_by"));
        a.setPhoneNumber(rs.getString("phone_number"));
        a.setAddress(rs.getString("address"));
        a.setAadharNumber(rs.getString("aadhar_number"));
        a.setRemark(rs.getString("remark"));
        a.setLastEditedByChecker(rs.getString("last_edited_by_checker"));
        a.setRefId((Integer) rs.getObject("ref_id"));
        return a;
    }
}
