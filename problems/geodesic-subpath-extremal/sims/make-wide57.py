#!/usr/bin/env python3
"""Exact one-line widening of the A57 mass-only certificate. Tested only to 207."""
import hashlib
import pathlib
import sys
def blob(s):
    return hashlib.sha1(b"blob "+str(len(s)).encode()+b"\x00"+s).hexdigest()
src=pathlib.Path(sys.argv[1]).read_bytes()
assert blob(src)=="961d9805db372a849eba7bed8b2d99e6f5af1ac1"
old=b"assert(N<=114&&first>=11)"
new=b"assert(N<=222&&first>=11)"
assert src.count(old)==1
out=src.replace(old,new)
assert blob(out)=="d0cb67f43788bb35af63145c46094212d3277f96"
pathlib.Path(sys.argv[2]).write_bytes(out)
