<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add Exam</title>
    <style>
        /* Toàn bộ body */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f0f2f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        /* Container form */
        .exam-form {
            background: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            width: 400px;
        }

        /* Heading */
        .exam-form h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }

        /* Label */
        .exam-form label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
            color: #555;
        }

        /* Input fields */
        .exam-form input[type="text"] {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 8px;
            transition: 0.3s;
            font-size: 14px;
        }

        /* Input focus */
        .exam-form input[type="text"]:focus {
            border-color: #4CAF50;
            box-shadow: 0 0 5px rgba(76, 175, 80, 0.5);
            outline: none;
        }

        /* Error messages */
        .error {
            color: #e74c3c;
            font-size: 13px;
            margin-top: -10px;
            margin-bottom: 10px;
        }

        /* Button */
        .exam-form button {
            width: 100%;
            padding: 12px;
            background: #4CAF50;
            color: #fff;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        .exam-form button:hover {
            background: #45a049;
        }
    </style>
</head>
<body>
<form:form class="exam-form" modelAttribute="exam" method="post" action="${pageContext.request.contextPath}/exams/add">
    <h2>Thêm Đề Thi</h2>

    <form:label path="title">Tiêu Đề:</form:label>
    <form:input path="title"/>
    <form:errors path="title" cssClass="error"/>

    <form:label path="description">Mã Đề:</form:label>
    <form:input path="description"/>
    <form:errors path="description" cssClass="error"/>

    <button type="submit">Thêm Đề Thi</button>
</form:form>
</body>
</html>
