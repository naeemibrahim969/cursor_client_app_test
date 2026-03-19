import 'package:dartz/dartz.dart';

import '../error/failures.dart';

abstract class UseCase<Output, Params> {
  const UseCase();

  Future<Either<Failure, Output>> call(Params params);
}

class NoParams {
  const NoParams();
}

