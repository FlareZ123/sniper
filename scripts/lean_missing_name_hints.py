"""Bounded navigation hints after an exact named Lean audit fails.

Hints come from the already compiled source module, not guesses about source
text. They never substitute a declaration or alter the original audit verdict.
"""
import json
import re

MAX_AUDIT_LOG = 256 * 1024
MAX_NAME = 1024
# Shared single-source named-audit bound; strict propositions and batches retain their own limits.
MAX_NAMED_DECLARATIONS = 32
MAX_MATCHES = 4
MARKER = "SNIPER_NAME_HINT "
SIMPLE_NAME = re.compile(r"[A-Za-z_][A-Za-z0-9_']*(?:\.(?:[A-Za-z_][A-Za-z0-9_']*|[0-9]+))*")
TEMPLATE = '''import Lean
import SniperAuditSource

open Lean Elab Command
set_option Elab.async false

run_cmd do
  let env ← getEnv
  let requests : Array String := REQUESTS
  let localNames := env.constants.toList.filterMap fun (name, _) =>
    match env.getModuleIdxFor? name with
    | some idx =>
      if env.header.moduleNames[idx]! == `SniperAuditSource && !isPrivateName name then
        some name.toString else none
    | none => none
  for req in requests do
    let hits := (localNames.filter (fun n => n.endsWith ("." ++ req))).toArray.qsort (· < ·)
    let row := Json.mkObj [("requested", toJson req), ("count", toJson hits.size),
      ("matches", toJson (hits.extract 0 4))]
    logInfo m!"SNIPER_NAME_HINT {row.compress}"
'''


def valid_names(names):
    return (isinstance(names, list) and 1 <= len(names) <= MAX_NAMED_DECLARATIONS
            and all(isinstance(n, str) and 0 < len(n) <= MAX_NAME
                    and SIMPLE_NAME.fullmatch(n) for n in names)
            and len(set(names)) == len(names))


def unresolved_names(raw, names):
    """Return only exact structured unknown-name errors at generated lines."""
    if len(raw) > MAX_AUDIT_LOG or not valid_names(names):
        return []
    missing = set()
    try:
        for line in raw.splitlines():
            msg = json.loads(line)
            if not isinstance(msg, dict) or msg.get("severity") != "error":
                continue
            pos = msg.get("pos")
            if not isinstance(pos, dict) or type(pos.get("line")) is not int:
                continue
            number = pos["line"]
            index = (number - 2) // 2
            if not 0 <= index < len(names):
                continue
            name = names[index]
            prefix = "Unknown identifier" if number % 2 == 0 else "Unknown constant"
            if msg.get("data") == prefix + " " + chr(96) + name + chr(96):
                missing.add(name)
    except (ValueError, UnicodeError):
        return []
    return [name for name in names if name in missing]


def hint_program(names):
    if not valid_names(names):
        raise ValueError("invalid bounded unresolved names")
    return TEMPLATE.replace("REQUESTS", "#" + json.dumps(names)).encode("utf-8")


def validate_rows(rows, names):
    if not valid_names(names) or not isinstance(rows, list) or len(rows) != len(names):
        raise ValueError("missing/incomplete name hint rows")
    for row, name in zip(rows, names):
        if (not isinstance(row, dict) or set(row) != {"requested", "count", "matches"}
                or row["requested"] != name or type(row["count"]) is not int
                or row["count"] < 0 or not isinstance(row["matches"], list)
                or len(row["matches"]) != min(MAX_MATCHES, row["count"])
                or not all(isinstance(m, str) and len(m) <= MAX_NAME
                           and m.endswith("." + name) for m in row["matches"])
                or row["matches"] != sorted(set(row["matches"]))):
            raise ValueError("invalid namespace hint row for " + name)
    return rows


def parse_hints(raw, names):
    if len(raw) > MAX_AUDIT_LOG:
        raise ValueError("namespace hint diagnostics exceed bound")
    rows = []
    for line in raw.splitlines():
        msg = json.loads(line)
        if not isinstance(msg, dict) or msg.get("severity") == "error":
            raise ValueError("invalid namespace hint diagnostic")
        data = msg.get("data")
        if not isinstance(data, str) or not data.startswith(MARKER):
            continue
        pos = msg.get("pos")
        if (msg.get("severity") != "information" or not isinstance(pos, dict)
                or pos.get("line") != 7):
            raise ValueError("unexpected namespace hint marker")
        rows.append(json.loads(data[len(MARKER):]))
    return validate_rows(rows, names)
