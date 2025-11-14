<%@ include file="header.jsp" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checker Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7fc;
            margin: 0;
            padding: 40px;
        }

        .dashboard-container {
            max-width: 1000px;
            margin: auto;
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #333;
        }

        .actions {
            text-align: center;
            margin-bottom: 25px;
        }

        .actions a {
            background-color: #007bff;
            color: white;
            text-decoration: none;
            padding: 10px 15px;
            border-radius: 6px;
            margin: 0 10px;
        }

        .actions a:hover {
            background-color: #0056b3;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        button {
            border: none;
            padding: 6px 12px;
            border-radius: 5px;
            cursor: pointer;
            color: white;
        }

        .approve {
            background-color: green;
        }

        .reject {
            background-color: red;
        }

        button:hover {
            opacity: 0.9;
        }
    </style>
</head>
<body>

<div class="dashboard-container">
    <h2>Welcome, Checker</h2>

    <div class="actions">
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>

    <h3>Pending Account Approvals</h3>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Account Name</th>
                <th>Balance</th>
                <th>Created By</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="account" items="${accounts}">
                <tr>
                    <td>${account.id}</td>
                    <td>${account.accountName}</td>
                    <td>${account.balance}</td>
                    <td>${account.createdBy}</td>
                    <td>${account.status}</td>
                    <td>
                        <form action="${pageContext.request.contextPath}/checker/approve" method="post" style="display:inline;">
                            <input type="hidden" name="id" value="${account.id}">
                            <button class="approve" type="submit">Approve</button>
                        </form>
                        <form action="${pageContext.request.contextPath}/checker/reject" method="post" style="display:inline;">
                            <input type="hidden" name="id" value="${account.id}">
                            <button class="reject" type="submit">Reject</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

</body>
</html>
<%@ include file="footer.jsp" %>
