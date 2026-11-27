namespace WinFormsApp1.Modele
{
    public class Molecule
    {
        public int Id { get; set; }
        public string Nom { get; set; }
        //On choisi et force l'affichage de Nom
        public override string ToString()
        {
            return Nom;
        }
        public Molecule(int id, string nom)
        {
            Id = id;
            Nom = nom;
        }
    }
}
