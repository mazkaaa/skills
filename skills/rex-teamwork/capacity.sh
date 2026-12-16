#!/bin/bash
# Prints how many engineer panes fit in one Rex tab, from the size of the terminal this agent runs in.
# Each pane keeps at least MIN_COLS x MIN_ROWS (default 70 x 24) so an agent's screen stays readable.
MIN_COLS=${MIN_COLS:-70}; MIN_ROWS=${MIN_ROWS:-24}
pid=$$; tty=
while [ -n "$pid" ] && [ "$pid" -gt 1 ]; do   # tool shells have no terminal: walk up to the agent's
  t=$(ps -o tty= -p "$pid" | tr -d ' ')
  case "$t" in ''|'?'|'??'|'-') ;; *) tty=$t; break ;; esac
  pid=$(ps -o ppid= -p "$pid" | tr -d ' ')
done
size=$([ -n "$tty" ] && stty size < "/dev/$tty" 2>/dev/null)
if [ -z "$size" ]; then echo "size unknown: use 2 panes per tab"; exit 0; fi
rows=${size% *}; cols=${size#* }
c=$((cols / MIN_COLS)); r=$((rows / MIN_ROWS)); [ $c -lt 1 ] && c=1; [ $r -lt 1 ] && r=1
echo "terminal ${cols}x${rows}: ${c} column(s) x ${r} row(s) = $((c * r)) pane(s) per tab"
