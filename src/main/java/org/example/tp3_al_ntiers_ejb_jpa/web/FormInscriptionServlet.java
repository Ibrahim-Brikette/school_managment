package org.example.tp3_al_ntiers_ejb_jpa.web;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.tp3_al_ntiers_ejb_jpa.service.EtudiantService;
import org.example.tp3_al_ntiers_ejb_jpa.service.ModuleService;

import java.io.IOException;

@WebServlet("/formInscription")
public class FormInscriptionServlet extends HttpServlet {
    @EJB
    private EtudiantService etudiantService;
    @EJB
    private ModuleService moduleService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        System.out.println("Inscription Servlet");
        req.setAttribute("etudiants", etudiantService.listerEtudiants());
        req.setAttribute("modules", moduleService.listerModules());
        // ✅ Chemin mis à jour
        //req.getRequestDispatcher("WEB-INF/formeInscription.jsp").forward(req, resp);
        req.getRequestDispatcher("inscrireEtudiant.jsp").forward(req, resp);
    }
}
