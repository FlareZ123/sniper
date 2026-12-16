#!/usr/bin/env python3
"""Replay Agent118's complete ordinary constant-pool terminal."""
import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile

assert len(sys.argv)==2
data=Path(sys.argv[1]).resolve()
assert hashlib.sha256(data.read_bytes()).hexdigest()=="197f9d4c1759ead7d4d38911db457237c6264312a2979c0e9f94b7adb8d1ff95"
source=Path(__file__).with_name("direct_pool118.cpp")
with tempfile.TemporaryDirectory() as d:
    exe=str(Path(d)/"direct_pool118")
    subprocess.run(["g++","-std=c++17","-O3","-Wall","-Wextra","-Werror",str(source),"-o",exe],check=True)
    r=subprocess.run([exe,str(data)],capture_output=True,text=True,check=True)
    assert not r.stdout
    print(r.stderr,end="")
    expected="tested 46400 ABpass 45386 startpass 38052 localnodes 12347224 localemit 5075186 cap 18683 sum 701 join 61797 full 0"
    assert r.stderr.strip().splitlines()[-1]==expected
print("PASS: 580 ordinary orientations, 46400 grouped profiles, zero survivors.")
