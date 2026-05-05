package org.example.tp3_al_ntiers_ejb_jpa.service;

import org.example.tp3_al_ntiers_ejb_jpa.entity.Module;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;
@Stateless
public class ModuleService {
    @PersistenceContext(unitName = "tp3PU")
    private EntityManager em;
    public void ajouterModule(Module module) {
        em.persist(module);
    }
    public Module chercherParId(Long id) {
        return em.find(Module.class, id);
    }
    public List<Module> listerModules() {
        return em.createQuery("SELECT m FROM Module m ORDER BY m.libelle", Module.class)
                .getResultList();
    }
}