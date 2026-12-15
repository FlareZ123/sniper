#!/usr/bin/env python3
"""Retain adaptive extra linear quotient/norm directions."""
import sys,math
from itertools import combinations
import numpy as np
from group_proj40 import projection

def basis(xs):
    piv={}
    for x in xs:
        x=int(x)
        while x:
            i=x.bit_length()-1
            if i in piv:x^=piv[i]
            else:piv[i]=x;break
    return piv

def reduce(x,b):
    for i in sorted(b,reverse=True):
        if x>>i&1:x^=b[i]
    return x

def read(f):
    raw=[]
    for s in open(f):
        if s.startswith('L '):
            _,l,x=s.split();assert int(l)==len(raw)+1
            raw.append(x);continue
        i=int(s.split()[0]);a=[]
        for x in raw:
            r=np.frombuffer(x.encode(),dtype=np.uint8)-48
            assert np.all(r<=3)
            a.append(np.flatnonzero(np.concatenate([r&1,r>>1])))
        assert len(a)==15
        yield i,a
        raw=[]
    assert not raw

def extend(rows,a,extra=1):
    n,p0=projection(rows)
    p=np.array(p0+p0,dtype=np.int32);D=len(p0).bit_length();N=1<<D
    # Complement in the full quotient-plus-norm dual space.
    forms=[sum(((p[1<<i]>>j)&1)<<i for i in range(D)) for j in range(n)]
    b=basis(forms);assert len(b)==n
    comp=[]
    for i in range(D):
        x=1<<i
        if reduce(x,b):comp.append(x);b=basis(list(b.values())+[x])
    assert len(comp)==D-n
    if n+extra>D:extra=D-n
    sub={}
    vv=[0]
    for x in comp:vv +=[v^x for v in vv]
    for xs in combinations(vv[1:],extra):
        bs=basis(xs)
        if len(bs)==extra:sub[tuple(sorted(bs.values()))]=list(bs.values())
    parity=np.array([i.bit_count()&1 for i in range(N)],dtype=np.int32)
    idx=np.arange(N,dtype=np.int32);best=None
    for bs in sub.values():
        pp=p.copy()
        for j,x in enumerate(bs):pp|=parity[idx&x]<<(n+j)
        sets=[np.unique(pp[x]) for x in a]
        # Compare integer products exactly, not floating logs.
        score=math.prod(max(1,len(s)) for s in sets)
        if best is None or score<best[0]:best=(score,n+extra,sets,bs)
    return best

if __name__=='__main__':
    extra=int(sys.argv[1])
    excluded=set(map(int,open(sys.argv[2]).read().split()))
    rows={int(s.split()[0]):s.split()[-1] for s in open(sys.argv[3])}
    seen=set()
    for f in sys.argv[4:]:
        for id,a in read(f):
            if id in excluded:continue
            assert id in rows and id not in seen;seen.add(id)
            _,n,sets,bs=extend(rows[id],a,extra)
            print(id,n)
            for s in sets:print(len(s),*s)
    assert seen==set(rows)-excluded
