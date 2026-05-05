package org.example.tp3_al_ntiers_ejb_jpa.web;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.tp3_al_ntiers_ejb_jpa.service.EtudiantService;
import org.example.tp3_al_ntiers_ejb_jpa.service.InscriptionService;
import org.example.tp3_al_ntiers_ejb_jpa.service.ModuleService;

import java.io.IOException;

@WebServlet("/formInscriptionEtudiant")
public class InscriptionServlet extends HttpServlet {
    @EJB
    private InscriptionService inscriptionService;
    @EJB
    private ModuleService moduleService;
    @EJB
    private EtudiantService etudiantService;

    //    @Override
//    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//        try {
//            String cin = req.getParameter("cin");
//            Long idModule = Long.parseLong(req.getParameter("idModule"));
//            inscriptionService.inscrire(cin, idModule);
//            resp.sendRedirect("listeInscriptions");
//        } catch (Exception e) {
//            req.setAttribute("erreur", e.getMessage());
//            req.getRequestDispatcher("formInscription").forward(req, resp);
//        }
//    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

//        System.out.println("🔥 DO POST INSCRIPTION CALLED 🔥");
//        resp.setContentType("text/html");
//        resp.getWriter().println("<h1>POST OK</h1>");

        try {
            String cin = req.getParameter("cin");
            Long idModule = Long.parseLong(req.getParameter("idModule"));
            inscriptionService.inscrire(cin, idModule);

            resp.sendRedirect("listeInscriptions");

        } catch (Exception e) {
            req.setAttribute("erreur", e.getMessage());
            // Recharger les listes pour la JSP
            req.setAttribute("etudiants", etudiantService.listerEtudiants());
            req.setAttribute("modules", moduleService.listerModules());
            req.getRequestDispatcher("inscrireEtudiant.jsp").forward(req, resp); // ← directement vers la JSP
            //req.getRequestDispatcher("WEB-INF/formeInscription.jsp").forward(req, resp);

//            e.printStackTrace();
//            req.setAttribute("erreur", e.getMessage());
//            req.getRequestDispatcher("formInscription").forward(req, resp);
        }
    }
}