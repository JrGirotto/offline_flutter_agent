import 'dart:io';

void main(List<String> args) {
  if (args.isEmpty) {
    stdout.writeln('Uso: agent <comando>');
    stdout.writeln('Comandos disponíveis: init');
    exit(0);
  }

  switch (args.first) {
    case 'init':
      stdout.writeln('Iniciando bootstrap do projeto...');
      Directory('.codex').createSync(recursive: true);
      Directory('contracts').createSync(recursive: true);
      Directory('bindings').createSync(recursive: true);
      Directory('dashboard').createSync(recursive: true);
      Directory('docs').createSync(recursive: true);
      Directory('tools').createSync(recursive: true);

      File('AGENTS.md').writeAsStringSync('# AGENTS.md\n\nBootstrap inicial.\n');
      File('.codex/config.toml').writeAsStringSync('model = "gpt-5.4"\napproval_policy = "on-request"\nsandbox_mode = "workspace-write"\n');

      stdout.writeln('Bootstrap concluído.');
      break;

    default:
      stderr.writeln('Comando desconhecido: ${args.first}');
      exit(1);
  }
}