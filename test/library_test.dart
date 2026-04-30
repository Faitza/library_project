import 'package:test/test.dart';
import 'package:library_project/library.dart';

void main() {
  group('Library Tests', () {
    test('Constructeur principal devrait créer une bibliothèque avec des valeurs', () {
      var lib = Library('Test', ['Livre 1', 'Livre 2'], 5);
      expect(lib.name, 'Test');
      expect(lib.books.length, 2);
      expect(lib.maxCapacity, 5);
    });

    test('Constructeur empty devrait créer une bibliothèque vide', () {
      var lib = Library.empty();
      expect(lib.name, '');
      expect(lib.books.isEmpty, true);
      expect(lib.maxCapacity, 10);
    });

    test('isFull devrait retourner true quand la bibliothèque est pleine', () {
      var lib = Library('Test', ['Livre 1', 'Livre 2'], 2);
      expect(lib.isFull, true);
    });

    test('addBook devrait ajouter un livre avec succès', () {
      var lib = Library.empty();
      lib.addBook('1984');
      expect(lib.books.length, 1);
      expect(lib.books.contains('1984'), true);
    });

    test('addBook devrait lancer une exception si la bibliothèque est pleine', () {
      var lib = Library('Test', ['Livre 1'], 1);
      expect(() => lib.addBook('Livre 2'), throwsStateError);
    });

    test('removeBook devrait supprimer un livre et retourner true', () {
      var lib = Library('Test', ['Livre 1', 'Livre 2'], 5);
      var result = lib.removeBook('Livre 1');
      expect(result, true);
      expect(lib.books.length, 1);
      expect(lib.books.contains('Livre 1'), false);
    });

    test('removeBook devrait retourner false si le livre n\'existe pas', () {
      var lib = Library('Test', ['Livre 1'], 5);
      var result = lib.removeBook('Livre Inexistant');
      expect(result, false);
    });

    test('Setter maxCapacity devrait mettre à jour la capacité', () {
      var lib = Library.empty();
      lib.maxCapacity = 20;
      expect(lib.maxCapacity, 20);
    });

    test('Setter maxCapacity devrait lancer une exception pour une capacité négative', () {
      var lib = Library.empty();
      expect(() => lib.maxCapacity = -5, throwsArgumentError);
    });
  });
}