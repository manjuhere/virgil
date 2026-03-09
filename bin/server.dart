import 'dart:io';

import 'package:virgil/server.dart';
import 'package:virgil/utils/logger.dart';

void main(List<String> args) async {
  Logger.init();
  Logger.info('Starting Virgil MCP server...');

  try {
    final server = VirgilServer();
    await server.run();
  } catch (e, stack) {
    Logger.error('Fatal error starting server', e, stack);
    exit(1);
  }
}
