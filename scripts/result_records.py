"""Small result-record and scoreboard format shared by publication workflows.

Files are data. These checks do not determine whether a proof is correct or
the literature gate passed; dossiers retain that evidence.
"""
import re

ROOT = "results/README.md"
PREFIX = "results/records/"
RECORD_PATH = re.compile(r"results/records/[a-z0-9][a-z0-9-]*\.md")
STATUS = re.compile(rb"(?m)^\*\*Status:\*\* (Candidate|Verified)[ \t]*\r?$")
DOSSIER = re.compile(rb"(?m)^\*\*Dossier:\*\* \[[^\[\]\\\x00-\x20\x7f][^\[\]\\\x00-\x1f\x7f]*\]\(\.\./\.\./(problems/[a-z0-9][a-z0-9-]*)/README\.md\)[ \t]*\r?$")
PATTERNS = (
    re.compile(rb"(?m)^(\*\*)(0|[1-9][0-9]*)( internally verified complete original-problem solutions\*\*)[ \t]*\r?$"),
    re.compile(rb"(?m)^(\| Complete candidates awaiting verification \| )(0|[1-9][0-9]*)( \|)[ \t]*\r?$"),
    re.compile(rb"(?m)^(\| Internally verified solutions \| )(0|[1-9][0-9]*)( \|)[ \t]*\r?$"),
)


def record(blob, path, *, side=None):
    """Return one dossier and one status; report exact format defects, not verdicts."""
    blob.decode("utf-8")
    statuses = STATUS.findall(blob)
    dossiers = DOSSIER.findall(blob)
    # The display label is cosmetic; the exact canonical relative path is identity.
    dossier_fields = re.findall(rb"(?m)^\*\*Dossier:\*\*", blob)
    defects = []
    if not blob.startswith(b"# "):
        defects.append("missing leading # title")
    if len(statuses) != 1:
        defects.append(f"Status: expected exactly one bare Candidate or Verified, found {len(statuses)}")
    if len(dossiers) != 1:
        defects.append(f"Dossier: expected exactly one canonical ../../problems/<slug>/README.md link, found {len(dossiers)}")
    if len(dossier_fields) != 1:
        defects.append(f"Dossier: expected one field label, found {len(dossier_fields)}")
    for field in (b"Result", b"Proof", b"Checks"):
        count = len(re.findall(rb"(?m)^\*\*" + field + rb":\*\* \S[^\r\n]*", blob))
        if count != 1:
            defects.append(f"{field.decode('ascii')}: expected exactly one nonempty field, found {count}")
    if defects:
        where = f"{path} ({side})" if side else path
        raise ValueError(f"Malformed result record: {where}; " + "; ".join(defects))
    return dossiers[0].decode("ascii"), statuses[0].decode("ascii")

def transition(old, new, path):
    """Return dossier, verified delta, pending delta; require a stable dossier."""
    records = [record(blob, path, side=side) if blob is not None else (None, None)
               for side, blob in (("parent", old), ("prepared", new))]
    (before, s1), (after, s2) = records
    if before and after and before != after:
        raise ValueError(f"Record cannot change dossier: {path}")
    return (after or before, int(s2 == "Verified") - int(s1 == "Verified"),
            int(s2 == "Candidate") - int(s1 == "Candidate"))


def counter_matches(blob):
    matches = [list(p.finditer(blob)) for p in PATTERNS]
    if any(len(part) != 1 for part in matches):
        raise ValueError("Expected one verified headline and two results count rows")
    headline, pending, verified = [part[0] for part in matches]
    if headline.group(2) != verified.group(2):
        raise ValueError("Verified results headline and table disagree")
    return headline, pending, verified


def adjust_counts(blob, verified, candidate):
    """Change only numeric counter spans, keeping the rest byte-for-byte."""
    matches = counter_matches(blob)
    edits = [(m.span(2), int(m.group(2)) + d) for m, d in zip(matches, (verified, candidate, verified))]
    if any(value < 0 for _, value in edits):
        raise ValueError("Results counters would become negative")
    for (begin, end), value in sorted(edits, reverse=True):
        blob = blob[:begin] + str(value).encode("ascii") + blob[end:]
    return blob

def check_repository():
    """Read-only check of the tracked layout, record statuses, and scoreboard."""
    from pathlib import Path
    import subprocess
    tracked = subprocess.check_output(["git", "ls-files", "-z", "--", "results/"])
    paths = [part.decode("utf-8") for part in tracked.split(b"\0") if part]
    if ROOT not in paths:
        raise ValueError(f"Missing tracked {ROOT}")
    counts = {"Verified": 0, "Candidate": 0}
    for path in paths:
        if path == ROOT:
            continue
        if not RECORD_PATH.fullmatch(path):
            raise ValueError(f"Unexpected tracked result file: {path}")
        target = Path(path)
        if target.is_symlink() or not target.is_file():
            raise ValueError(f"Expected ordinary tracked result record: {path}")
        dossier, status = record(target.read_bytes(), path)
        if not (Path(dossier) / "README.md").is_file():
            raise ValueError(f"Missing dossier for {path}")
        counts[status] += 1
    headline, pending, _ = counter_matches(Path(ROOT).read_bytes())
    if (int(headline.group(2)), int(pending.group(2))) != (counts["Verified"], counts["Candidate"]):
        raise ValueError(f"Results scoreboard does not match the records: {counts}")
    print(f"Result records verified: {counts['Verified']} Verified; {counts['Candidate']} Candidate")


if __name__ == "__main__":
    check_repository()
