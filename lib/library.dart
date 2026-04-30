//simple classe library 

class Library {

  String _name;
  List<String> _books;
  int _maxCapacity;

//Constructeur principal
//[Library] : le nom de la bibliothèque, la liste des livres et la capacité maximale
//Initialise les propriétés privées avec les valeurs fournies lors de la création d'une instance de la classe Library
  Library(this._name, this._books, this._maxCapacity);

//Constructeur nommé pour créer une bibliothèque vide
//Initialise le nom à une chaîne vide, la liste des livres à une liste vide et la capacité maximale à 10
//Utilisation : Library.empty() pour créer une bibliothèque vide
  Library.empty() 
   : _name = "",
    _books = [],
    _maxCapacity = 10;
  
//Getters pour accéder aux propriétés privées
//[name] : le nom de la bibliothèque
//[books] : la liste des livres de la bibliothèque (renvoie une liste non mod
String get name => _name;
List<String> get books => List.unmodifiable(_books) ;
int get maxCapacity => _maxCapacity;

//Getter pour vérifier si la bibliothèque est pleine
//Retourne true si le nombre de livres est supérieur ou égal à la capacité maximale, sinon retourne false
bool get isFull => _books.length >= _maxCapacity;

//Setter pour maxCapacity avec validation
//[newCapacity] doit être supérieur ou égal a 0
//Si [newCapacity] est inférieur à 0, une exception ArgumentError est levée
set maxCapacity(int newCapacity){
  if (newCapacity >= 0) {
    _maxCapacity = newCapacity;
  }
  else {
    throw ArgumentError("La capacité maximale doit être supérieure ou égale à 0.");
  }
}

//Méthode pour ajouter un livre à la bibliothèque
// [book] doit être une chaîne de caractères non vide et la bibliothèque ne doit pas être pleine
// Si la bibliothèque est pleine, une exception StateError est levée
// Si le titre du livre est vide, une exception ArgumentError est levée
// Si les conditions sont respectées, le livre est ajouté à la liste des livres
// [book] : le titre du livre à ajouter
 void addBook(String book) {
  if (isFull) {
    throw StateError("La bibliothèque est pleine. Impossible d'ajouter un livre.");
  }
  if (book.trim().isEmpty) {
    throw ArgumentError("Le titre du livre ne peut pas être vide.");
  }
  _books.add(book);
}


//Méthode pour supprimer un livre de la bibliothèque
// [book] : le titre du livre à supprimer
// Si le livre est trouvé dans la liste des livres, il est supprimé et la méthode
// retourne true. Sinon, la méthode retourne false
bool removeBook(String book) {
  int index = _books.indexOf(book);
  if (index != -1) {
    _books.removeAt(index);
    return true;
  }
  return false;
}

//Méthode pour lister les livres de la bibliothèque
// Si la bibliothèque est vide, un message indiquant que la bibliothèque est vide est affiché
// Sinon, la liste des livres est affichée avec le nombre de livres et la capacité maximale
// Affiche les livres présents dans la bibliothèque
// Si la bibliothèque est vide, affiche un message indiquant que la bibliothèque est vide
// Si la bibliothèque contient des livres, affiche la liste des livres avec leur index
void listBooks() {
  if (_books.isEmpty) {
    print('La bibliothèque "$_name" est vide.');
  } else {
    print('Livres dans "$_name" (${_books.length}/$_maxCapacity):');
    for (int i = 0; i < _books.length; i++) {
      print('${i + 1}. ${_books[i]}');
    }
  }
}





@override
String toString() {
  return 'Library(name: $_name, books: ${_books.length}, maxCapacity: $_maxCapacity, isFull: $isFull)';
}

}