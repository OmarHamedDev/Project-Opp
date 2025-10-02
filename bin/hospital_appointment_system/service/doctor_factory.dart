import '../model/person_model.dart';
import '../core/enums.dart';
import '../model/doctor.dart';

class SectionsDoctorTypeFactory {
  static Doctor getDoctorBySection(SectionType section) {
    switch (section) {
      case SectionType.children:
        return Doctor(
          id: "1",
          name: "Omar Makram",
          age: 23,
          sectionType: SectionType.children,
          availableDays: [DoctorDay.monday, DoctorDay.saturday],
        );
      case SectionType.internal:
        return Doctor(
          id: "2",
          name: "Makram",
          age: 23,
          sectionType: SectionType.internal,
          availableDays: [DoctorDay.wednesday, DoctorDay.friday],
        );
      case SectionType.teeth:
        return Doctor(
          id: "3",
          name: "Aya Hamed",
          age: 23,
          sectionType: SectionType.teeth,
          availableDays: [DoctorDay.saturday, DoctorDay.thursday],
        );
    }
  }
}
