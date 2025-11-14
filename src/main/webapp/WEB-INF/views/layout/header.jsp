<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${pageTitle}</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7fc;
            margin: 0;
            padding: 0;
        }
        header {
            background-color: #007bff;
            color: white;
            padding: 15px 0;
            text-align: center;
            font-size: 22px;
            font-weight: bold;
        }
        nav {
            background-color: #0056b3;
            text-align: center;
            padding: 10px 0;
        }
        nav a {
            color: white;
            margin: 0 15px;
            text-decoration: none;
            font-size: 16px;
        }
        nav a:hover {
            text-decoration: underline;
        }
        footer {
            text-align: center;
            padding: 12px;
            background: #f1f1f1;
            margin-top: 40px;
            color: #555;
        }
    </style>
</head>
<body>

<header>
    <img src="${pageContext.request.contextPath}/resources/image/sbi.svg" 
         alt="SBI Logo"
         style="height:40px; vertical-align:middle; margin-right:8px;">
    
</header>

<nav>
    <!-- Show only for MAKER -->
    <c:if test="${sessionScope.role == 'maker'}">
        <a href="${pageContext.request.contextPath}/maker/create">Create Account</a>
        <a href="${pageContext.request.contextPath}/dashboard">My Accounts</a>
    </c:if>

    <!-- Show only for CHECKER -->
    <c:if test="${sessionScope.role == 'checker'}">
        <a href="${pageContext.request.contextPath}/checker/pending">Pending Approvals</a>
        <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
    </c:if>

    <!-- Common for both roles -->
    <a href="${pageContext.request.contextPath}/logout" style="float:right; margin-right: 20px;">Logout</a>
</nav>

<div style="padding: 30px;">
