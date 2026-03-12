import 'dart:io';

void main() async {
  stdout.writeln('Starting flutter build web...');
  var process = await Process.start('flutter.bat', ['build', 'web', '--no-wasm-dry-run'], runInShell: true);
  var out = File('build_debug_out.log').openWrite();
  var err = File('build_debug_err.log').openWrite();
  await Future.wait([
    process.stdout.pipe(out),
    process.stderr.pipe(err)
  ]);
  var exitCode = await process.exitCode;
  stdout.writeln('Done: $exitCode');
}
