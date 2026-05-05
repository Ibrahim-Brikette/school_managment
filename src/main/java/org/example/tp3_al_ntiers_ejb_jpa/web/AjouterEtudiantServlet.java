package org.example.tp3_al_ntiers_ejb_jpa.web;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import org.example.tp3_al_ntiers_ejb_jpa.entity.Etudiant;
import org.example.tp3_al_ntiers_ejb_jpa.service.EtudiantService;

@WebServlet("/ajouterEtudiant")
public class AjouterEtudiantServlet extends HttpServlet {
    @EJB
    private EtudiantService etudiantService;
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String cin = req.getParameter("cin");
        String nom = req.getParameter("nom");
        String prenom = req.getParameter("prenom");
        String classe = req.getParameter("classe");
        Etudiant e = new Etudiant(cin, nom, prenom, classe);
        etudiantService.ajouterEtudiant(e);
        resp.sendRedirect("listeEtudiants");
    }
}
