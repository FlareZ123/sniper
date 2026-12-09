#!/usr/bin/env python3
"""Replay ONLY the new degree B^9 using the pinned exact sparse checker."""
import argparse
import hashlib
from pathlib import Path
import subprocess
import tempfile

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("start", type=int)
    parser.add_argument("end", type=int)
    parser.add_argument("--threads", type=int, default=4)
    args = parser.parse_args()
    if not 0 <= args.start < args.end <= 17909 or not 1 <= args.threads <= 8:
        parser.error("require 0 <= start < end <= 17909 and 1 <= threads <= 8")
    data = Path(__file__).with_name("shift-certificate-sparse-agent20.cpp").read_bytes()
    blob = hashlib.sha1(("blob %d\0" % len(data)).encode() + data).hexdigest()
    if blob != "2ed4241e8d2c7d662061c9d52ba417c8f0290ab4":
        raise RuntimeError("pinned sparse checker blob mismatch: " + blob)
    src = data.decode()
    for old in ("for(int k=0;k<=bmax;k++){st.initial++;",
                "for(int k=0;k<=bmax;k++){auto rs=roots(t,k);"):
        if src.count(old) != 1:
            raise RuntimeError("expected exactly one sign-check loop")
        src = src.replace(old, old.replace("k=0;", "k=bmax;"))
    with tempfile.TemporaryDirectory(prefix="sgs-ninth-") as tmp:
        tmp = Path(tmp)
        (tmp / "ninth.cpp").write_text(src)
        subprocess.run(["g++", "-O3", "-std=c++17", "-pthread", str(tmp / "ninth.cpp"),
                        "-lgmpxx", "-lgmp", "-o", str(tmp / "ninth")], check=True)
        with (tmp / "stderr.log").open("w") as log:
            result = subprocess.run([str(tmp / "ninth"), "9", "4", str(args.start),
                                     str(args.end), str(args.threads)],
                                    stdout=subprocess.PIPE, stderr=log, text=True)
        stderr = (tmp / "stderr.log").read_text().splitlines()
        for line in stderr[:4]:
            print(line)
        print(result.stdout, end="")
        expected = f"PASS templates {args.start}..{args.end-1} by delta"
        if result.returncode or not any(line.startswith(expected) for line in result.stdout.splitlines()):
            print("\n".join(stderr[-20:]))
            raise RuntimeError("certificate failed or did not cover the exact requested range")
        print(f"EXACT SHARD PASS [{args.start},{args.end}) pinned source {blob}", flush=True)

if __name__ == "__main__":
    main()
