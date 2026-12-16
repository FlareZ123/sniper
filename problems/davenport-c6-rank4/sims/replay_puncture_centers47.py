#!/usr/bin/env python3
"""Replay only the frozen direct-domain artifacts, not the label census."""
import argparse
import hashlib
from pathlib import Path
import subprocess
import tempfile

SPECS = {
    "one": ("4db7383d4cb20555e451cd28fc0d2f02f0f72915c8d9052eaad9503178865f82", 256, 12960),
    "zero": ("4d13f33acec1f05b1dcb5cf27dd2a7d8f5fe1da9a74213f63c78bd414459c376", 710, 28227),
}
ALIGNED = ("0ae71157d7827539346b557b779ae9afd76e145866d86f30a4bcc9a52cb17628",31,1610)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def find_by_digest(root, digest):
    matches = [p for p in root.rglob("*") if p.is_file() and sha(p) == digest]
    if not matches:
        print("Artifact inventory:", flush=True)
        for p in sorted(root.rglob("*")):
            if p.is_file():
                print(p.relative_to(root), p.stat().st_size, sha(p), flush=True)
                if p.name == "output.log":
                    print(p.read_text()[-4000:], flush=True)
        raise RuntimeError(f"No file with pinned digest {digest} in {root}")
    return sorted(matches)[0]


def validate(path, expected_count, expected_total):
    count = total = 0
    for line in path.read_text().splitlines():
        a = list(map(int,line.split()))
        assert len(a) >= 24 and all(0 <= v < 625 for v in a[:12])
        i = 12
        for g in range(12):
            n = a[i]
            i += 1
            d = a[i:i+n]
            assert n == len(d) and d == sorted(set(d))
            assert all(0 <= v < 625 for v in d) and a[g] in d
            i += n
            total += n
        assert i == len(a)
        count += 1
    assert (count,total) == (expected_count,expected_total), (count,total)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--one", type=Path)
    parser.add_argument("--zero", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    args.output.mkdir(parents=True,exist_ok=True)
    here = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as t:
        exe = Path(t)/"centers"
        subprocess.run(["g++","-O3","-std=c++17","-Wall","-Wextra","-pedantic",
                        str(here/"PunctureCenters47.cpp"),"-o",str(exe)],check=True)
        for tag in ("aligned","one","zero"):
            if tag == "aligned":
                source = here/"puncture47-aligned-labels.txt"
                assert sha(source) == "1677193ec3835faacd893e73dae25b6bff85b4b1dda9f021997ab91fe942818e"
                digest,count,total = ALIGNED
            else:
                root = getattr(args,tag)
                if root is None:
                    continue
                digest,count,total = SPECS[tag]
                source = find_by_digest(root,digest)
                validate(source,count,total)
            dest = args.output/f"{tag}-domains.txt"
            log = args.output/f"{tag}-summary.txt"
            with dest.open("wb") as out,log.open("wb") as err:
                subprocess.run([str(exe),str(source),"--compare"],stdout=out,stderr=err,check=True)
            validate(dest,count,total)
            actual = sha(dest)
            assert actual == digest,(tag,actual,digest)
            print(f"{tag}: exact agreement, {count} cases, {total} values; sha256 {actual}")
            print(log.read_text(),end="")


if __name__ == "__main__":
    main()
