package org.example.tp3_al_ntiers_ejb_jpa.web;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.tp3_al_ntiers_ejb_jpa.service.EtudiantService;

import java.io.IOException;

@WebServlet("/listeEtudiants")
public class ListeEtudiantsServlet extends HttpServlet {
    @EJB
    private EtudiantService etudiantService;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        System.out.println("ListeEtudiantsServlet");
        req.setAttribute("etudiants", etudiantService.listerEtudiants());
        req.getRequestDispatcher("listeEtudiants.jsp").forward(req, resp);
    }
}