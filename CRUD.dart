import 'dart:io';

void main() {
  int op;
  Map<String, String> contactList = {};

  do {
    print("--- Menú de Contactos ---");
    print("1. Añadir un contacto");
    print("2. Ver todos los contactos");
    print("3. Editar un contacto");
    print("4. Eliminar un contacto");
    print("5. Salir del programa");
    print("-------------------------");
    stdout.write("Seleccione una opción: ");

    String? input = stdin.readLineSync();
    op = int.tryParse(input ?? '0') ?? 0;

    switch (op) {
      case 1:
        stdout.write("Ingrese el nombre del contacto: ");
        String? contactName = stdin.readLineSync();
        stdout.write("Ingrese el número del contacto: ");
        String? contactNumber = stdin.readLineSync();

        if (contactName != null && contactNumber != null && contactName.isNotEmpty && contactNumber.isNotEmpty) {
          addContact(contactList, contactName, contactNumber);
          print("Contacto '$contactName' agregado.\n");
        } else {
          print("Error: El nombre o el número no pueden estar vacíos.\n");
        }
        break;

      case 2:
        print("--- Lista de Contactos ---");
        if (contactList.isEmpty) {
          print("No hay contactos en la lista.");
        } else {
          contactList.forEach((key, value) {
            print("Nombre: $key, Teléfono: $value");
          });
        }
        print("-------------------------\n");
        break;

      case 3:
        stdout.write("Ingrese el nombre del contacto a editar: ");
        String? nameToEdit = stdin.readLineSync();

        
        if (nameToEdit != null && contactList.containsKey(nameToEdit)) {
          stdout.write("Ingrese el nuevo número de teléfono para $nameToEdit: ");
          String? newNumber = stdin.readLineSync();

          if (newNumber != null && newNumber.isNotEmpty) {
            
            editContact(contactList, nameToEdit, newNumber);
            print("Contacto '$nameToEdit' actualizado correctamente.\n");
          } else {
            print("Error: El número de teléfono no puede estar vacío.\n");
          }
        } else {
          print("Error: El contacto '$nameToEdit' no existe.\n");
        }
        break;

      case 4:
        stdout.write("Ingrese el nombre del contacto a eliminar: ");
        String? nameToRemove = stdin.readLineSync();

        
        if (nameToRemove != null && contactList.containsKey(nameToRemove)) {
          
          deleteContact(contactList, nameToRemove);
          print("Contacto '$nameToRemove' eliminado correctamente.\n");
        } else {
          print("Error: El contacto '$nameToRemove' no existe.\n");
        }
        break;

      case 5:
        print("Saliendo del programa...");
        break;

      default:
        print("Opción inválida. Intente de nuevo.\n");
        break;
    }
  } while (op != 5);
}

// Funciones para el CRUD
void addContact(Map<String, String> contacts, String name, String cellPhone) {
  contacts[name] = cellPhone;
}

void editContact(Map<String, String> contacts, String name, String newNumber) {
  contacts[name] = newNumber;
}

void deleteContact(Map<String, String> contacts, String name) {
  contacts.remove(name);
}