/*
* فكرة المشروع (التاسك)

📄 Documentation – Hospital Appointment System (OOP)
🎯 فكرة المشروع
نظام بسيط لإدارة مواعيد المستشفى:
عندنا Doctor و Patient (اللي اتنين أشخاص).
ممكن نحدد Appointment بينهم في وقت معين.
* */
import 'model/person_model.dart';
import 'core/enums.dart';
import 'model/patient.dart';
import 'model/doctor.dart';
import 'service/doctor_factory.dart';
import 'service/appointment.dart';
import 'service/appointment_impl.dart';
import 'model/reservation.dart';
void main() {
  Patient patientAli = Patient(
    id: "100",
    name: "ALI",
    age: 22,
    sectionType: SectionType.children,
  );
  Patient patientMohamed = Patient(
    id: "101",
    name: "Mohamed",
    age: 22,
    sectionType: SectionType.internal,
  );
  Patient patientAbdalla = Patient(
    id: "102",
    name: "Abdalla",
    age: 22,
    sectionType: SectionType.teeth,
  );

  Doctor doctorChild=SectionsDoctorTypeFactory.getDoctorBySection(SectionType.children);
  Doctor doctorInternal=SectionsDoctorTypeFactory.getDoctorBySection(SectionType.internal);
  Doctor doctorTeeth=SectionsDoctorTypeFactory.getDoctorBySection(SectionType.teeth);

  Appointment appointment = AppointmentImpl.getInstance();
  ReservationsModel reservationsAliModel = ReservationsModel(
    patient: patientAli,
    doctor: doctorChild
  );
  ReservationsModel reservationsMohamedModel = ReservationsModel(
    patient: patientAbdalla,
    doctor: doctorInternal
  );
  ReservationsModel reservationsAbdallaModel = ReservationsModel(
    patient: patientAbdalla,
    doctor:doctorTeeth
  );
  appointment.reservationsPatient(reservationsModel: reservationsAliModel);
  appointment.reservationsPatient(reservationsModel: reservationsMohamedModel);
  appointment.reservationsPatient(reservationsModel: reservationsAbdallaModel);



 print(appointment.getReservationModelDay(DoctorDay.saturday).length);
}
