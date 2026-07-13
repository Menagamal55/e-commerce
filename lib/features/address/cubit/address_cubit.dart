
import 'package:dio/dio.dart';
import 'package:ecommerce/features/address/cubit/address_state.dart';
import 'package:ecommerce/features/services/address_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressCubit extends Cubit<AddressState> {
  AddressCubit(this.addressServices)
      : super(AddressInitialState());

  final AddressServices addressServices;

  Future<void> getAddresses() async {
    emit(AddressLoadingState());

    try {
      final addresses = await addressServices.getAddresses();

      emit(AddressSuccessfulState(addresses));
    } on DioException catch (e) {
      emit(
        AddressFailureState(
          e.message ?? "Something went wrong",
        ),
      );
    } catch (e) {
      emit(
        AddressFailureState(e.toString()),
      );
    }
  }
}