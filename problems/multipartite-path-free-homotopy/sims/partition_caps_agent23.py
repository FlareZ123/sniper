#!/usr/bin/env python3
"""Exact small-instance checks for the partition-cap Morse matching and cycle basis.
Run python3 partition_caps_agent23.py [max_n=7]. No third-party dependencies.
The manuscript is the proof; these checks are independent finite sanity tests.
"""
from itertools import product, combinations
from math import comb
from collections import deque
import sys


def compositions(n):
    if n == 0:
        yield ()
    else:
        for a in range(1, n+1):
            for tail in compositions(n-a):
                yield (a,)+tail


def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            r[i+j]+=a*b
    return r


def wedge(c, d):
    """Integer exterior product of bitmask-indexed chains."""
    out={}
    for a,x in c.items():
        for b,y in d.items():
            if a&b: continue
            inv=sum((a>>(i+1)).bit_count() for i in range(b.bit_length()) if b>>i&1)
            out[a|b]=out.get(a|b,0)+(-1 if inv&1 else 1)*x*y
    return {k:v for k,v in out.items() if v}


def boundary(c):
    out={}
    for a,x in c.items():
        k=0
        for i in range(a.bit_length()):
            if a>>i&1:
                b=a^(1<<i)
                out[b]=out.get(b,0)+(-1 if k&1 else 1)*x
                k+=1
    return {k:v for k,v in out.items() if v}


def check(ns,cs,d):
    n=sum(ns); r=len(ns)
    offsets=[sum(ns[:i]) for i in range(r)]
    anchors=[1<<j for j in offsets]
    amask=sum(anchors); blocks=[((1<<s)-1)<<a for s,a in zip(ns,offsets)]
    faces={f for f in range(1<<n) if sum(min((f&v).bit_count(),c) for v,c in zip(blocks,cs))<d}
    pairs={}; crit=[]
    for f in sorted(faces):
        h=f&~amask; j=f&amask
        saturated=[i for i,(v,c) in enumerate(zip(blocks,cs)) if (h&v).bit_count()>=c]
        if saturated:
            a=anchors[saturated[0]]
        else:
            a=anchors[0]
        if (f^a) in faces:
            if not f&a:
                assert f not in pairs and f|a not in pairs
                pairs[f]=f|a; pairs[f|a]=f
        else:
            assert not f&a and not saturated and f.bit_count()==d-1
            crit.append(f)
    assert len(pairs)+len(crit)==len(faces)
    assert pairs[0]==anchors[0]
    # Check all Hasse edges, oriented upward only on matched pairs.
    succ={f:[] for f in faces}; indeg={f:0 for f in faces}
    for f in faces:
        for i in range(n):
            if not (f>>i&1): continue
            g=f^(1<<i)
            a,b=(g,f) if pairs.get(g)==f else (f,g)
            succ[a].append(b); indeg[b]+=1
    todo=deque(f for f in faces if indeg[f]==0); count=0
    while todo:
        f=todo.popleft(); count+=1
        for g in succ[f]:
            indeg[g]-=1
            if indeg[g]==0: todo.append(g)
    assert count==len(faces)
    p=[comb(r-1,j) for j in range(r)]
    for s,c in zip(ns,cs): p=mul(p,[comb(s-1,j) for j in range(c)])
    expected=p[d-1] if d-1<len(p) else 0
    assert len(crit)==expected
    # Verify the explicit cycles and triangular unit leading critical-face coordinates.
    critset=set(crit)
    for f in crit:
        h=f&~amask; j=f&amask
        z={0:1}
        for i,v in enumerate(blocks):
            for x in range(n):
                if h&v&(1<<x): z=wedge(z,{1<<x:1,anchors[i]:-1})
        for a in anchors[1:]:
            if a&j: z=wedge(z,{a:1,anchors[0]:-1})
        assert not boundary(z)
        assert set(z)<=faces and abs(z[f])==1
        for g in critset&set(z):
            assert g==f or (g&~amask)<h
    # Check reduced Euler characteristic independently.
    euler=sum((-1 if f.bit_count()%2==0 else 1) for f in faces)
    assert euler==(-1)**(d-2)*expected
    return len(faces), len(crit)


def main(limit):
    cases=faces=cycles=0
    for n in range(1,limit+1):
        for ns in compositions(n):
            for cs in product(*(range(1,s+1) for s in ns)):
                for d in range(2,n+2):
                    f,c=check(ns,cs,d)
                    cases+=1; faces+=f; cycles+=c
        print(f'n <= {n}: {cases} cases, {faces} augmented faces, {cycles} integral cycles',flush=True)
    print('PASS: all matching, acyclicity, coefficient, Euler and cycle checks')

if __name__=='__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 7)
