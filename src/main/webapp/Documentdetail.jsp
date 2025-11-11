<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết Tài liệu</title>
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
            color: #333;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            overflow: hidden;
        }
        .header {
            padding: 30px 40px 20px;
            text-align: center;
            border-bottom: 1px solid #eee;
        }
        h1 {
            font-size: 28px;
            color: #222;
            font-weight: 600;
            margin-bottom: 8px;
        }
        .subtitle {
            color: #6c757d;
            font-size: 15px;
        }
        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 16px 20px;
            border-radius: 8px;
            margin: 20px 40px;
            border-left: 4px solid #dc3545;
            font-size: 15px;
            display: flex;
            align-items: center;
        }
        .error-message::before {
            content: '⚠️';
            font-size: 20px;
            margin-right: 12px;
        }
        .details {
            padding: 20px 40px 30px;
        }
        .detail-row {
            display: flex;
            justify-content: flex-start;
            align-items: center;
            padding: 20px 0;
            border-bottom: 1px solid #f0f0f0;
            gap: 20px;
        }
        .detail-row:last-child {
            border-bottom: none;
        }
        .detail-row label {
            font-weight: 500;
            color: #555;
            font-size: 15px;
            min-width: 120px;
        }
        .detail-row .value {
            font-size: 16px;
            color: #222;
            font-weight: 600;
        }
        /* ĐÃ XÓA HẾT CSS CỦA BADGE */
        .btn-back {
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
        .no-document {
            text-align: center;
            padding: 60px 40px;
            color: #6c757d;
        }
        .no-document h2 {
            font-size: 24px;
            margin-bottom: 12px;
            color: #333;
        }
        .no-document p {
            font-size: 15px;
            margin-bottom: 24px;
        }
        @media (max-width: 768px) {
            .header, .details, .btn-back, .error-message {
                padding-left: 20px;
                padding-right: 20px;
            }
            .detail-row {
                flex-direction: column;
                align-items: flex-start;
                padding-top: 15px;
                padding-bottom: 15px;
            }
            .detail-row label {
                margin-bottom: 6px;
                font-size: 13px;
                color: #007bff;
                font-weight: 600;
                text-transform: uppercase;
            }
            .detail-row .value {
                font-size: 16px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <c:if test="${not empty errorMessage}">
            <div class="error-message">
                ${errorMessage}
            </div>
        </c:if>

        <c:choose>
            <c:when test="${not empty document}">
                <div class="header">
                    <h1>Chi tiết Tài liệu</h1>
                    <p class="subtitle">Thông tin chi tiết về tài liệu bạn chọn</p>
                </div>

                <div class="details">
                    <div class="detail-row">
                        <label>Mã tài liệu</label>
                        <div class="value">${document.documentId}</div>
                    </div>

                    <div class="detail-row">
                        <label>Tiêu đề</label>
                        <div class="value">${document.title}</div>
                    </div>

                    <div class="detail-row">
                        <label>Tác giả</label>
                        <div class="value">${document.author}</div>
                    </div>

                    <div class="detail-row">
                        <label>Nhà cung cấp</label>
                        <div class="value">${document.supplier}</div>
                    </div>

                    <div class="detail-row">
                        <label>Tình trạng</label>
                        <div class="value">
                            <c:choose>
                                <c:when test="${document.status == 'available' || document.status == 'Available' || document.status == 'Còn' || document.status == 'Có sẵn'}">
                                    Còn trong thư viện
                                </c:when>
                                <c:otherwise>
                                    Đang được mượn
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>

                <a href="javascript:history.back()" class="btn-back">Quay lại</a>
            </c:when>

            <c:otherwise>
                <div class="no-document">
                    <h2>Không tìm thấy tài liệu</h2>
                    <p>Tài liệu bạn tìm kiếm không tồn tại hoặc đã bị xóa.</p>
                    <a href="SearchServlet" class="btn-back">Quay lại tìm kiếm</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>