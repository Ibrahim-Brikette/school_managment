package org.example.tp3_al_ntiers_ejb_jpa.entity;
import jakarta.persistence.*;

import java.time.LocalDate;
@Entity
@Table(name = "inscription")
public class Inscription {


        @Id
        @GeneratedValue(strategy = GenerationType.IDENTITY)
        private Long id;
        @ManyToOne
        @JoinColumn(name = "cin_etudiant")
        private Etudiant etudiant;
        @ManyToOne
        @JoinColumn(name = "id_module")
        private Module module;
        //org.hibernate.exception.GenericJDBCException: could not execute statement [Field 'date_inscription'
        // doesn't have a default value]
        // [insert into inscription (dateInscription,cin_etudiant,id_module,note) values (?,?,?,?)]
        //        Dans ta table SQL :
        //
        //    date_inscription DATE NOT NULL
        //
        //    Mais dans ton Entity :
        //
        //    private LocalDate dateInscription;
        //
        //👉 Hibernate génère :
        //
        //    insert into inscription (dateInscription, ...)
        //
        //❌ MAIS ta colonne en DB s’appelle :
        //
        //    date_inscription
        @Column(name = "date_inscription")
        private LocalDate dateInscription;
        private Double note;
        public Inscription() {
        }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Etudiant getEtudiant() {
        return etudiant;
    }

    public void setEtudiant(Etudiant etudiant) {
        this.etudiant = etudiant;
    }

    public Module getModule() {
        return module;
    }

    public void setModule(Module module) {
        this.module = module;
    }

    public LocalDate getDateInscription() {
        return dateInscription;
    }

    public void setDateInscription(LocalDate dateInscription) {
        this.dateInscription = dateInscription;
    }

    public Double getNote() {
        return note;
    }

    public void setNote(Double note) {
        this.note = note;
    }
}
