<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ include file="layout/header.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <style>
        body { background: #eef2f7; font-family: Arial, sans-serif; margin: 0; padding: 0; }
        .container { max-width: 1100px; margin: 40px auto; background: #fff; padding: 25px 30px;
            border-radius: 12px; box-shadow: 0 6px 16px rgba(0,0,0,0.08); }
        h2 { text-align: center; color: #222; margin-bottom: 18px; font-size: 26px; font-weight: 600; }
        form { display: flex; justify-content: center; align-items: center; gap: 10px; margin-bottom: 20px; flex-wrap: wrap; }
        select, input[type=text], button { padding: 9px 12px; border: 1px solid #ccc; border-radius: 6px; font-size: 14px; }
        button { background: #0066ee; color: white; border: none; cursor: pointer; transition: 0.2s; font-weight: 600; }
        button:hover { background: #004bbb; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; border: 1px solid #bfbfbf; }
        th, td { border: 1px solid #bfbfbf; padding: 12px; text-align: center; }
        th { background: #0066ee; color: white; font-weight: 600; }
        tr:hover { background: #f8fbff; }
        .badge { padding: 5px 10px; border-radius: 8px; font-size: 13px; font-weight: 600; display: inline-block; }
        .pending { background: #ffca5c; color: #6a4a00; }
        .approved { background: #48d069; color: #083d18; }
        .rejected { background: #ff6b6b; color: #5d0a0a; }
        .btn-action { padding: 7px 12px; border-radius: 6px; font-size: 13px; cursor: pointer; font-weight: 600; transition: 0.2s; border: none; }
        .btn-approve { background: #28a745; color: #fff; }
        .btn-approve:hover { background:#1e7d32; }
        .btn-reject { background:#dc3545; color:#fff; }
        .btn-reject:hover { background:#b12934; }
        .btn-edit { color:#0066ee; font-weight:600; text-decoration:none; padding: 6px 10px; border-radius: 6px; border: 1px solid #0066ee; transition: 0.2s; }
        .btn-edit:hover { background:#0066ee; color:#fff; }
        .error { color: #c00; text-align: center; margin-bottom: 10px; font-weight: 600; }
        .inline-form { display:inline; }
        .update-row { background:#fff4e8; }
    </style>
</head>
<body>
<div class="container">
    <h2>Account Dashboard</h2>

    <c:if test="${sessionScope.role == 'checker'}">
        <form action="dashboard" method="get">
            <label>Status:</label>
            <select name="status">
                <option value="">All</option>
                <option value="0">Pending</option>
                <option value="1">Approved</option>
                <option value="2">Rejected</option>
            </select>

            <label>Search by:</label>
            <select name="searchType">
                <option value="id">ID</option>
                <option value="name">Name</option>
            </select>

            <input type="text" name="searchValue" placeholder="Enter ID or Name"/>
            <button type="submit">Search</button>
        </form>
    </c:if>

    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Account Name</th>
            <th>Balance</th>
            <th>Status</th>
            <th>Created By</th>
            <th>Remark</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="account" items="${accounts}">
            <tr class="${account.refId != null ? 'update-row' : ''}">
                <td>${account.id}</td>
                <td>
                    ${account.accountName}
                    <c:if test="${account.refId != null}">
                        <span style="color:#ff6b00; font-size:12px; font-weight:bold;">(Update Request → Ref #${account.refId})</span>
                    </c:if>
                </td>
                <td>${account.balance}</td>
                <td>
                    <c:choose>
                        <c:when test="${account.status == 0}"><span class="badge pending">Pending</span></c:when>
                        <c:when test="${account.status == 1}"><span class="badge approved">Approved</span></c:when>
                        <c:when test="${account.status == 2}"><span class="badge rejected">Rejected</span></c:when>
                    </c:choose>
                </td>
                <td>${account.createdBy}</td>
                <td>
                    <c:if test="${account.status == 2}">
                        <span style="color:#b22222;font-weight:600;">${account.remark}</span>
                    </c:if>
                </td>
                <td>
                    <c:if test="${sessionScope.role == 'maker' && (account.status == 1 || account.status == 2)}">
                        <a class="btn-edit" href="${pageContext.request.contextPath}/maker/edit/${account.id}">Edit</a>
                    </c:if>

                    <c:if test="${sessionScope.role == 'checker'}">
                        <c:choose>
                            <c:when test="${account.status == 0}">
                                <c:choose>
                                    <c:when test="${account.lastEditedByChecker == sessionScope.username}">
                                        <span style="color:red; font-weight:bold; font-size:13px;">Another checker must approve</span>
                                        <form class="inline-form" action="${pageContext.request.contextPath}/checker/reject/${account.id}" method="post" style="margin-left:8px;">
                                            <input type="text" name="remark" placeholder="Remark" required />
                                            <button type="submit" class="btn-action btn-reject">Reject</button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>
                                        <form class="inline-form" action="${pageContext.request.contextPath}/checker/approve/${account.id}" method="post">
                                            <button type="submit" class="btn-action btn-approve">Approve</button>
                                        </form>
                                        <form class="inline-form" action="${pageContext.request.contextPath}/checker/reject/${account.id}" method="post" style="margin-left:8px;">
                                            <input type="text" name="remark" placeholder="Remark" required />
                                            <button type="submit" class="btn-action btn-reject">Reject</button>
                                        </form>
                                    </c:otherwise>
                                </c:choose>
                            </c:when>
                            <c:otherwise>
                                <a class="btn-edit" href="${pageContext.request.contextPath}/checker/edit/${account.id}">Edit</a>
                            </c:otherwise>
                        </c:choose>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
<%@ include file="layout/footer.jsp" %>
</body>
</html>
