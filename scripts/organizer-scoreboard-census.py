#!/usr/bin/env python3
"""Read-only pinned census; declared record statuses, not mathematical verdicts."""
import json
import subprocess
import sys
from pathlib import Path

repo = Path(sys.argv[1]).resolve()
rev = sys.argv[2]
sys.path.insert(0, str(repo / "scripts"))
from result_record_lookup import load_result_records
from result_records import counter_matches

corpus = load_result_records(repo, rev)
score = subprocess.check_output(["git", "show", rev + ":results/README.md"], cwd=repo)
headline, candidate, verified = counter_matches(score)
declared = {"Candidate": int(candidate.group(2)), "Verified": int(verified.group(2))}
parsed = corpus["parsed_counts"]
report = {
    "revision": rev, "record_tree": corpus["record_tree"],
    "direct_entries": corpus["direct_entries"],
    "declared": declared, "parsed": parsed,
    "delta": {k: parsed[k] - declared[k] for k in declared},
    "unclassified_count": len(corpus["issues"]),
    "unclassified": corpus["issues"][:30],
}
print(json.dumps(report, indent=2, ensure_ascii=True))
if corpus["issues"] or parsed != declared:
    raise SystemExit("Record census differs from scoreboard or contains unclassified entries.")
