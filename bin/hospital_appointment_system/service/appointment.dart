import '../model/reservation.dart';
import '../core/enums.dart';
abstract class Appointment {
  bool reservationsPatient({required ReservationsModel reservationsModel});
  bool updateReservationsPatient({
    required ReservationsModel reservationsModel,
  });
  bool deleteReservationsPatient({required personId});
  List<ReservationsModel> getReservationModelDay(DoctorDay day);
}