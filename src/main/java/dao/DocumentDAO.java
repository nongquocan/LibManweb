package dao;

import java.sql.*;
import java.util.*;
import model.Document;
import util.DBConnection;

public class DocumentDAO {

    /**
     * Lấy danh sách tài liệu theo từ khóa (không phân trang)
     */
    public List<Document> getDocumentList(String keyword) {
        List<Document> list = new ArrayList<>();
        String sql = "SELECT * FROM tblDocument WHERE title LIKE ? OR author LIKE ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Document d = new Document(
                        rs.getInt("documentId"),
                        rs.getString("title"),
                        rs.getString("author"),
                        rs.getString("supplier"),
                        rs.getString("status")
                );
                list.add(d);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Lấy danh sách tài liệu với phân trang
     *
     * @param keyword Từ khóa tìm kiếm
     * @param page Trang hiện tại (bắt đầu từ 1)
     * @param pageSize Số bản ghi mỗi trang
     * @return Danh sách tài liệu
     */
    public List<Document> getDocumentListWithPagination(String keyword, int page, int pageSize) {
        List<Document> list = new ArrayList<>();

        // Tính offset
        int offset = (page - 1) * pageSize;

        // Nếu dùng MySQL, thay bằng:
        String sql = "SELECT * FROM tblDocument WHERE title LIKE ? OR author LIKE ? LIMIT ? OFFSET ?";

        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");
            ps.setInt(3, offset);
            ps.setInt(4, pageSize);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Document d = new Document(
                        rs.getInt("documentId"),
                        rs.getString("title"),
                        rs.getString("author"),
                        rs.getString("supplier"),
                        rs.getString("status")
                );
                list.add(d);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Đếm tổng số tài liệu theo từ khóa
     *
     * @param keyword Từ khóa tìm kiếm
     * @return Tổng số bản ghi
     */
    public int countSearchResults(String keyword) {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM tblDocument WHERE title LIKE ? OR author LIKE ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }

    /**
     * Lấy chi tiết một tài liệu
     */
    public Document getDocumentDetail(int id) {
        Document doc = null;
        String sql = "SELECT * FROM tblDocument WHERE documentId = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                doc = new Document(
                        rs.getInt("documentId"),
                        rs.getString("title"),
                        rs.getString("author"),
                        rs.getString("supplier"),
                        rs.getString("status")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return doc;
    }
}
