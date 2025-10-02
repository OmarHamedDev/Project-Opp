import 'person_model.dart';
import '../core/enums.dart';
class Patient extends PersonModel {
  final SectionType sectionType;
  Patient({
    required super.id,
    required super.name,
    required super.age,
    required this.sectionType,
  });

  @override
  void viewDetails() {
    super.viewDetails();
    print("Patient Section: ${sectionType.name}");
  }
}
