#!/usr/bin/env python3
from pathlib import Path
import argparse
import hashlib
import re

def case_number(path: Path) -> int:
    for parent in path.parents:
        m = re.fullmatch(r"case-(\d+)", parent.name)
        if m:
            return int(m.group(1))
    raise ValueError(f"no case-NN directory above {path}")

def collect(root: Path, expected: int, first_sha256: str, output: Path) -> None:
    files = sorted(root.rglob("pair-domains.txt"), key=case_number)
    if len(files) != expected:
        raise SystemExit(f"{root}: expected {expected} pair-domains files, found {len(files)}")
    first = files[0]
    digest = hashlib.sha256(first.read_bytes()).hexdigest()
    if digest != first_sha256:
        raise SystemExit(f"{first}: SHA256 {digest}, expected {first_sha256}")
    rows = []
    for path in files:
        lines = [line.strip() for line in path.read_text().splitlines() if line.strip()]
        if len(lines) != 1:
            raise SystemExit(f"{path}: expected exactly one nonempty domain row, found {len(lines)}")
        rows.append(lines[0])
    ids = [int(row.split()[0]) for row in rows]
    if ids != list(range(expected)):
        raise SystemExit(f"{root}: domain ids are not exactly 0..{expected-1}")
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text("\n".join(rows) + "\n")
    print(f"{output}: {len(rows)} exact rows; first file SHA256 {digest}")

def main():
    p = argparse.ArgumentParser()
    p.add_argument("root", type=Path)
    p.add_argument("expected", type=int)
    p.add_argument("first_sha256")
    p.add_argument("output", type=Path)
    a = p.parse_args()
    collect(a.root, a.expected, a.first_sha256, a.output)

if __name__ == "__main__":
    main()
