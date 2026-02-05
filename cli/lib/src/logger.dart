import 'dart:io';
import 'package:logging/logging.dart';

Logger initFileLogger(String name) {
  // Enables logging from child loggers
  hierarchicalLoggingEnabled = true;

  // Create a logger instance with the given name
  final logger = Logger(name);
  final now = DateTime.now();

  // Normalize the path to ensure compatibility with Windows
  final projectDir = Directory.current.path;
  // Create logs directory if it doesn't exist
  // compatibility with Windows
  final logDir = Directory('$projectDir${Platform.pathSeparator}logs');
  if (!logDir.existsSync()) logDir.createSync();

  // Create a log file with a unique name based on the current date and logger name
  final logFile = File(
    '${logDir.path}/${now.year}-${now.month}-${now.day}_$name.log',
  );

  // Set the logger level to ALL, so it logs all messages regardless of severity.
  // Level.ALL is useful for development and debugging, but you'll likely want to
  // use a more restrictive level like Level.INFO or Level.WARNING in production.
  logger.level = Level.ALL;

  // Listen for log records and write each one of them to the log file
  logger.onRecord.listen((record) {
    final logMessage =
        '${record.time.toIso8601String()} [${record.level.name}] ${record.loggerName}: ${record.message}\n';
    logFile.writeAsStringSync(logMessage, mode: FileMode.append);
  });

  return logger;
}
