import 'package:flutter_bloc/flutter_bloc.dart';

abstract class CreateProductState {}

class CreateInitialState  extends CreateProductState {}

class CreateLoadingState  extends CreateProductState {}

class CreateSuccessState  extends CreateProductState {}

class CreateErrorState  extends CreateProductState {
  final String message;

  CreateErrorState({required this.message});

}
// Cubit


class CreateProductCubit extends Cubit<CreateProductState> {
  final RepoProduct repoProduct;

  CreateProductCubit(this.repoProduct) : super(CartInitialState());

  Future<void> addToCart( /*model*/ ) async {
    emit(CreateInitialState());

    try {
      await repoProduct.//createToCart( /*model*/ );
      emit(CreateSuccessState());
    } catch (e) {
      emit(CreateErrorState( message: e.toString()));
    }
  }
}
