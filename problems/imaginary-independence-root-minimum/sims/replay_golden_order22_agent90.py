#!/usr/bin/env python3
"""Run the pinned, solver-free replay bundled with the Agent 90 order-22 proof.

This wrapper is intentionally small: the archive is the reviewed source of the
certificate implementation, and this entry point makes its complete replay
available through the repository's pinned-Python CI controller.
"""
from pathlib import Path, PurePosixPath
import subprocess
import sys
import tarfile
import tempfile

archive = Path(__file__).with_name("golden-order22-agent90.tar.gz")
if not archive.is_file():
    raise SystemExit(f"missing replay archive: {archive}")

with tarfile.open(archive, "r:gz") as bundle:
    members = bundle.getmembers()
    if not members:
        raise SystemExit("empty replay archive")
    for member in members:
        name = PurePosixPath(member.name)
        if name.is_absolute() or ".." in name.parts:
            raise SystemExit(f"unsafe archive member: {member.name}")
        if member.issym() or member.islnk() or not (member.isdir() or member.isfile()):
            raise SystemExit(f"unsupported archive member: {member.name}")

    with tempfile.TemporaryDirectory(prefix="golden-order22-agent90-") as temp:
        bundle.extractall(temp)
        scripts = list(Path(temp).rglob("replay.sh"))
        if len(scripts) != 1:
            raise SystemExit(f"expected exactly one replay.sh, found {len(scripts)}")
        replay = scripts[0]
        proc = subprocess.run(
            ["bash", str(replay)],
            cwd=replay.parent,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
            check=False,
        )
        print(proc.stdout, end="")
        if proc.returncode:
            raise SystemExit(f"replay.sh exited with status {proc.returncode}")

        output = proc.stdout
        if output.count("COMPLETE CENSUS PASS") < 4:
            raise SystemExit("replay did not report all four complete census passes")
        if output.count("EXACT FARKAS PASS") < 5:
            raise SystemExit("replay did not report all five exact Farkas passes")
        if "COMPLETE: all five vectors eliminated" not in output:
            raise SystemExit("replay did not confirm elimination of all five vectors")

print("INDEPENDENT REPLAY PASS: complete order-22 census and five exact rays")
