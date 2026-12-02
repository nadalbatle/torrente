#pragma once

#include <QStringList>

// Commands that need no window, for scripts and agents:
//   torrente add <magnet|url|file>...   add torrents to the engine
//   torrente list [--json]              list torrents
//   torrente restart                    restart the engine (and the daemon with it)
//   torrente stop                       stop the engine and the daemon, and close the window
// Each exits 0 on success and 1 on failure, with errors on stderr.
namespace Cli {

// True when the arguments name a command rather than things to open.
bool isCommand(const QStringList &arguments);
int run(const QStringList &arguments);
// What `torrente stop` sends to an open window to close it; no link or path
// can look like it.
QString quitRequest();

} // namespace Cli
