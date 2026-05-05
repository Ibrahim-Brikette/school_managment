package org.example.tp3_al_ntiers_ejb_jpa.web;


import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import org.example.tp3_al_ntiers_ejb_jpa.service.ModuleService;
import org.example.tp3_al_ntiers_ejb_jpa.entity.Module;

@WebServlet("/ajouterModule")
public class AjouterModuleServlet extends HttpServlet {
    @EJB
    private ModuleService moduleService;
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Module module = new Module();
        module.setCode(req.getParameter("code"));
        module.setLibelle(req.getParameter("libelle"));
        module.setCoefficient(Integer.parseInt(req.getParameter("coefficient")));
        moduleService.ajouterModule(module);
        resp.sendRedirect("listeModules");
    }
}