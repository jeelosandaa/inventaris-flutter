import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/product_model.dart';
import '../../repositories/product_repository.dart';

// ─── Events ───────────────────────────────────────────────────────
abstract class ProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProductLoadAll extends ProductEvent {
  final int? categoryId;
  final String? search;
  ProductLoadAll({this.categoryId, this.search});
}

class ProductCreate extends ProductEvent {
  final String name;
  final String? description;
  final double price;
  final int stock;
  final String unit;
  final int categoryId;
  ProductCreate({
    required this.name,
    this.description,
    required this.price,
    required this.stock,
    required this.unit,
    required this.categoryId,
  });
}

class ProductUpdate extends ProductEvent {
  final int id;
  final String name;
  final String? description;
  final double price;
  final int stock;
  final String unit;
  final int categoryId;
  ProductUpdate({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    required this.stock,
    required this.unit,
    required this.categoryId,
  });
}

class ProductDelete extends ProductEvent {
  final int id;
  ProductDelete(this.id);
}

// ─── States ───────────────────────────────────────────────────────
abstract class ProductState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<ProductModel> products;
  ProductLoaded(this.products);

  @override
  List<Object?> get props => [products];
}

class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}

// ─── BLoC ─────────────────────────────────────────────────────────
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository _repository;

  ProductBloc(this._repository) : super(ProductInitial()) {
    on<ProductLoadAll>(_onLoadAll);
    on<ProductCreate>(_onCreate);
    on<ProductUpdate>(_onUpdate);
    on<ProductDelete>(_onDelete);
  }

  Future<void> _onLoadAll(ProductLoadAll event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    try {
      final products = await _repository.getAll(
        categoryId: event.categoryId,
        search: event.search,
      );
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError('Gagal memuat produk'));
    }
  }

  Future<void> _onCreate(ProductCreate event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    try {
      await _repository.create(
        name: event.name,
        description: event.description,
        price: event.price,
        stock: event.stock,
        unit: event.unit,
        categoryId: event.categoryId,
      );
      final products = await _repository.getAll();
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError('Gagal menambahkan produk'));
    }
  }

  Future<void> _onUpdate(ProductUpdate event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    try {
      await _repository.update(
        id: event.id,
        name: event.name,
        description: event.description,
        price: event.price,
        stock: event.stock,
        unit: event.unit,
        categoryId: event.categoryId,
      );
      final products = await _repository.getAll();
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError('Gagal memperbarui produk'));
    }
  }

  Future<void> _onDelete(ProductDelete event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    try {
      await _repository.delete(event.id);
      final products = await _repository.getAll();
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError('Gagal menghapus produk'));
    }
  }
}
