package org.example.tp3_al_ntiers_ejb_jpa.web;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.tp3_al_ntiers_ejb_jpa.service.InscriptionService;

import java.io.IOException;
@WebServlet("/listeInscriptions")
public class ListeInscriptionsServlet extends HttpServlet {
    @EJB
    private InscriptionService inscriptionService;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("inscriptions", inscriptionService.listerInscriptions());
        req.getRequestDispatcher("listeInscriptions.jsp").forward(req, resp);
    }
}