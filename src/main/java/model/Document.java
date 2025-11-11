package model;

public class Document {
    private int documentId;
    private String title;
    private String author;
    private String supplier;
    private String status;

    public Document() {}

    public Document(int documentId, String title, String author, String supplier, String status) {
        this.documentId = documentId;
        this.title = title;
        this.author = author;
        this.supplier = supplier;
        this.status = status;
    }

    public int getDocumentId() { return documentId; }
    public void setDocumentId(int documentId) { this.documentId = documentId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }

    public String getSupplier() { return supplier; }
    public void setSupplier(String supplier) { this.supplier = supplier; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
