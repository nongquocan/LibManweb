<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Tìm kiếm Tài liệu</title>
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #f8f9fa;
                min-height: 100vh;
                padding: 40px 20px;
            }

            .container {
                max-width: 1000px;
                margin: 0 auto;
                background: #fff;
                border-radius: 12px;
                box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
                overflow: hidden;
            }

            .header {
                padding: 30px 40px;
                text-align: center;
            }

            h1 {
                font-size: 28px;
                color: #333;
                font-weight: 600;
                margin-bottom: 24px;
            }

            /* Form tìm kiếm */
            .search-form {
                display: flex;
                justify-content: center;
                gap: 12px;
                margin-bottom: 20px;
            }

            .search-input {
                width: 100%;
                max-width: 500px;
                padding: 12px 16px;
                font-size: 16px;
                border: 1px solid #ddd;
                border-radius: 8px;
                outline: none;
                transition: border 0.3s ease;
            }

            .search-input:focus {
                border-color: #007bff;
            }

            .search-btn {
                padding: 12px 32px;
                background-color: #007bff;
                color: white;
                border: none;
                border-radius: 8px;
                font-size: 16px;
                font-weight: 500;
                cursor: pointer;
                transition: background 0.3s ease;
            }

            .search-btn:hover {
                background-color: #0056b3;
            }

            /* Bảng */
            .table-container {
                margin: 0 40px 40px;
                overflow-x: auto;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                font-size: 15px;
            }

            th {
                background-color: #007bff;
                color: white;
                padding: 14px 12px;
                text-align: center;
                font-weight: 600;
                font-size: 14px;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }

            td {
                padding: 14px 12px;
                border-bottom: 1px solid #eee;
                text-align: left;
            }

            td:first-child {
                text-align: center;
                font-weight: 600;
                color: #007bff;
            }

            td:nth-child(2) {
                font-weight: 500;
            }

            td:last-child {
                text-align: center;
            }

            tbody tr {
                cursor: pointer;
                transition: background 0.2s ease;
            }

            tbody tr:hover {
                background-color: #f8f9ff;
            }

            /* Không có kết quả */
            .no-result {
                text-align: center;
                padding: 50px 20px;
                color: #6c757d;
                font-size: 16px;
            }

            .no-result strong {
                color: #007bff;
            }

            /* Responsive */
            @media (max-width: 768px) {
                .header, .table-container {
                    padding: 20px;
                }

                .search-form {
                    flex-direction: column;
                    align-items: center;
                }

                .search-input {
                    max-width: 100%;
                }

                .search-btn {
                    width: 100%;
                    max-width: 300px;
                }

                th, td {
                    padding: 10px 8px;
                    font-size: 14px;
                }
            }
            .back-btn-container {
                text-align: left;
                margin-top: 10px;
            }

            .back-btn {
                display: inline-block;
                margin: 0 40px 30px;
                padding: 12px 32px;
                background-color: #007bff;
                color: white;
                border: none;
                border-radius: 8px;
                text-decoration: none;
                font-size: 16px;
                font-weight: 500;
                cursor: pointer;
                transition: background 0.3s ease;
            }
            .btn-back:hover {
                background-color: #0056b3;
            }

        </style>
    </head>
    <body>
        <div class="container">
            <!-- Tiêu đề -->
            <div class="header">
                <h1>Tìm kiếm Tài liệu</h1>

                <!-- Form tìm kiếm -->
                <form action="SearchServlet" method="post" class="search-form">
                    <input 
                        type="text" 
                        name="keyword" 
                        value="${param.keyword}" 
                        placeholder="Nhập tiêu đề hoặc tác giả..." 
                        class="search-input"
                        required 
                        />
                    <button type="submit" class="search-btn">Tìm kiếm</button>

                </form>

            </div>

            <!-- Bảng kết quả -->
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Mã tài liệu</th>
                            <th>Tiêu đề</th>
                            <th>Tác giả</th>
                            <th>Nhà cung cấp</th>
                            <th>Tình trạng</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty DocList}">
                                <c:forEach var="doc" items="${DocList}">
                                    <tr onclick="window.location.href = 'DocumentDetailServlet?id=${doc.documentId}'">
                                        <td>${doc.documentId}</td>
                                        <td>${doc.title}</td>
                                        <td>${doc.author}</td>
                                        <td>${doc.supplier}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${doc.status == 'available' || doc.status == 'Available' || doc.status == 'Còn' || doc.status == 'Có sẵn'}">
                                                    <span style="color: #28a745; font-weight: 600;">Có sẵn</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color: #dc3545; font-weight: 600;">Đã mượn</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>

                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="5" class="no-result">
                                        Không tìm thấy tài liệu nào phù hợp với từ khóa 
                                        <strong>"${param.keyword}"</strong>
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
            <div class="back-btn-container">
                <button type="button" class="back-btn" onclick="window.location.href = 'Home.jsp'"> Quay lại</button>
            </div>
        </div>
    </body>
</html>