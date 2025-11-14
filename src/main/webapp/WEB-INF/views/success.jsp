<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Success</title>
</head>
<body>
    <h2 style="text-align:center; color:green;">${message}</h2>
    <div style="text-align:center;">
        <a href="${pageContext.request.contextPath}/maker/create">Create Another</a> |
        <a href="${pageContext.request.contextPath}/checker/pending">Go to Checker</a>
    </div>
</body>
</html>
