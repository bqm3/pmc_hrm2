import 'package:salesoft_hrm/API/provider/xetduyet_detail/deNghiCC_detail_provider.dart';
import 'package:salesoft_hrm/model/XetDuyetDetail/dangKyNghi_detail_model.dart';

abstract class IDangKyNghidtRepository {
  Future<List<DangKyNghiDetail>?> getDangKyNghidt({required int id});
}

class DangKyNghidtRepository implements IDangKyNghidtRepository {
  final IDeNghiCCdtProvider provider;

  DangKyNghidtRepository({required this.provider});

  @override
  Future<List<DangKyNghiDetail>?> getDangKyNghidt({required int id}) async {
    try {
      final response = await provider.getDeNghiCCdt(id: id);
      print("Raw API Response: $response");

      if (response == null) {
        throw Exception('Response is null');
      }

      if (response is List) {
        return DangKyNghiDetail.fromJsonList(response);
      } else {
        throw Exception('Invalid response format');
      }
    } catch (e) {
      print('Error during API call: $e');
      rethrow;
    }
  }
}
