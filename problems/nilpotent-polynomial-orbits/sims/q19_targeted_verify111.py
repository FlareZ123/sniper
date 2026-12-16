#!/usr/bin/env python3
"""Independent exact check of the additional q19 witnesses; no primality assumptions."""
import sys
from collections import Counter
S=140210
r=set()
for line in open(sys.argv[1]):
    s,g=map(int,line.split())
    assert 1<=s<=S and g in (-1,1) and (s,g) not in r
    r.add((s,g))
assert Counter(g for s,g in r)=={1:5403,-1:13434}
sq={x*x%73 for x in range(73)}
n=0
for line in open(sys.argv[2]):
    d,h,half=map(int,line.split())
    assert 1<=d<=2*S and 10**8<h<=10**12 and h%2==1 and h%73 not in sq
    assert pow(3,d,h)==1
    assert half==(d%2==0 and pow(3,d//2,h)==h-1)
    before=len(r)
    r.difference_update((s,1) for s in range(d,S+1,d))
    if half:
        r.difference_update((s,-1) for s in range(d//2,S+1,d))
    assert len(r)<before
    n+=1
assert n==1868
assert Counter(g for s,g in r)=={1:4440,-1:11306}
print("witnesses",n,"excluded",18837-len(r),"residual",len(r), "positive",4440,"negative",11306)
if len(sys.argv)>3:
    with open(sys.argv[3],"w") as f:
        for s,g in sorted(r):print(s,g,file=f)
