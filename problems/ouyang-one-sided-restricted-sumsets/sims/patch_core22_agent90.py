#!/usr/bin/env python3
"""Extend A97's pinned rational generator from cap21 to cap22.
Run in the directory containing the extracted sources."""
from pathlib import Path
changes={
"core9.cpp":("constexpr int N=9,p=257,R=16;","constexpr int N=9,p=293,R=17;"),
"classify.cpp":("kernel(b,257,r,dim)","kernel(b,293,r,dim)"),
"extend.cpp":("k=atoi(argv[2]);R=k+8;","k=atoi(argv[2]);R=k+9;"),
}
for name,(old,new) in changes.items():
    p=Path(name)
    s=p.read_text()
    assert s.count(old)==1,(name,old)
    p.write_text(s.replace(old,new))
print("CORE22 PATCH PASS: auxiliary F293, seed cap17, extension cap k+9")
