// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'format_database.dart';

// ignore_for_file: type=lint
class $ImageFormatsTable extends ImageFormats
    with TableInfo<$ImageFormatsTable, ImageFormatRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImageFormatsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailsMeta = const VerificationMeta(
    'details',
  );
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconNameMeta = const VerificationMeta(
    'iconName',
  );
  @override
  late final GeneratedColumn<String> iconName = GeneratedColumn<String>(
    'icon_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assetMeta = const VerificationMeta('asset');
  @override
  late final GeneratedColumn<String> asset = GeneratedColumn<String>(
    'asset',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    details,
    iconName,
    asset,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'image_formats';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImageFormatRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('details')) {
      context.handle(
        _detailsMeta,
        details.isAcceptableOrUnknown(data['details']!, _detailsMeta),
      );
    } else if (isInserting) {
      context.missing(_detailsMeta);
    }
    if (data.containsKey('icon_name')) {
      context.handle(
        _iconNameMeta,
        iconName.isAcceptableOrUnknown(data['icon_name']!, _iconNameMeta),
      );
    } else if (isInserting) {
      context.missing(_iconNameMeta);
    }
    if (data.containsKey('asset')) {
      context.handle(
        _assetMeta,
        asset.isAcceptableOrUnknown(data['asset']!, _assetMeta),
      );
    } else if (isInserting) {
      context.missing(_assetMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ImageFormatRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImageFormatRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      details: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details'],
      )!,
      iconName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_name'],
      )!,
      asset: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asset'],
      )!,
    );
  }

  @override
  $ImageFormatsTable createAlias(String alias) {
    return $ImageFormatsTable(attachedDatabase, alias);
  }
}

class ImageFormatRow extends DataClass implements Insertable<ImageFormatRow> {
  final int id;
  final String name;
  final String description;
  final String details;
  final String iconName;
  final String asset;
  const ImageFormatRow({
    required this.id,
    required this.name,
    required this.description,
    required this.details,
    required this.iconName,
    required this.asset,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['details'] = Variable<String>(details);
    map['icon_name'] = Variable<String>(iconName);
    map['asset'] = Variable<String>(asset);
    return map;
  }

  ImageFormatsCompanion toCompanion(bool nullToAbsent) {
    return ImageFormatsCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      details: Value(details),
      iconName: Value(iconName),
      asset: Value(asset),
    );
  }

  factory ImageFormatRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImageFormatRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      details: serializer.fromJson<String>(json['details']),
      iconName: serializer.fromJson<String>(json['iconName']),
      asset: serializer.fromJson<String>(json['asset']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'details': serializer.toJson<String>(details),
      'iconName': serializer.toJson<String>(iconName),
      'asset': serializer.toJson<String>(asset),
    };
  }

  ImageFormatRow copyWith({
    int? id,
    String? name,
    String? description,
    String? details,
    String? iconName,
    String? asset,
  }) => ImageFormatRow(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    details: details ?? this.details,
    iconName: iconName ?? this.iconName,
    asset: asset ?? this.asset,
  );
  ImageFormatRow copyWithCompanion(ImageFormatsCompanion data) {
    return ImageFormatRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      details: data.details.present ? data.details.value : this.details,
      iconName: data.iconName.present ? data.iconName.value : this.iconName,
      asset: data.asset.present ? data.asset.value : this.asset,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImageFormatRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('details: $details, ')
          ..write('iconName: $iconName, ')
          ..write('asset: $asset')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, description, details, iconName, asset);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImageFormatRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.details == this.details &&
          other.iconName == this.iconName &&
          other.asset == this.asset);
}

class ImageFormatsCompanion extends UpdateCompanion<ImageFormatRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> description;
  final Value<String> details;
  final Value<String> iconName;
  final Value<String> asset;
  const ImageFormatsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.details = const Value.absent(),
    this.iconName = const Value.absent(),
    this.asset = const Value.absent(),
  });
  ImageFormatsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String description,
    required String details,
    required String iconName,
    required String asset,
  }) : name = Value(name),
       description = Value(description),
       details = Value(details),
       iconName = Value(iconName),
       asset = Value(asset);
  static Insertable<ImageFormatRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? details,
    Expression<String>? iconName,
    Expression<String>? asset,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (details != null) 'details': details,
      if (iconName != null) 'icon_name': iconName,
      if (asset != null) 'asset': asset,
    });
  }

  ImageFormatsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? description,
    Value<String>? details,
    Value<String>? iconName,
    Value<String>? asset,
  }) {
    return ImageFormatsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      details: details ?? this.details,
      iconName: iconName ?? this.iconName,
      asset: asset ?? this.asset,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (iconName.present) {
      map['icon_name'] = Variable<String>(iconName.value);
    }
    if (asset.present) {
      map['asset'] = Variable<String>(asset.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImageFormatsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('details: $details, ')
          ..write('iconName: $iconName, ')
          ..write('asset: $asset')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ImageFormatsTable imageFormats = $ImageFormatsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [imageFormats];
}

typedef $$ImageFormatsTableCreateCompanionBuilder =
    ImageFormatsCompanion Function({
      Value<int> id,
      required String name,
      required String description,
      required String details,
      required String iconName,
      required String asset,
    });
typedef $$ImageFormatsTableUpdateCompanionBuilder =
    ImageFormatsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> description,
      Value<String> details,
      Value<String> iconName,
      Value<String> asset,
    });

class $$ImageFormatsTableFilterComposer
    extends Composer<_$AppDatabase, $ImageFormatsTable> {
  $$ImageFormatsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get asset => $composableBuilder(
    column: $table.asset,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ImageFormatsTableOrderingComposer
    extends Composer<_$AppDatabase, $ImageFormatsTable> {
  $$ImageFormatsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get asset => $composableBuilder(
    column: $table.asset,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ImageFormatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ImageFormatsTable> {
  $$ImageFormatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<String> get iconName =>
      $composableBuilder(column: $table.iconName, builder: (column) => column);

  GeneratedColumn<String> get asset =>
      $composableBuilder(column: $table.asset, builder: (column) => column);
}

class $$ImageFormatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ImageFormatsTable,
          ImageFormatRow,
          $$ImageFormatsTableFilterComposer,
          $$ImageFormatsTableOrderingComposer,
          $$ImageFormatsTableAnnotationComposer,
          $$ImageFormatsTableCreateCompanionBuilder,
          $$ImageFormatsTableUpdateCompanionBuilder,
          (
            ImageFormatRow,
            BaseReferences<_$AppDatabase, $ImageFormatsTable, ImageFormatRow>,
          ),
          ImageFormatRow,
          PrefetchHooks Function()
        > {
  $$ImageFormatsTableTableManager(_$AppDatabase db, $ImageFormatsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ImageFormatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ImageFormatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ImageFormatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> details = const Value.absent(),
                Value<String> iconName = const Value.absent(),
                Value<String> asset = const Value.absent(),
              }) => ImageFormatsCompanion(
                id: id,
                name: name,
                description: description,
                details: details,
                iconName: iconName,
                asset: asset,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String description,
                required String details,
                required String iconName,
                required String asset,
              }) => ImageFormatsCompanion.insert(
                id: id,
                name: name,
                description: description,
                details: details,
                iconName: iconName,
                asset: asset,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ImageFormatsTable, ImageFormatRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ImageFormatsTable,
                    ImageFormatRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ImageFormatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ImageFormatsTable,
      ImageFormatRow,
      $$ImageFormatsTableFilterComposer,
      $$ImageFormatsTableOrderingComposer,
      $$ImageFormatsTableAnnotationComposer,
      $$ImageFormatsTableCreateCompanionBuilder,
      $$ImageFormatsTableUpdateCompanionBuilder,
      (
        ImageFormatRow,
        BaseReferences<_$AppDatabase, $ImageFormatsTable, ImageFormatRow>,
      ),
      ImageFormatRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ImageFormatsTableTableManager get imageFormats =>
      $$ImageFormatsTableTableManager(_db, _db.imageFormats);
}
