package com.example.dao;

import com.example.model.Account;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class AccountDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // Maker creates (base record)
    public int save(Account account) {
        String sql = """
            INSERT INTO accounts (account_name, balance, created_by, phone_number, address, aadhar_number,
                                  status, remark, last_edited_by_checker, ref_id, approved_by)
            VALUES (?, ?, ?, ?, ?, ?, 0, NULL, NULL, NULL, NULL)
        """;
        return jdbcTemplate.update(sql,
                account.getAccountName(),
                account.getBalance(),
                account.getCreatedBy(),
                account.getPhoneNumber(),
                account.getAddress(),
                account.getAadharNumber()
        );
    }

    // Checker edits non-pending -> becomes pending; mark who edited, clear remark
    public int checkerUpdate(Account account, String checkerName) {
        String sql = """
            UPDATE accounts
               SET account_name = ?,
                   balance = ?,
                   phone_number = ?,
                   address = ?,
                   aadhar_number = ?,
                   status = 0,
                   remark = NULL,
                   last_edited_by_checker = ?
             WHERE id = ?
        """;
        return jdbcTemplate.update(sql,
                account.getAccountName(),
                account.getBalance(),
                account.getPhoneNumber(),
                account.getAddress(),
                account.getAadharNumber(),
                checkerName,
                account.getId()
        );
    }

    public int approveAccount(int id, String checkerName) {
        String sql = """
            UPDATE accounts
               SET status = 1,
                   approved_by = ?,
                   remark = NULL
             WHERE id = ?
        """;
        return jdbcTemplate.update(sql, checkerName, id);
    }

    public int rejectAccount(int id, String checkerName, String remark) {
        String sql = """
            UPDATE accounts
               SET status = 2,
                   approved_by = ?,
                   remark = ?
             WHERE id = ?
        """;
        return jdbcTemplate.update(sql, checkerName, remark, id);
    }

    // ----- Lists -----
    public List<Account> getPendingAccounts() {
        String sql = "SELECT * FROM accounts WHERE status = 0 ORDER BY id DESC";
        return jdbcTemplate.query(sql, new AccountRowMapper());
    }

    public List<Account> getAllAccounts() {
        String sql = "SELECT * FROM accounts ORDER BY id DESC";
        return jdbcTemplate.query(sql, new AccountRowMapper());
    }

    public List<Account> getAccountsByStatus(Integer status) {
        String sql = "SELECT * FROM accounts WHERE status = ? ORDER BY id DESC";
        return jdbcTemplate.query(sql, new AccountRowMapper(), status);
    }

    public List<Account> searchByIdAndStatus(int id, Integer status) {
        if (status != null) {
            String sql = "SELECT * FROM accounts WHERE id = ? AND status = ?";
            return jdbcTemplate.query(sql, new AccountRowMapper(), id, status);
        } else {
            String sql = "SELECT * FROM accounts WHERE id = ?";
            return jdbcTemplate.query(sql, new AccountRowMapper(), id);
        }
    }

    public List<Account> searchByNameAndStatus(String name, Integer status) {
        String likeName = "%" + name.toLowerCase() + "%";
        if (status != null) {
            String sql = "SELECT * FROM accounts WHERE LOWER(account_name) LIKE ? AND status = ?";
            return jdbcTemplate.query(sql, new AccountRowMapper(), likeName, status);
        } else {
            String sql = "SELECT * FROM accounts WHERE LOWER(account_name) LIKE ?";
            return jdbcTemplate.query(sql, new AccountRowMapper(), likeName);
        }
    }

    public List<Account> getAccountsByMaker(String makerName) {
        // Maker shouldn't see clones in normal dashboard; filter out ref_id clones if you want:
        String sql = "SELECT * FROM accounts WHERE created_by = ? AND ref_id IS NULL ORDER BY id DESC";
        return jdbcTemplate.query(sql, new AccountRowMapper(), makerName);
    }

    public Account getById(int id) {
        String sql = "SELECT * FROM accounts WHERE id = ?";
        Account acc = jdbcTemplate.queryForObject(sql, new AccountRowMapper(), id);
        if (acc.getStatus() == null) acc.setStatus(0);
        return acc;
    }

    public void bulkApprove(int[] ids, String checkerName) {
        String sql = "UPDATE accounts SET status = 1, approved_by = ?, remark = NULL WHERE id = ?";
        for (int id : ids) {
            jdbcTemplate.update(sql, checkerName, id);
        }
    }

    // ---------- Maker Update → Create a PENDING clone tied to the original ----------
    public int makerUpdateCreatePending(Account updatedAcc) {
        String sql = """
            INSERT INTO accounts (account_name, balance, created_by, phone_number, address, aadhar_number,
                                  status, remark, last_edited_by_checker, ref_id)
            VALUES (?, ?, ?, ?, ?, ?, 0, NULL, NULL, ?)
        """;
        return jdbcTemplate.update(sql,
                updatedAcc.getAccountName(),
                updatedAcc.getBalance(),
                updatedAcc.getCreatedBy(),
                updatedAcc.getPhoneNumber(),
                updatedAcc.getAddress(),
                updatedAcc.getAadharNumber(),
                updatedAcc.getId() // ref_id = ORIGINAL record id
        );
    }

    // ---------- Checker Approves Pending Clone → Update Original + Delete Clone ----------
    public int approveUpdateRequest(int pendingId, String checkerName) {
        Account pending = getById(pendingId);
        if (pending.getRefId() == null) {
            // Not a clone; treat as normal
            return approveAccount(pendingId, checkerName);
        }

        String updateMain = """
            UPDATE accounts
               SET account_name = ?,
                   balance = ?,
                   phone_number = ?,
                   address = ?,
                   aadhar_number = ?,
                   approved_by = ?,
                   status = 1,
                   remark = NULL,
                   last_edited_by_checker = NULL
             WHERE id = ?
        """;
        jdbcTemplate.update(updateMain,
                pending.getAccountName(),
                pending.getBalance(),
                pending.getPhoneNumber(),
                pending.getAddress(),
                pending.getAadharNumber(),
                checkerName,
                pending.getRefId()
        );

        String deletePending = "DELETE FROM accounts WHERE id = ?";
        jdbcTemplate.update(deletePending, pendingId);

        return 1;
    }

    // ---------- Checker Rejects Pending Clone → Only the clone changes ----------
    public int rejectUpdateRequest(int pendingId, String checkerName, String remark) {
        Account pending = getById(pendingId);
        if (pending.getRefId() == null) {
            return rejectAccount(pendingId, checkerName, remark);
        }
        String sql = """
            UPDATE accounts
               SET status = 2,
                   approved_by = ?,
                   remark = ?
             WHERE id = ?
        """;
        return jdbcTemplate.update(sql, checkerName, remark, pendingId);
    }

    // Mixed list for checker: pending first, then mark clones (ref_id not null) on top within same status
    public List<Account> getAllAccountsForChecker() {
        String sql = "SELECT * FROM accounts ORDER BY status ASC, (ref_id IS NOT NULL) DESC, id ASC";
        return jdbcTemplate.query(sql, new AccountRowMapper());
    }

    public List<Account> getAccountsByStatusForChecker(int status) {
        String sql = "SELECT * FROM accounts WHERE status = ? ORDER BY (ref_id IS NOT NULL) DESC, id ASC";
        return jdbcTemplate.query(sql, new AccountRowMapper(), status);
    }
}
