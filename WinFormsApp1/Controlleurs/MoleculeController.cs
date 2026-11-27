using System.Collections.Generic;
using MySql.Data.MySqlClient;
using WinFormsApp1.Modele;
using WinFormsApp1.Ordonnances.DataAccess;

namespace WinFormsApp1.Controlleurs
{
    public class MoleculeController
    {
        public List<Molecule> ObtenirMoleculesParMedicament(int codeMedicament)
        {
            List<Molecule> molecules = new List<Molecule>();
            string sql = @"SELECT m.codeMolecule, m.nom
                           FROM MOLECULE m
                           JOIN COMPOSER c ON c.codeMolecule = m.codeMolecule
                           WHERE c.codeMedicament = @codeMedicament
                           ORDER BY m.nom";
            using (MySqlConnection cnx = DbConnexion.Ouvrir())
            using (MySqlCommand cmd = new MySqlCommand(sql, cnx))
            {
                cmd.Parameters.AddWithValue("@codeMedicament", codeMedicament);
                using (MySqlDataReader lecteur = cmd.ExecuteReader())
                {
                    while (lecteur.Read())
                    {
                        int id = lecteur.GetInt32("codeMolecule");
                        string nom = lecteur.GetString("nom");
                        molecules.Add(new Molecule(id, nom));
                    }
                }
            }
            return molecules;
        }
    }
}
