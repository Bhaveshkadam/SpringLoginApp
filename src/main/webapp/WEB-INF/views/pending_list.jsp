<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Pending Approvals</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            background:#e8edf3; 
            padding: 30px; 
        }

        .wrap { 
            max-width: 1100px; 
            margin: 0 auto; 
            background:#fff; 
            padding: 20px; 
            border-radius: 12px; 
            box-shadow: 0 4px 18px rgba(0,0,0,0.1);
        }

        h2 { 
            text-align:center; 
            margin-bottom:20px; 
            color:#0d47a1; 
            font-size:26px;
            font-weight:700;
        }

        table { 
            width: 100%; 
            border-collapse: collapse; 
        }

        th { 
            background:#0d47a1; 
            color:#fff; 
            padding:12px; 
            font-size:14px;
        }

        td { 
            border-bottom:1px solid #d1d9e6; 
            padding:10px; 
            text-align:center; 
        }

        tr:hover { background:#f4f8ff; }

        .row-clone { background:#fff6e8; }

        .msg { 
            color: #155724; 
            background: #d4edda; 
            padding: 10px; 
            border-radius: 6px; 
            margin-bottom: 15px; 
            font-weight:600;
        }

        .err { 
            color: #721c24; 
            background:#f8d7da; 
            padding: 10px; 
            border-radius: 6px; 
            margin-bottom: 15px; 
            font-weight:600;
        }

        .bulk-actions {
            margin-top: 20px;
            text-align: center;
        }

        .btn {
            padding:10px 18px;
            border:0;
            border-radius:6px;
            font-size:15px;
            cursor:pointer;
            color:#fff;
            font-weight:600;
            min-width:150px;
        }

        .approve { background:#28a745; }
        .approve:hover { background:#1f7c33; }

        .reject { background:#dc3545; }
        .reject:hover { background:#b02c37; }

        input[type=text] {
            padding:6px 8px;
            width:90%;
            border-radius:6px;
            border:1px solid #bbb;
        }

        #selectAll {
            transform:scale(1.2);
        }
    </style>
</head>
<body>

<div class="wrap">

    <h2>Pending Approvals</h2>

    <c:if test="${not empty msg}"><div class="msg">${msg}</div></c:if>
    <c:if test="${not empty error}"><div class="err">${error}</div></c:if>

    <!-- BULK APPROVE/REJECT -->
    <form action="${pageContext.request.contextPath}/checker/bulkAction" method="post">

        <table>
            <thead>
            <tr>
                <th><input type="checkbox" id="selectAll" onclick="toggleAll(this)"></th>
                <th>ID</th>
                <th>Account</th>
                <th>Balance</th>
                <th>Maker</th>
                <th>Ref ID</th>
                <th>Remark (for Reject)</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="a" items="${accounts}">
                <tr class="${a.refId != null ? 'row-clone' : ''}">
                    <td><input type="checkbox" name="selectedIds" value="${a.id}"></td>

                    <td>${a.id}</td>
                    <td>${a.accountName}</td>
                    <td>${a.balance}</td>
                    <td>${a.createdBy}</td>

                    <td>
                        <c:choose>
                            <c:when test="${a.refId != null}">
                                #${a.refId} <span class="tag">(Clone)</span>
                            </c:when>
                            <c:otherwise>-</c:otherwise>
                        </c:choose>
                    </td>

                    <td>
                        <input type="text" name="remark_${a.id}" placeholder="Enter remark">
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <!-- CENTERED ACTION BUTTONS -->
        <div class="bulk-actions">
            <button type="submit" name="action" value="approve" class="btn approve">Approve Selected</button>
            <button type="submit" name="action" value="reject" class="btn reject">Reject Selected</button>
        </div>

    </form>
</div>

<script>
    function toggleAll(source) {
        const boxes = document.getElementsByName("selectedIds");
        for (let chk of boxes) chk.checked = source.checked;
    }
</script>

</body>
</html>
