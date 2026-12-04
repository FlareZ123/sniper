#!/usr/bin/env python3
"""Replay the stronger bounded no-period-two lemma for sharp stability.
Uses the pinned original exact C++ verifier with just threshold/count changes.
Run from any directory; C++17 compiler g++ required; assertions enabled.
"""
import hashlib
import pathlib
import subprocess
import tempfile

base = pathlib.Path(__file__).with_name("verify_no_period_two_agent14.cpp")
data = base.read_bytes()
assert hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest() == "348681cdd41358307f61b1c26047acb743ca57e0"
s = data.decode()
for old, new in [
    ("NUM=115676", "NUM=115650"),
    ("visited==49202701 && pruned==17620088 && residual.size()==125065",
     "visited==49186382 && pruned==17603804 && residual.size()==127197"),
    ("assert(next.size()==16663);", "assert(next.size()==17245);"),
    ("assert(next.size()==1160);", "assert(next.size()==1212);"),
]:
    assert s.count(old) == 1, old
    s = s.replace(old, new)
with tempfile.TemporaryDirectory(prefix="pinwheel-stability-") as directory:
    source = pathlib.Path(directory) / "check.cpp"
    binary = pathlib.Path(directory) / "check"
    source.write_text(s)
    subprocess.run(["g++", "-O3", "-std=c++17", str(source), "-o", str(binary)], check=True)
    subprocess.run([str(binary)], check=True)
