<%@ include file="layout/header.jsp" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create / Edit Account</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f7fc; margin: 0; padding: 40px; }
        .form-container { max-width: 450px; margin: auto; background: #fff; padding: 30px; border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #333; }
        label { display: block; margin-top: 15px; color: #333; }
        input[type="text"], input[type="number"] {
            width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 6px; margin-top: 5px;
        }
        button { margin-top: 20px; width: 100%; background-color: #007bff; color: white; border: none;
            padding: 10px; font-size: 16px; border-radius: 6px; cursor: pointer; }
        button:hover { background-color: #0056b3; }
        .remark-label { color: red; font-weight: bold; }
    </style>
</head>
<body>

<div class="form-container">

    <h2>${account.id == 0 ? "Create Account" : "Edit Account"}</h2>

    <form:form method="post"
        action="${pageContext.request.contextPath}${
            account.id == 0 
                ? '/maker/save' 
                : (sessionScope.role == 'maker' ? '/maker/update' : '/checker/update')
        }"
        modelAttribute="account">

        <!-- Hidden Fields -->
        <form:hidden path="id"/>
        <form:hidden path="status"/>
        <form:hidden path="approvedBy"/>

        <label>Account Name:</label>
        <form:input path="accountName" required="true"/>

        <label>Balance:</label>
        <form:input path="balance" type="number" required="true"/>

        <label>Phone Number:</label>
        <form:input path="phoneNumber"/>

        <label>Address:</label>
        <form:input path="address"/>

        <label>Aadhar Number:</label>
        <form:input path="aadharNumber"/>

        <!-- ✅ Only show remark if REJECTED -->
        <c:if test="${account.status == 2}">
            <label class="remark-label">Rejection Remark:</label>
            <!-- Maker can view remark but NOT change -->
            <c:if test="${sessionScope.role == 'maker'}">
                <input type="text" value="${account.remark}" readonly style="background:#eee;" />
            </c:if>

            <!-- Checker can update remark when modifying -->
            <c:if test="${sessionScope.role == 'checker'}">
                <form:input path="remark"/>
            </c:if>
        </c:if>

        <button type="submit">
            ${account.id == 0 ? "Save" : (sessionScope.role == 'maker' ? "Update" : "Save Changes")}
        </button>

    </form:form>
</div>

</body>
</html>

<%@ include file="layout/footer.jsp" %>
