import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure();

  String? get message => null;

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure({this.errorMessage});

  final String? errorMessage;

  @override
  String? get message => errorMessage;

  @override
  List<Object?> get props => [errorMessage];
}

