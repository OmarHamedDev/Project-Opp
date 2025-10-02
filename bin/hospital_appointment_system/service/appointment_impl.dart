import '../model/reservation.dart';
import 'appointment.dart';
import '../core/enums.dart';
class AppointmentImpl implements Appointment {
  AppointmentImpl._();
  static AppointmentImpl? _instance;
  static AppointmentImpl getInstance() {
    return _instance ??= AppointmentImpl._();
  }

  final List<ReservationsModel> _reservationsModels = [];
  List<ReservationsModel> get reservationsModels => _reservationsModels;

  @override
  bool deleteReservationsPatient({required personId}) {
    // TODO: implement deleteReservationsPatient
    throw UnimplementedError();
  }

  @override
  bool reservationsPatient({required ReservationsModel reservationsModel}) {
    try {
      _reservationsModels.add(reservationsModel);
      return true;
    } catch (e) {
      throw ArgumentError("Valid Add  Reservations $e");
    }
  }

  @override
  bool updateReservationsPatient({
    required ReservationsModel reservationsModel,
  }) {
    try {
      int indexWhere = _reservationsModels.indexWhere(
            (element) => element.patient.id == reservationsModel.patient.id,
      );
      indexWhere != -1
          ? _reservationsModels[indexWhere] = reservationsModel
          : reservationsPatient(reservationsModel: reservationsModel);
      return true;
    } catch (e) {
      throw ArgumentError("Valid  update  Reservations $e");
    }
  }

  @override
  List<ReservationsModel> getReservationModelDay(DoctorDay doctorDay) {
    return _reservationsModels
        .where(
          (element) =>
          element.doctor.availableDays.contains(doctorDay),
    )
        .toList();
  }
}
