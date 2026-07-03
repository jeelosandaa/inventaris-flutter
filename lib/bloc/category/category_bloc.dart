import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/category_model.dart';
import '../../repositories/category_repository.dart';

// ─── Events ───────────────────────────────────────────────────────
abstract class CategoryEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CategoryLoadAll extends CategoryEvent {}

class CategoryCreate extends CategoryEvent {
  final String name;
  final String? description;
  CategoryCreate({required this.name, this.description});
}

class CategoryUpdate extends CategoryEvent {
  final int id;
  final String name;
  final String? description;
  CategoryUpdate({required this.id, required this.name, this.description});
}

class CategoryDelete extends CategoryEvent {
  final int id;
  CategoryDelete(this.id);
}

// ─── States ───────────────────────────────────────────────────────
abstract class CategoryState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CategoryInitial extends CategoryState {}

class CategoryLoading extends CategoryState {}

class CategoryLoaded extends CategoryState {
  final List<CategoryModel> categories;
  CategoryLoaded(this.categories);

  @override
  List<Object?> get props => [categories];
}

class CategorySuccess extends CategoryState {
  final String message;
  CategorySuccess(this.message);
}

class CategoryError extends CategoryState {
  final String message;
  CategoryError(this.message);
}

// ─── BLoC ─────────────────────────────────────────────────────────
class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryRepository _repository;

  CategoryBloc(this._repository) : super(CategoryInitial()) {
    on<CategoryLoadAll>(_onLoadAll);
    on<CategoryCreate>(_onCreate);
    on<CategoryUpdate>(_onUpdate);
    on<CategoryDelete>(_onDelete);
  }

  Future<void> _onLoadAll(CategoryLoadAll event, Emitter<CategoryState> emit) async {
    emit(CategoryLoading());
    try {
      final categories = await _repository.getAll();
      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryError('Gagal memuat kategori'));
    }
  }

  Future<void> _onCreate(CategoryCreate event, Emitter<CategoryState> emit) async {
    emit(CategoryLoading());
    try {
      await _repository.create(name: event.name, description: event.description);
      final categories = await _repository.getAll();
      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryError('Gagal menambahkan kategori'));
    }
  }

  Future<void> _onUpdate(CategoryUpdate event, Emitter<CategoryState> emit) async {
    emit(CategoryLoading());
    try {
      await _repository.update(
        id: event.id,
        name: event.name,
        description: event.description,
      );
      final categories = await _repository.getAll();
      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryError('Gagal memperbarui kategori'));
    }
  }

  Future<void> _onDelete(CategoryDelete event, Emitter<CategoryState> emit) async {
    emit(CategoryLoading());
    try {
      await _repository.delete(event.id);
      final categories = await _repository.getAll();
      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryError('Gagal menghapus kategori'));
    }
  }
}
