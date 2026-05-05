package org.example.tp3_al_ntiers_ejb_jpa.web;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import org.example.tp3_al_ntiers_ejb_jpa.service.InscriptionService;

@WebServlet("/inscriptionsEtudiant")
public class InscriptionsEtudiantServlet extends HttpServlet {
    @EJB
    private InscriptionService inscriptionService;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String cin = req.getParameter("cin");
        req.setAttribute("inscriptions", inscriptionService.listerParEtudiant(cin));
        req.getRequestDispatcher("listeInscriptions.jsp").forward(req, resp);
    }
}
