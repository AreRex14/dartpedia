import 'dart:async';
import 'arguments.dart';

import 'console.dart';
import 'exceptions.dart';

class HelpCommand extends Command {
  HelpCommand() {
    addFlag(
      'verbose',
      abbr: 'v',
      help: 'When true, this command will print each command and its options.',
    );
    addOption(
      'command',
      abbr: 'c',
      help:
          "When a command is passed as an argument, prints only that command's verbose usage.",
    );
  }

  @override
  String get name => 'help';

  @override
  String get description => 'Prints usage information to the command line.';

  @override
  String? get help => 'Use this command to get help on other commands.';

  @override
  Object? get defaultValue => null;

  @override
  FutureOr<Object?> run(ArgResults args) async {
    // var usage = runner.usage;
    // for (var command in runner.commands) {
    //   usage += '\n ${command.usage}';
    // }

    // return usage;
    final buffer = StringBuffer();
    buffer.writeln(runner.usage.titleText);

    if (args.flag('verbose')) {
      for (var cmd in runner.commands) {
        buffer.write(_renderCommandVerbose(cmd));
      }

      return buffer.toString();
    }

    if (args.hasOption('command')) {
      var (:option, :input) = args.getOption('command');

      var cmd = runner.commands.firstWhere(
        (command) => command.name == option.name,
        orElse: () => throw ArgumentException(
          'Command "${args.commandArg}" not found.',
          name,
        ),
      );

      return _renderCommandVerbose(cmd);
    }

    // Default help output
    // Verbose is false and no arg was passed in, so print basic usage.
    for (var cmd in runner.commands) {
      buffer.writeln(cmd.usage);
    }

    return buffer.toString();
  }

  String _renderCommandVerbose(Command cmd) {
    final indent = ' ' * 10;
    final buffer = StringBuffer();

    buffer.writeln(cmd.usage.instructionText); //abbr, name: description
    buffer.writeln('$indent ${cmd.help}');

    if (cmd.valueHelp != null) {
      buffer.writeln(
        '$indent [Argument] Required? ${cmd.requiresArgument}, Type: ${cmd.valueHelp}, Default: ${cmd.defaultValue ?? 'none'}',
      );
    }

    buffer.writeln('$indent [Options]:');
    for (var option in cmd.options) {
      buffer.writeln('$indent ${option.usage}');
    }

    return buffer.toString();
  }
}
