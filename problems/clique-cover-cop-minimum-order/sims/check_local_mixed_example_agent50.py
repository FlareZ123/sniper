#!/usr/bin/env python3
from collections import Counter
A=[3840,3264,240,808,2100,786,202,2062,1065,773,197,1043]
B=[408,600,1412,1604,1052,418,610,1062,2433,2625,2073,2083]
def require(x):
    if not x: raise RuntimeError("check failed")
for F,G,expected in [(A,B,[8,48,8,0,2]),(B,A,[12,48,0,0,6])]:
    require(len(F)==12 and len(set(F))==12)
    require(all(0<=r<4096 and r.bit_count()==4 for r in F))
    require(all(sum((r>>x)&1 for r in F)==4 for x in range(12)))
    require(all(r & ~(w|z) for r in F for w in F if r!=w for z in G))
    hist=Counter(sum(bool(r&(1<<x)) and bool(r&(1<<y)) for r in F)
                 for x in range(12) for y in range(x+1,12))
    require([hist[k] for k in range(5)]==expected)
print("PASS: local mixed escape, regular degree 4, transpose codegree 4")
