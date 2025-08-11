void main() {
  //Bloque de código necesario en dart

  /*
  // Data Types 
  String productName = "CellPhone";
  double productPrice = 50.000;
  int stock = 20;
  bool availability = true;

  print("Name: $productName\n Price: $productPrice\n Stock: $stock\n Availability: $availability\n"); */

  // -------------------------------------------------------------------------------------------------------------------
  /*
  // Lists -> Colección ordenada de objetos.
  // Crate a new list 
  List<String> series = [
    "Arcane",
    "Super Girl",
    "Bojack Horseman",
    "idk",
    "Élite",
  ];
  print(series);

  // Add other serie
  series.add("Common Side Effects");
  print(series);

  //Remove a serie
  series.remove("idk");
  print(series);

  // Update a Serie
  series[2] = "The Last of Us";
  print(series);

  //Read a Serie
  print(series[0]);*/

  // -------------------------------------------------------------------------------------------------------------------
  /*
  // Sets - Los valores no se repiten ni son ordenados

  Set<String> students = {"Carlos", "Ana", "Luis"};
  print(students);

  // add another name
  students.add("Sofía");
  print(students);

  // add already exists name
  students.add("Ana");
  print(students);

  //Remove a student
  students.remove("Luis");
  print(students);

  //Verify the existence of the student

  print(students.contains("Carlos"));*/

  // -------------------------------------------------------------------------------------------------------------------

  // Map  Colección de pares clave-valor, donde cada clave es única
  //Create a Map
  Map<String, int> scores = {"Carlos": 150, "Ana": 200, "Sofía": 180};
  print(scores);

  //add another player
  scores["Luis"] = 120;
  print(scores);

  //Update Ana's Score
  scores["Ana"] = 220;
  print(scores);

  //Delete a player
  scores.remove("Sofía");
  print(scores);

  //Show the Carlos's Score
  print(scores["Carlos"]);

}
