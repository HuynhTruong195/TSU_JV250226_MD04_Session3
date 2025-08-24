<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Danh sách câu hỏi</title>
    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 20px;
        }

        .container {
            max-width: 1000px;
            margin: auto;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            padding: 20px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #2c3e50;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            border-radius: 8px;
            overflow: hidden;
        }

        table thead {
            background: #2c3e50;
            color: #fff;
        }

        table th, table td {
            padding: 12px 15px;
            text-align: left;
        }

        table tbody tr:nth-child(even) {
            background: #f9f9f9;
        }

        table tbody tr:hover {
            background: #f1f7ff;
            transition: 0.2s;
        }

        .btn {
            padding: 6px 12px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 14px;
            margin-right: 5px;
        }

        .btn-edit {
            background: #3498db;
            color: white;
        }

        .btn-delete {
            background: #e74c3c;
            color: white;
        }

        .btn-add {
            background: #2ecc71;
            color: white;
            float: right;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Danh sách câu hỏi - ${exam}</h2>

    <a href="/question/add" class="btn btn-add">+ Thêm câu hỏi</a>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Nội dung</th>
            <th>Hành động</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="q" items="${question}">
            <tr>
                <td>${q.id}</td>
                <td>${q.content}</td>

                <td>
                    <a href="/question/edit/${q.id}" class="btn btn-edit">Sửa</a>
                    <a href="/question/delete/${q.id}" class="btn btn-delete"
                       onclick="return confirm('Bạn có chắc muốn xóa câu hỏi này?');">
                        Xóa
                    </a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>
