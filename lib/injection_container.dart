import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'features/card_customization/data/datasources/card_customization_local_datasource.dart';
import 'features/card_customization/data/datasources/card_customization_remote_datasource.dart';
import 'features/card_customization/data/repositories/card_customization_repository_impl.dart';
import 'features/card_customization/domain/repositories/card_customization_repository.dart';
import 'features/card_customization/domain/usecases/get_predefined_images_usecase.dart';
import 'features/card_customization/domain/usecases/get_random_predefined_image_usecase.dart';
import 'features/card_customization/domain/usecases/pick_image_usecase.dart';
import 'features/card_customization/domain/usecases/save_card_customization_usecase.dart';
import 'features/card_customization/presentation/bloc/card_customization_bloc.dart';

class InjectionContainer {
  static final InjectionContainer _instance = InjectionContainer._internal();
  factory InjectionContainer() => _instance;
  InjectionContainer._internal();

  // External dependencies
  late final Dio _dio;
  late final ImagePicker _imagePicker;

  // Data sources
  late final CardCustomizationLocalDataSource _localDataSource;
  late final CardCustomizationRemoteDataSource _remoteDataSource;

  // Repository
  late final CardCustomizationRepository _repository;

  // Use cases
  late final GetPredefinedImagesUsecase _getPredefinedImagesUsecase;
  late final GetRandomPredefinedImageUsecase _getRandomPredefinedImageUsecase;
  late final PickImageUsecase _pickImageUsecase;
  late final SaveCardCustomizationUsecase _saveCardCustomizationUsecase;

  void init() {
    // External dependencies
    _dio = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
    ));
    _imagePicker = ImagePicker();

    // Data sources
    _localDataSource = CardCustomizationLocalDataSourceImpl(
      imagePicker: _imagePicker,
    );
    _remoteDataSource = CardCustomizationRemoteDataSourceImpl(
      dio: _dio,
    );

    // Repository
    _repository = CardCustomizationRepositoryImpl(
      localDataSource: _localDataSource,
      remoteDataSource: _remoteDataSource,
    );

    // Use cases
    _getPredefinedImagesUsecase = GetPredefinedImagesUsecase(_repository);
    _getRandomPredefinedImageUsecase = GetRandomPredefinedImageUsecase(_repository);
    _pickImageUsecase = PickImageUsecase(_repository);
    _saveCardCustomizationUsecase = SaveCardCustomizationUsecase(_repository);
  }

  CardCustomizationBloc createCardCustomizationBloc() {
    return CardCustomizationBloc(
      getPredefinedImagesUsecase: _getPredefinedImagesUsecase,
      getRandomPredefinedImageUsecase: _getRandomPredefinedImageUsecase,
      pickImageUsecase: _pickImageUsecase,
      saveCardCustomizationUsecase: _saveCardCustomizationUsecase,
    );
  }

  // Getters for testing purposes
  Dio get dio => _dio;
  ImagePicker get imagePicker => _imagePicker;
  CardCustomizationRepository get repository => _repository;
} 