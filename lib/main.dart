import 'package:library_project/library.dart';

void main() {
  print('=== Démonstration de la classe Library ===\n');
  
  // Création d'une bibliothèque vide
  var myLibrary = Library.empty();
  print('Bibliothèque créée : $myLibrary\n');
  
  // Ajout de livres
  print('Ajout de livres...');
  myLibrary.addBook('Le Petit Prince');
  myLibrary.addBook('To Kill a Mockingbird');
  myLibrary.addBook('Les Misérables');
  myLibrary.listBooks();
  print('');
  
  // Test de la capacité
  print('Test de la capacité :');
  print('La bibliothèque est-elle pleine ? ${myLibrary.isFull}\n');
  
  // Suppression d'un livre
  print('Suppression du livre "To Kill a Mockingbird"...');
  myLibrary.removeBook('To Kill a Mockingbird');
  myLibrary.listBooks();
  print('');
  
  // Modification de la capacité
  print('Modification de la capacité maximale...');
  myLibrary.maxCapacity = 5;
  print('Nouvelle capacité : ${myLibrary.maxCapacity}\n');
  
  // Ajout de plus de livres
  myLibrary.addBook('Crime et Châtiment');
  myLibrary.addBook('Guerre et Paix');
  myLibrary.listBooks();
  print('');
  
  // Tentative d'ajout au-delà de la capacité
  print('Test de la limite de capacité :');
  var smallLib = Library('Mini Biblio', ['Livre 1', 'Livre 2'], 2);
  print(smallLib);
  try {
    smallLib.addBook('Livre 3');
  } catch (e) {
    print('Erreur attendue : $e');
  }
}