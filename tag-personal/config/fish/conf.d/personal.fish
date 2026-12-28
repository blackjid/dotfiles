# Sync shell history to the home server. Only on the personal Mac: the shared
# atuin config keeps sync off. The daemon is started by atuin itself (not by
# `brew services`) so that it inherits these variables.
set -gx ATUIN_AUTO_SYNC true
set -gx ATUIN_SYNC_ADDRESS https://atuin.blkh.dev
set -gx ATUIN_DAEMON__AUTOSTART true
