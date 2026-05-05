package org.example.tp3_al_ntiers_ejb_jpa.web;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.tp3_al_ntiers_ejb_jpa.service.ModuleService;

import java.io.IOException;

@WebServlet("/listeModules")
public class ListeModulesServlet extends HttpServlet {
    @EJB
    private ModuleService moduleService;
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("modules", moduleService.listerModules());
        req.getRequestDispatcher("listeModules.jsp").forward(req, resp);
    }
}