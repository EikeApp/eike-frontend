import 'package:drift_flutter/drift_flutter.dart';
import 'package:eike_app/data_database/eike_database.dart';
import 'package:path_provider/path_provider.dart';

import '../../domain/repositories/eike_database_provider_repository.dart';

class const EikeDatabaseProviderRepositoryImpl()
    implements EikeDatabaseProviderRepository {
  static const _databaseName = 'eike';

  @override
  Future<EikeDatabase> getDatabaseInstance() async {
    return EikeDatabase(
      driftDatabase(
        name: _databaseName,
        native: const DriftNativeOptions(
          databaseDirectory: getApplicationSupportDirectory,
        ),
      ),
    );
  }
}
