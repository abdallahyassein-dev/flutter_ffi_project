import 'dart:ffi';
import 'dart:io';

DynamicLibrary loadLib() {
  if (Platform.isAndroid) {
    return DynamicLibrary.open("libnative_add.so");
  }
  return DynamicLibrary.process();
}

late final addNumbers = _loadAddNumbers();

typedef CAdd = Int32 Function(Int32, Int32);
typedef DartAdd = int Function(int, int);

DartAdd _loadAddNumbers() {
  final lib = loadLib();
  return lib.lookup<NativeFunction<CAdd>>("add_numbers").asFunction();
}
