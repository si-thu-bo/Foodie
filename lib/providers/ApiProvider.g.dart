// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ApiProvider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(api)
const apiProvider = ApiProvider._();

final class ApiProvider extends $FunctionalProvider<Api, Api, Api>
    with $Provider<Api> {
  const ApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiHash();

  @$internal
  @override
  $ProviderElement<Api> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Api create(Ref ref) {
    return api(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Api value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Api>(value),
    );
  }
}

String _$apiHash() => r'ef2b2550d31cb54fe1a53fcab8885c5be6461730';
