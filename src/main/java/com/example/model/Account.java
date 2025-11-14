package com.example.model;

public class Account {

    private int id;
    private String accountName;
    private double balance;
    private String createdBy;
    private Integer status; // 0=Pending, 1=Approved, 2=Rejected
    private String approvedBy;
    private String phoneNumber;
    private String address;
    private String aadharNumber;
    private String remark;

    // Who edited last on checker side (to block self-approval)
    private String lastEditedByChecker;

    // If this row is a pending UPDATE REQUEST, refId holds the original record id
    private Integer refId; // null for normal rows; set to main account id for update requests

    public Account() {}

    public Account(int id, String accountName, double balance, String createdBy, int status) {
        this.id = id;
        this.accountName = accountName;
        this.balance = balance;
        this.createdBy = createdBy;
        this.status = status;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getAccountName() { return accountName; }
    public void setAccountName(String accountName) { this.accountName = accountName; }

    public double getBalance() { return balance; }
    public void setBalance(double balance) { this.balance = balance; }

    public String getCreatedBy() { return createdBy; }
    public void setCreatedBy(String createdBy) { this.createdBy = createdBy; }

    public Integer getStatus() { return status; }
    public void setStatus(Integer status) { this.status = status; }

    public String getApprovedBy() { return approvedBy; }
    public void setApprovedBy(String approvedBy) { this.approvedBy = approvedBy; }

    public String getPhoneNumber() { return phoneNumber; }
    public void setPhoneNumber(String phoneNumber) { this.phoneNumber = phoneNumber; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getAadharNumber() { return aadharNumber; }
    public void setAadharNumber(String aadharNumber) { this.aadharNumber = aadharNumber; }

    public String getRemark() { return remark; }
    public void setRemark(String remark) { this.remark = remark; }

    public String getLastEditedByChecker() { return lastEditedByChecker; }
    public void setLastEditedByChecker(String lastEditedByChecker) { this.lastEditedByChecker = lastEditedByChecker; }

    public Integer getRefId() { return refId; }
    public void setRefId(Integer refId) { this.refId = refId; }

    @Override
    public String toString() {
        return "Account{" +
                "id=" + id +
                ", accountName='" + accountName + '\'' +
                ", balance=" + balance +
                ", createdBy='" + createdBy + '\'' +
                ", status=" + status +
                ", approvedBy='" + approvedBy + '\'' +
                ", phoneNumber='" + phoneNumber + '\'' +
                ", address='" + address + '\'' +
                ", aadharNumber='" + aadharNumber + '\'' +
                ", remark='" + remark + '\'' +
                ", lastEditedByChecker='" + lastEditedByChecker + '\'' +
                ", refId=" + refId +
                '}';
    }
}
