#!/usr/bin/env bash
# RAM usage in xG/yG format (works on both Linux and macOS)
if command -v free &>/dev/null; then
    free -m | awk '/Mem:/ {printf "%.1fG/%.1fG", $3/1024, $2/1024}'
elif command -v vm_stat &>/dev/null; then
    page_size=$(sysctl -n hw.pagesize 2>/dev/null || echo 4096)
    total=$(sysctl -n hw.memsize 2>/dev/null)
    active=$(vm_stat | awk '/Pages active/ {gsub(/\./,"",$3); print $3}')
    wired=$(vm_stat | awk '/Pages wired/ {gsub(/\./,"",$4); print $4}')
    compressed=$(vm_stat | awk '/Pages occupied by compressor/ {gsub(/\./,"",$5); print $5}')
    used=$(( (${active:-0} + ${wired:-0} + ${compressed:-0}) * page_size ))
    if [[ -n "$total" ]]; then
        awk "BEGIN {printf \"%.1fG/%.1fG\", $used/1073741824, $total/1073741824}"
    else
        echo "N/A"
    fi
else
    echo "N/A"
fi
