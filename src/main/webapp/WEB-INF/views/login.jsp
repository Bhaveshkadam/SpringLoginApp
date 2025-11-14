<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login | SBI</title>
    <style>
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #0d47a1, #007bff);
            margin: 0;
            padding: 0;
        }

        .logo-container {
            text-align: center;
            margin-top: 60px;
            margin-bottom: -20px;
        }

        .logo-container img {
            width: 120px;
            height: auto;
        }

        .login-container {
            max-width: 420px;
            margin: 40px auto;
            background: #ffffff;
            padding: 35px;
            border-radius: 14px;
            box-shadow: 0px 6px 30px rgba(0,0,0,0.18);
            animation: fadeIn 0.7s ease-in-out;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to {opacity: 1; transform: translateY(0);}
        }

        h2 {
            text-align: center;
            color: #0d47a1;
            margin-bottom: 28px;
            font-size: 26px;
            font-weight: bold;
        }

        label {
            display: block;
            margin-top: 18px;
            color: #333;
            font-weight: 600;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 11px;
            border: 1px solid #bfbfbf;
            border-radius: 6px;
            margin-top: 6px;
            font-size: 15px;
            transition: 0.2s;
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
            border-color: #007bff;
            box-shadow: 0px 0px 4px rgba(0,123,255,0.4);
            outline: none;
        }

        button {
            margin-top: 28px;
            width: 100%;
            background: #007bff;
            color: white;
            border: none;
            padding: 12px;
            font-size: 17px;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.25s;
        }

        button:hover {
            background-color: #0056b3;
            box-shadow: 0 3px 12px rgba(0,0,0,0.25);
        }

        .error-message {
            color: red;
            text-align: center;
            margin-top: 18px;
            font-weight: bold;
            background: #ffe6e6;
            padding: 10px;
            border-radius: 6px;
        }
    </style>
</head>
<body>

<!-- ✅ SBI LOGO -->
<div class="logo-container">
    <img src="${pageContext.request.contextPath}/resources/image/sbi.svg" alt="SBI Logo">
</div>

<div class="login-container">
    <h2>Welcome to SBI Portal</h2>

    <form:form method="POST" modelAttribute="user" action="${pageContext.request.contextPath}/login">

        <label>Username</label>
        <form:input path="username" placeholder="Enter your username" required="true"/>

        <label>Password</label>
        <form:password path="password" placeholder="Enter your password" required="true"/>

        <button type="submit">Login</button>
    </form:form>

    <c:if test="${not empty error}">
        <div class="error-message">${error}</div>
    </c:if>
</div>

</body>
</html>
