package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import dao.LibroDAO;
import model.Libro;

@WebServlet("/LibroServlet")
public class LibroServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private LibroDAO libroDAO;

    @Override
    public void init() throws ServletException {
        // En lugar de inicializar datos falsos, instanciamos el DAO
        libroDAO = new LibroDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuarioLogueado") == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        switch (accion) {
            case "listar":
                // Se obtienen los libros directamente de MySQL
                List<Libro> listaLibros = libroDAO.listar();
                request.setAttribute("libros", listaLibros);
                request.getRequestDispatcher("catalogo.jsp").forward(request, response);
                break;
                
            case "eliminar":
                int idEliminar = Integer.parseInt(request.getParameter("id"));
                libroDAO.eliminar(idEliminar);
                response.sendRedirect("LibroServlet?accion=listar");
                break;
                
            default:
                response.sendRedirect("LibroServlet?accion=listar");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String idStr = request.getParameter("id");
        String titulo = request.getParameter("titulo");
        String autor = request.getParameter("autor");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));

        Libro libro = new Libro();
        libro.setTitulo(titulo);
        libro.setAutor(autor);
        libro.setPrecio(precio);
        libro.setStock(stock);

        if (idStr == null || idStr.isEmpty()) {
            // Guardar nuevo registro en MySQL
            libroDAO.agregar(libro);
        } else {
            // Actualizar registro en MySQL
            libro.setId(Integer.parseInt(idStr));
            libroDAO.editar(libro);
        }

        response.sendRedirect("LibroServlet?accion=listar");
    }
}