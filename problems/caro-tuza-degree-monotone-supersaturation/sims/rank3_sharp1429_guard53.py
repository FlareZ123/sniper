#!/usr/bin/env python3
"""Add the explicit tied-pair untouched-count check before replay."""
from pathlib import Path
p=Path("sharp-sparse53.cpp")
old="if(x==y||y==z)continue;"
new="if(x==y||y==z){if(k%2==0||k>=29)assert(2*(x==y?A:B)-Q>=3);continue;}"
s=p.read_text()
if new not in s:
    assert s.count(old)==1
    p.write_text(s.replace(old,new))
print("Explicit tied-pair guard installed")
