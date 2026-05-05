package org.example.tp3_al_ntiers_ejb_jpa.web;

import jakarta.ejb.EJB;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.tp3_al_ntiers_ejb_jpa.service.EtudiantService;

import java.io.IOException;

@WebServlet("/supprimerEtudiant")
public class SupprimerEtudiantServlet extends HttpServlet {

    @EJB
    private EtudiantService service;

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String cin = req.getParameter("cin");
        try {
            service.supprimerEtudiant(cin);
        } catch (Exception e) {
            e.printStackTrace();
        }
        resp.sendRedirect("listeEtudiants");
    }
}