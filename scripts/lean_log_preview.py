#!/usr/bin/env python3
"""Bounded, escaped previews of Lean JSON diagnostics and ordinary logs."""
import argparse
from collections import deque
import json
from pathlib import Path

LOG_BYTES = 1024
MAX_SCAN_BYTES = 1024 * 1024
FIRST_ERRORS = 6
LAST_ERRORS = 2
MAX_ERROR_TEXT = 600
MAX_LOG_FILES = 20
CLI_PLAIN_TAIL_BYTES = 4096


def ordinary(path, root):
    if not path.is_relative_to(root) or ".." in path.relative_to(root).parts or not path.is_file():
        return False
    p = path
    while True:
        if p.is_symlink():
            return False
        if p == root:
            return True
        p = p.parent


def emit(record):
    # One physical line, with no raw workflow-command delimiters from proof text.
    line = json.dumps(record, ensure_ascii=True, separators=(",", ":"))
    print("LEAN-AUDIT-DIAGNOSTIC " + line.replace("##[", r"\u0023#[").replace("::", r"\u003a:"))


def error_row(msg, log_line):
    data = msg.get("data")
    row = {"log_line": log_line}
    for key in ("fileName", "kind"):
        value = msg.get(key)
        if isinstance(value, str):
            row[key] = value[:240]
            if len(value) > 240:
                row[key + "_truncated"] = True
    for key in ("pos", "endPos"):
        value = msg.get(key)
        if isinstance(value, dict):
            point = {k: value[k] for k in ("line", "column")
                     if type(value.get(k)) is int and 0 <= value[k] <= 2**31 - 1}
            if point:
                row[key] = point
    row["data"] = data[:MAX_ERROR_TEXT] if isinstance(data, str) else None
    row["data_truncated"] = isinstance(data, str) and len(data) > MAX_ERROR_TEXT
    return row


def scan_errors(raw, size):
    """Count structured errors in a bounded prefix, never treating a partial line as a record."""
    complete = len(raw) == size
    if not complete and not raw.endswith(b"\n"):
        boundary = raw.rfind(b"\n") + 1
    else:
        boundary = len(raw)
    first, last = [], deque(maxlen=LAST_ERRORS)
    structured = other = errors = 0
    for number, line in enumerate(raw[:boundary].split(b"\n"), 1):
        if not line.strip():
            continue
        try:
            msg = json.loads(line)
        except (ValueError, UnicodeError, RecursionError):
            other += 1
            continue
        if not isinstance(msg, dict) or msg.get("severity") not in ("error", "warning", "information"):
            other += 1
            continue
        structured += 1
        if msg["severity"] != "error":
            continue
        errors += 1
        row = error_row(msg, number)
        if len(first) < FIRST_ERRORS:
            first.append(row)
        else:
            last.append(row)
    rows = first + list(last)
    return dict(scan_complete=complete, scanned_bytes=boundary,
                structured_records=structured, other_nonblank_lines=other,
                error_count_in_scan=errors, omitted_errors_in_scan=errors - len(rows),
                errors=rows)


def preview_log(path, root, phase, *, plain_tail_bytes=LOG_BYTES):
    if not ordinary(path, root):
        return False
    try:
        with path.open("rb") as stream:
            size = stream.seek(0, 2)
            stream.seek(0)
            raw = stream.read(min(size, MAX_SCAN_BYTES))
            head = raw[:LOG_BYTES]
            errors = scan_errors(raw, size)
            tail_limit = LOG_BYTES if errors["structured_records"] else plain_tail_bytes
            tail = b""
            if size > LOG_BYTES:
                stream.seek(max(LOG_BYTES, size - tail_limit))
                tail = stream.read(tail_limit)
    except OSError as exc:
        emit(dict(log=str(path.relative_to(root)), phase=phase,
                  preview_status="unavailable", error=str(exc)[:240]))
        return False
    emit(dict(log=str(path.relative_to(root)), phase=phase, bytes=size,
              omitted_bytes=max(0, size - len(head) - len(tail)),
              head=head.decode("utf-8", "replace"), tail=tail.decode("utf-8", "replace"),
              error_scan=errors))
    return True


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path)
    parser.add_argument("logs", nargs="*", type=Path)
    args = parser.parse_args()
    root = args.root.absolute()
    if len(args.logs) > MAX_LOG_FILES:
        parser.error(f"at most {MAX_LOG_FILES} log paths")
    paths = [p.absolute() for p in args.logs]
    if len(set(paths)) != len(paths) or any(p.parent != root or p.suffix != ".log" for p in paths):
        parser.error("log paths must be distinct direct .log children of root")
    for path in paths:
        if not ordinary(path, root):
            emit(dict(log=path.name, preview_status="missing-or-nonordinary"))
        else:
            preview_log(path, root, "replay-log", plain_tail_bytes=CLI_PLAIN_TAIL_BYTES)


if __name__ == "__main__":
    main()
