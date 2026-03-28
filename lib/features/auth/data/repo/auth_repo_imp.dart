import 'package:dartz/dartz.dart';

import 'package:dio/dio.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/services/database_service.dart';
import '../../../../core/services/token_storage.dart';
import '../../../../core/utils/backend_endpoints.dart';
import '../../domain/repo/auth_repo.dart';

class AuthRepoImp implements AuthRepo {
  final DatabaseService databaseService;

  AuthRepoImp({required this.databaseService});
  @override
  Future<Either<Failure, void>> signIn(String email, String password) async {
    try {
      final data = await databaseService.addData(
        endpoint: BackendEndPoint.signIn,
        data: {"email": email, "password": password},
      );
      await TokenStorage().saveAccess(data["data"]["token"]);
      return Right(null);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signUp(
    String name,
    String phoneNumber,
    String email,
    String password,
    String passwordConfirmation,
  ) async {
    try {
      await databaseService.addData(
        endpoint: BackendEndPoint.signUp,
        data: {
          "name": name,
          "phone": phoneNumber,
          "email": email,
          "password": password,
          "password_confirmation": passwordConfirmation,
        },
      );
      return Right(null);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await databaseService.getData(endpoint: BackendEndPoint.signOut);
      await TokenStorage().clear();
      return Right(null);
    } catch (e) {
      try {
        await TokenStorage().clear();
        return Right(null);
      } catch (e) {
        return Left(ServerFailure(errMessage: e.toString()));
      }
    }
  }
}
