package org.example.tp3_al_ntiers_ejb_jpa.web;

import jakarta.ejb.EJB;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.tp3_al_ntiers_ejb_jpa.entity.Etudiant;
import org.example.tp3_al_ntiers_ejb_jpa.service.EtudiantService;

import java.io.IOException;

@WebServlet("/modifierEtudiant")
public class ModifierEtudiantServlet extends HttpServlet {

    @EJB
    private EtudiantService service;

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        try {
            Etudiant e = new Etudiant(
                    req.getParameter("cin"),
                    req.getParameter("nom"),
                    req.getParameter("prenom"),
                    req.getParameter("classe")
            );
            service.modifierEtudiant(e);
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        resp.sendRedirect("listeEtudiants");
    }
}