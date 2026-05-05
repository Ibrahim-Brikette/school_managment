package org.example.tp3_al_ntiers_ejb_jpa.service;
import org.example.tp3_al_ntiers_ejb_jpa.entity.Etudiant;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class EtudiantService {
    @PersistenceContext(unitName = "tp3PU")
    private EntityManager em;
    public void ajouterEtudiant(Etudiant e) {
        em.persist(e);
    }
    public void modifierEtudiant(Etudiant e) {
        em.merge(e);
    }
    public void supprimerEtudiant(String cin) {
        Etudiant e = em.find(Etudiant.class, cin);
        if (e != null) {
            em.remove(e);
        }
    }
    public Etudiant chercherParCin(String cin) {
        return em.find(Etudiant.class, cin);
    }
    public List<Etudiant> listerEtudiants() {
        return em.createQuery("SELECT e FROM Etudiant e ORDER BY e.nom, e.prenom", Etudiant.class)
                .getResultList();
    }
    public List<Etudiant> chercherParNom(String nom) {
        return em.createQuery("SELECT e FROM Etudiant e WHERE LOWER(e.nom) LIKE LOWER(:nom)", Etudiant.class)
                .setParameter("nom", "%" + nom + "%")
                .getResultList();
    }
    public List<Etudiant> chercherParClasse(String classe) {
        return em.createQuery("SELECT e FROM Etudiant e WHERE e.classe = :classe", Etudiant.class)
                .setParameter("classe", classe)
                .getResultList();
    }
}