package beans;

import java.io.Serializable;

public class Utilisateur implements Serializable {
    private String nom;
    private String prenom;
    private int age;

    public Utilisateur() {
    }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getPrenom() { return prenom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }

    public int getAge() { return age; }
    public void setAge(int age) { this.age = age; }
}