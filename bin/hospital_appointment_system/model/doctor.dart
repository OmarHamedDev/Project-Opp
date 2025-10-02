import 'person_model.dart';
import  '../core/enums.dart';
class Doctor extends PersonModel {
  final SectionType sectionType;
  final List<DoctorDay> availableDays;
  Doctor({
    required super.id,
    required super.name,
    required super.age,
    required this.sectionType,
    required this.availableDays,
  });

  @override
  void viewDetails() {
    super.viewDetails();
    print("Doctor Section: ${sectionType.name}, Days: ${availableDays.join(', ')}");
  }
}
