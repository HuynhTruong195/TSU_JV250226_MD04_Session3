<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="C" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: Truong
  Date: 8/22/2025
  Time: 12:18 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Danh Sách Bài Thi</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        body {
            background-color: #f9f9f9;
        }

        .search-box {
            background: #eaf8ea;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .table th {
            background: #28a745;
            color: white;
            text-align: center;
        }

        /* CSS cho pagination */
        .pagination {
            justify-content: center;
            margin-top: 30px;
        }

        .page-link {
            background: #f8f9fa;
            color: #28a745;
            border: 1px solid #dee2e6;
            padding: 8px 12px;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .page-link:hover {
            background: #28a745;
            color: white;
            border-color: #28a745;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(40, 167, 69, 0.3);
        }

        .page-link.active {
            background: #28a745;
            color: white;
            border-color: #28a745;
            font-weight: bold;
        }

        .page-item {
            margin: 0 2px;
        }

        /* Hiệu ứng cho trang hiện tại */
        .page-item .active {
            box-shadow: 0 0 10px rgba(40, 167, 69, 0.5);
        }

        /* CSS cho modal */
        .modal-header {
            background: #28a745;
            color: white;
        }

        .modal-header .btn-close {
            filter: brightness(0) invert(1);
        }

        .form-group {
            margin-bottom: 1rem;
        }

        .form-label {
            font-weight: 600;
            margin-bottom: 0.5rem;
        }

        .btn-create {
            background: linear-gradient(45deg, #28a745, #20c997);
            border: none;
            transition: all 0.3s ease;
        }

        .btn-create:hover {
            background: linear-gradient(45deg, #218838, #17a2b8);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(40, 167, 69, 0.4);
        }
    </style>
</head>
<body>
<div class="container mt-4">
    <h4 class="text-center mb-4">Danh Sách Bài Thi</h4>

    <!-- Nút tạo bài thi -->
    <div class="text-end mb-3">
        <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#createExamModal">
            <a href="/exams/initadd" class="bi bi-plus-circle">Tạo Bài Thi Mới</a>
        </button>
    </div>

    <!-- Form tìm kiếm -->
    <div class="row justify-content-center">
        <div class="col-md-6 search-box">
            <form class="d-flex flex-column gap-2">
                <label for="title">Tiêu đề</label>
                <input type="text" id="title" class="form-control">

                <label for="code">Mã đề</label>
                <input type="text" id="code" class="form-control">

                <button type="submit" class="btn btn-success mt-2">Lọc</button>
            </form>
        </div>
    </div>

    <!-- Bảng danh sách -->
    <table class="table table-bordered mt-4">
        <thead>
        <tr>
            <th>ID</th>
            <th>Tiêu đề</th>
            <th>Mã đề</th>
            <th>Hành động</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${page.content}" var="exam">
            <tr>
                <td class="text-center">${exam.id}</td>
                <td>${exam.title}</td>
                <td>${exam.description}</td>
                <td class="text-center"><a href="/question/exam/${exam.id}" class="btn btn-success btn-sm">Xem Chi Tiết</a></td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <!-- Phân trang - ĐÃ SỬA -->
    <nav aria-label="Page navigation">
        <ul class="pagination">
            <!-- Nút Previous -->
            <c:if test="${page.number > 0}">
                <li class="page-item">
                    <a class="page-link" href="?page=${page.number - 1}&size=${page.size}" aria-label="Previous">
                        <span aria-hidden="true">&laquo;</span>
                    </a>
                </li>
            </c:if>

            <!-- Các số trang -->
            <c:forEach begin="0" end="${page.totalPages - 1}" step="1" varStatus="loop">
                <li class="page-item">
                    <a class="page-link ${page.number == loop.index ? 'active' : ''}"
                       href="?page=${loop.index}&size=${page.size}">
                            ${loop.index + 1}
                    </a>
                </li>
            </c:forEach>

            <!-- Nút Next -->
            <c:if test="${page.number < page.totalPages - 1}">
                <li class="page-item">
                    <a class="page-link" href="?page=${page.number + 1}&size=${page.size}" aria-label="Next">
                        <span aria-hidden="true">&raquo;</span>
                    </a>
                </li>
            </c:if>
        </ul>
    </nav>

    <!-- Thông tin trang (tùy chọn) -->
    <div class="text-center mt-3 text-muted">
        <small>
            Trang ${page.number + 1} / ${page.totalPages}
            (${page.totalElements} kết quả)
        </small>
    </div>
</div>