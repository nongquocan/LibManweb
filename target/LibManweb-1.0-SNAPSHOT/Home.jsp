<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library Management - Home</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
        }
        .container {
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            width: 100%;
            max-width: 600px;
            text-align: center;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        h1 {
            font-size: 26px;
            margin-bottom: 10px;
            color: #333;
        }
        p {
            color: #666;
            margin-bottom: 25px;
        }
        .btn {
            display: block;
            width: 100%;
            padding: 12px;
            margin: 8px 0;
            border: none;
            border-radius: 6px;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
            text-decoration: none;
            transition: background 0.3s;
        }
        .btn-blue { background: #007BFF; }
        .btn-blue:hover { background: #0056b3; }

        .btn-gray { background: #6c757d; }
        .btn-gray:hover { background: #565e64; }

        .btn-green { background: #28a745; }
        .btn-green:hover { background: #1e7e34; }

        .btn-purple { background: #6f42c1; }
        .btn-purple:hover { background: #5936a2; }

        .btn-red { background: #dc3545; }
        .btn-red:hover { background: #a71d2a; }

        .grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 20px;
        }
        .username {
            margin-bottom: 20px;
            font-size: 18px;
            color: #444;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Hệ thống Quản lý Thư viện</h1>
        <p>Tra cứu tài liệu và quản lý thẻ thư viện online</p>

        <div class="grid">
            <a href="Search.jsp" class="btn btn-blue"> Tìm kiếm tài liệu</a>
            <a href="report.jsp" class="btn btn-purple"> Báo Cáo </a>
        </div>
          
    </div>
</body>
</html>