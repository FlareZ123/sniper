#!/usr/bin/env python3
"""Deterministic symbolic replay for maximum alphabet seven."""
import runpy
from pathlib import Path
_shared=runpy.run_path(str(Path(__file__).with_name("senary-good-tail-agent30.py")))
power,prime,alph,quotient,systematic,larger,syndrome,constraints,palette,find=(
    _shared[n] for n in ("power","prime","alph","quotient","systematic","larger",
                         "syndrome","constraints","palette","find"))
def systematic7(a,D):
    if systematic(a,D):return True
    b=a[:-1].count(2);Q=D+1
    for z in range(b//2+1):
        groups=sorted([2]*(b-2*z)+[4]*z+[v for v in a[:-1] if v!=2])
        g=len(groups);B=power(7,max(7,g))
        while B<=Q:
            if all(B*v<=1+2**(B-g+i-1)*D for i,v in enumerate(groups,1)):return True
            B*=7
    return False
def syndrome7(a,D):
    if syndrome(a,D):return True
    m=len(a);M=7;Q=D+1
    while M<=2*D:
        E=power(7,max(m,M));L=(M-1)//6
        if (E<=2*D and larger(a,D,M) and a.count(7)>=L
            and (E<=Q or sum(v>M//7 for v in a)<=E//M)):return True
        M*=7
    return False
def region7():
    for b in range(15):
        for d in range(15-b):
            for f in range(15-b-d):
                for c in range(max(0,13-f)):
                    for e in range(31):
                        for g in range(1,22):
                            x=(b,c,d,e,f,g);m=sum(x)
                            if m<5 or sum(z>0 for z in x)==1:continue
                            D=sum((i+1)*v for i,v in enumerate(x))
                            if D>=4*max(7,m+4):continue
                            if D>=48 and m-1-b//2<=45:continue
                            a=alph(x)
                            if systematic7(a,D) or syndrome7(a,D) or quotient(a,D):continue
                            yield x
def main():
    R=list(region7());assert len(R)==len(set(R))==584
    assert min(map(sum,R))==12 and max(map(sum,R))==21
    assert max(sum((i+1)*v for i,v in enumerate(x)) for x in R)==41
    count=0
    for x in R:
        a=alph(x);D=sum(v-1 for v in a);m=len(a);cs=constraints(a)
        l,u=find(a,D,cs)
        assert prime(l) and max(8,m)<=l<=D and palette(a,D,l)
        assert len(u)==m and len(set(u))==m and all(0<=v<l for v in u)
        for idx,ds in cs:
            assert sum(u[i]*d for i,d in zip(idx,ds))%l
            count+=1
    assert count==39858
    print("PASS",len(R),count,"max m",21,"max D",41)
if __name__=="__main__":main()
