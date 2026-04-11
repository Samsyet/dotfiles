# Only run in interactive shells
if not status is-interactive
    exit
end

set ascii_files (ls ~/.config/fastfetch/ascii)
set count (count $ascii_files)

set idx (math (random 1 $count))
set selected ~/.config/fastfetch/ascii/$ascii_files[$idx]

fastfetch --logo-type file --logo $selected
