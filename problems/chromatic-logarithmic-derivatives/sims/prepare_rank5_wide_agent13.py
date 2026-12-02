#!/usr/bin/env python3
"""Generate the exact Agent35 core model, and verify independent Burnside counts.
Usage: python prepare_rank5_wide_agent13.py input.txt [mode log1 log2 ...]
The logs must include every core relevant to mode (zero-case cores optional).
"""
import collections, pathlib, runpy, sys
from collections import Counter
old=runpy.run_path(str(pathlib.Path(__file__).with_name("rank5-balanced-agent35.py")))
cores=old["representatives"](old["get_all"]())
assert Counter(map(len,cores))=={5:1,6:4,7:8,8:13,9:15,10:15,11:7,12:4}
groups=[old["maps"](S,S,True) for S in cores]
for A in groups:assert len(A)==len(set(A))
with open(sys.argv[1],"w") as f:
    print(len(cores),file=f)
    for i,(S,A) in enumerate(zip(cores,groups)):
        print(i,len(S),len(A),file=f);print(*S,file=f)
        for a in A:print(*a,file=f)
def cycles(a):
    seen=set();c=[]
    for i in range(len(a)):
        if i in seen:continue
        j=i;k=0
        while j not in seen:seen.add(j);k+=1;j=a[j]
        c.append(k)
    return c
def fixed(c,L,m=1):
    rem=L-m*sum(c)
    if rem<0:return 0
    d=[1]+[0]*rem
    for v in c:
        for j in range(v,rem+1):d[j]+=d[j-v]
    return sum(d)
def bounded(c,L,m,h):
    rem=L-m*sum(c)
    if rem<0 or h<m:return 0
    d={0:1}
    for v in c:
        e=Counter()
        for k,n in d.items():
            for a in range(h-m+1):
                if k+a*v<=rem:e[k+a*v]+=n
        d=e
    return sum(d.values())
def spread(c,L,m=1,maxm=None,exact2=False):
    p=sum(c);d={(0,False,False):1}
    for v in c:
        e=Counter()
        for (k,z,t),n in d.items():
            for a in range(3):e[(k+v*a,z or a==0,t or a==2)]+=n
        d=e
    out=0
    for (k,z,t),n in d.items():
        if not z or (exact2 and not t):continue
        b=(L-k)//p
        if maxm is not None:b=min(b,maxm)
        out+=n*max(0,b-m+1)
    return out
def one(c,L,s,cap=None):
    out=0
    for i,v in enumerate(c):
        if v!=1:continue
        rest=c[:i]+c[i+1:]
        out+=fixed(rest,L-s,4) if cap is None else bounded(rest,L-s,4,cap)
    return out
def relevant(p,m):
    return (m in ("spread2","min5") or m=="min4hi" and p>=11 or
            m in ("one-short","min3top") and p==12 or m=="fullsmall" and p<=7 or
            m=="full8" and p==8 or m=="min4mid" and 9<=p<=10 or
            m=="min3p"+str(p) and 9<=p<=11)
def expected(i,m,L=55):
    p=len(cores[i]);A=groups[i]
    if not relevant(p,m):return 0
    out=0
    for a in A:
        c=cycles(a)
        if m=="spread2":v=spread(c,L,exact2=True)
        elif m=="min5":v=fixed(c,L,5)-spread(c,L,5)
        elif m in ("min4hi","min4mid"):v=fixed(c,L,4)-fixed(c,L,5)-spread(c,L,4,4)
        elif m=="one-short":v=sum(one(c,L,s)-one(c,L,s,s+2) for s in (1,2,3))
        elif m in ("fullsmall","full8"):
            v=fixed(c,L,1)-spread(c,L,1)-fixed(c,L,5)+spread(c,L,5)
        elif m=="min3top":
            v=fixed(c,L,3)-fixed(c,L,4)-one(c,L,3)-spread(c,L,3,3)+one(c,L,3,5)
        elif m in ("min3p9","min3p10","min3p11"):
            v=fixed(c,L,3)-fixed(c,L,4)-spread(c,L,3,3)
        else:raise ValueError(m)
        out+=v
    assert out%len(A)==0
    return out//len(A)
if len(sys.argv)>2:
    mode=sys.argv[2];records={};tot=Counter()
    for path in sys.argv[3:]:
        lines=pathlib.Path(path).read_text().splitlines()
        assert lines[-1].startswith("PASS mode "+mode+" ") and lines[-1].endswith("limit 55")
        for line in lines:
            if not line.startswith("CORE "):continue
            t=line.split();d={t[j]:int(t[j+1]) for j in range(0,t.index("sec"),2)}
            i=d["CORE"];assert i not in records
            assert d["p"]==len(cores[i]) and d["orbit"]==expected(i,mode)
            assert d["orbit"]==d["invalid"]+d["tested"]
            assert d["tested"]==d["quick"]+d["fallback"] and d["witnesses"]==0
            records[i]=d;tot.update({k:v for k,v in d.items() if k not in ("CORE","p")})
    assert all(i in records for i,S in enumerate(cores) if relevant(len(S),mode))
    print("BURNSIDE PASS",mode,dict(tot))
