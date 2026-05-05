package org.example.tp3_al_ntiers_ejb_jpa.service;
import org.example.tp3_al_ntiers_ejb_jpa.entity.Etudiant;
import org.example.tp3_al_ntiers_ejb_jpa.entity.Inscription;
import org.example.tp3_al_ntiers_ejb_jpa.entity.Module;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.time.LocalDate;
import java.util.List;
@Stateless
public class InscriptionService {
    @PersistenceContext(unitName = "tp3PU")
    private EntityManager em;
    public void inscrire(String cin, Long idModule) {
        Etudiant e = em.find(Etudiant.class, cin);
        Module m = em.find(Module.class, idModule);
        if (e == null) {
            throw new RuntimeException("Étudiant introuvable");
        }
        if (m == null) {
            throw new RuntimeException("Module introuvable");
        }
        //i is just an alias for Inscription
        //Yes exactly ! :cin is the same as ?
        Long nb = em.createQuery(
                        "SELECT COUNT(i) FROM Inscription i WHERE i.etudiant.cin = :cin AND i.module.id = :idModule",
                        Long.class)
                .setParameter("cin", cin)
                .setParameter("idModule", idModule)
                .getSingleResult();
        if (nb > 0) {
            throw new RuntimeException("Double inscription interdite");
        }
        Inscription ins = new Inscription();
        ins.setEtudiant(e);
        ins.setModule(m);
        ins.setDateInscription(LocalDate.now());
        ins.setNote(null);
        em.persist(ins);
    }
    public List<Inscription> listerInscriptions() {
        return em.createQuery("SELECT i FROM Inscription i ORDER BY i.dateInscription DESC", Inscription.class)
                .getResultList();
    }
    public List<Inscription> listerParEtudiant(String cin) {
        return em.createQuery("SELECT i FROM Inscription i WHERE i.etudiant.cin = :cin ORDER BY i.dateInscription DESC",
                        Inscription.class)
                .setParameter("cin", cin)
                .getResultList();
    }
    public List<Inscription> listerParModule(Long idModule) {
        return em.createQuery("SELECT i FROM Inscription i WHERE i.module.id = :idModule ORDER BY i.dateInscription DESC",
                        Inscription.class)
                .setParameter("idModule", idModule)
                .getResultList();
    }
}