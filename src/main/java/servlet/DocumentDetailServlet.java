package servlet;

import dao.DocumentDAO;
import model.Document;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/DocumentDetailServlet")
public class DocumentDetailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Lấy và validate parameter id
            String idParam = request.getParameter("id");

            if (idParam == null || idParam.trim().isEmpty()) {
                // Không có id, chuyển về trang tìm kiếm
                response.sendRedirect("Search.jsp");
                return;
            }

            int id = Integer.parseInt(idParam);

            // Kiểm tra id hợp lệ
            if (id <= 0) {
                response.sendRedirect("Search.jsp");
                return;
            }

            // Lấy thông tin tài liệu từ database
            DocumentDAO dao = new DocumentDAO();
            Document doc = dao.getDocumentDetail(id);

            // Kiểm tra tài liệu có tồn tại không
            if (doc == null) {
                request.setAttribute("errorMessage", "Không tìm thấy tài liệu với ID: " + id);
            }

            // Set attribute và forward
            request.setAttribute("document", doc);
            RequestDispatcher rd = request.getRequestDispatcher("Documentdetail.jsp");
            rd.forward(request, response);

        } catch (NumberFormatException e) {
            // ID không phải là số hợp lệ
            System.err.println("Invalid document ID format: " + e.getMessage());
            response.sendRedirect("Search.jsp");

        } catch (Exception e) {
            // Lỗi khác
            System.err.println("Error in DocumentDetailServlet: " + e.getMessage());
            e.printStackTrace();

            request.setAttribute("errorMessage", "Đã xảy ra lỗi khi tải thông tin tài liệu.");
            RequestDispatcher rd = request.getRequestDispatcher("DocumentDetail.jsp");
            rd.forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
