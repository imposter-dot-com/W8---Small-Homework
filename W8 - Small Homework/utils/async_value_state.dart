enum AsyncValueState {
  loading,
  error,
  success,
}

class AsyncValue<T>{
  final T? data;
  final Object? error;
  final AsyncValueState state;

  const AsyncValue({
    this.data,
    this.error,
    required this.state,
  });

  const AsyncValue.loading() : data = null, error = null, state = AsyncValueState.loading;
  const AsyncValue.error(Object err): data = null, error = err, state = AsyncValueState.error;
  const AsyncValue.success(T value) : data = value, error = null, state = AsyncValueState.success;
  
}