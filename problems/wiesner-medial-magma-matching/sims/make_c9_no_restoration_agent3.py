#!/usr/bin/env python3
"""Generate the three exact C=9,F=0 projector variants from the pinned F=1 source.
Usage: python3 make_c9_no_restoration_agent3.py nores|highstar|lowstar > /tmp/variant.cpp
"""
import hashlib, sys
from pathlib import Path
p=Path(__file__).resolve().with_name("c9_one_restoration_agent3.cpp")
s=p.read_text()
assert hashlib.sha1(("blob "+str(len(s.encode()))+"\0").encode()+s.encode()).hexdigest()=="356aa12aa74d9f941b58ded0f88f1889ffca0288"
def sub(a,b):
    global s
    assert s.count(a)==1,a
    s=s.replace(a,b)
sub("&&restored==1","&&restored==0")
sub("for(int flag=0;flag<=1;flag++)","for(int flag=0;flag<=0;flag++)")
sub("for(rc=0;rc<Z;rc++){\n   int pp=0;for(int u:original[rc].u)pp+=u>0;\n   if(pp-5+(rc==0)+sigma>3||pp==N)continue;","for(rc=-1;rc<0;rc++){")
sub("for(int r=-1;r<Z;r++){","for(int r=-1;r<0;r++){")
assert len(sys.argv)==2 and sys.argv[1] in ("nores","highstar","lowstar")
mode=sys.argv[1]
if mode in ("highstar","lowstar"):
    sub("for(int r=-1;r<0;r++){","for(int r=0;r<Z;r++){")
if mode=="highstar":
    sub("if(z||a.u[0]<=2)","if(z||(3<=a.u[0]&&a.u[0]<=4))")
sys.stdout.write(s)
