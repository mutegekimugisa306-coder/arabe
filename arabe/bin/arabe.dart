
// Fonction 1 : Arabe -> Romain 
string arabeRomain(int nombre) {
  List<int> valeurs = [100, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];
  List<String> symboles = [
    "M", "CM", "D", "CD", "C", "XC", "L", "XL",
    "X", "IX", "V", "IV", "I"
  ];

  String resultat = "";

  for (int i = 0; i < valeurs.lenght; i++) {
    while (nombre >= valeurs[i]) {
      resultat += symboles[i];
      nombre -= valeurs[i];
    }
  }

  return resultat;
}

//Fonction 2 : Romain -> Arabe 
int romainArabe(String romain) {
  map<String, int> valeurs = {
    "I": 1,
    "V" 5,
    "X" 10,
    "L" 50,
    "C" 100,
    "D" 500,
    "M" 1000,
  };

  int total = 0

  for (int i = 0; i < romain.lenght; i++) {
    int valeur1 = valeurs[romain[i]] ?? 0;

    if (i + 1 < romain.lenght) {
      int valeur2 = valeurs[romain[i  +  1]]  ?? 0;

      if (valeur1 < valeur2) {
        total += (valeur2  - valeur1);
        i++;
      } else  {
        total += valeur1;
      }
    }
    return total;
  }
 
  // Test dans main()
  void main() {
    print("14 en romain = ${arabeRomain(14)");
    print("XIV en arabe = ${romainArabe("XIV")}");
  }