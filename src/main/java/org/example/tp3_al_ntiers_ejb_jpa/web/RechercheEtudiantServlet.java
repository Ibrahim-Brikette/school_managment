package org.example.tp3_al_ntiers_ejb_jpa.web;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import org.example.tp3_al_ntiers_ejb_jpa.service.EtudiantService;

@WebServlet("/rechercheEtudiant")
public class RechercheEtudiantServlet extends HttpServlet {
    @EJB
    private EtudiantService etudiantService;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String nom = req.getParameter("nom");
        String classe = req.getParameter("classe");
        if (nom != null && !nom.isBlank()) {
            req.setAttribute("etudiants", etudiantService.chercherParNom(nom));
        } else if (classe != null && !classe.isBlank()) {
            req.setAttribute("etudiants", etudiantService.chercherParClasse(classe));
        } else {
            req.setAttribute("etudiants", etudiantService.listerEtudiants());
        }
        req.getRequestDispatcher("listeEtudiants.jsp").forward(req, resp);
    }
}