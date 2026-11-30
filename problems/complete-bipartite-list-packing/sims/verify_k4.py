"""Exact certificate for the sharp four-side list-packing threshold.
No LP, floating point, NumPy or SciPy used.
Run python verify_k4.py k4-cert.txt.
"""
from itertools import permutations, combinations
from collections import Counter, defaultdict
from fractions import Fraction
from pathlib import Path
import sys

D=4
P=list(permutations(range(D)))
ROW=[tuple(p.index(j) for j in range(D)) for p in P]

def profiles(mask=1, rem=(4,4,4,4), x=()):
    if mask==16:
        if rem==(0,0,0,0): yield x
        return
    for n in range(1+min(rem[j] for j in range(D) if mask>>j&1)):
        yield from profiles(mask+1,tuple(rem[j]-n*(mask>>j&1) for j in range(D)),x+(n,))

def canon(x):
    return min(tuple(x[sum(1<<p[j] for j in range(D) if mask>>j&1)-1] for mask in range(1,16)) for p in P)

def make_lists(profile):
    L=[[] for _ in range(D)]; types=[]
    for mask,n in enumerate(profile,1):
        for _ in range(n):
            c=len(types);types.append(mask)
            for i in range(D):
                if mask>>i&1:L[i].append(c)
    assert all(len(l)==D for l in L)
    return L,types

def forbidden(L,m,index):
    assert 0<=index<24**3
    a=index//(24**2);b=index//24%24;c=index%24
    f=[0]*m
    for l,row in zip(L,(ROW[0],ROW[a],ROW[b],ROW[c])):
        for x,j in zip(l,row):f[x]|=1<<j
    return f

def bad(f,B):
    return any(sum((f[c]&J)==J for c in B)>D-J.bit_count() for J in range(1,16))

def verify(path):
    cert=Path(path).read_text().splitlines(); raw=list(profiles());C=sorted({canon(x) for x in raw},key=lambda x:(sum(x),x))
    assert len(raw)==4079 and len(C)==332 and len(cert)==len(C)
    nu=nw=ns=0;minweight=None
    for p,line in zip(C,cert):
        L,types=make_lists(p);m=len(types)
        if ':' not in line:
            f=forbidden(L,m,int(line));assert not bad(f,range(m))
            nu+=1;continue
        support=[]
        for term in line.split():
            idx,w=term.split(':');weight=Fraction(w);assert weight>0
            support.append((forbidden(L,m,int(idx)),weight))
        W=sum((w for _,w in support),Fraction(0));assert W>=64
        minweight=W if minweight is None else min(minweight,W)
        sizes=Counter();counts=defaultdict(Fraction)
        for B in combinations(range(m),D):
            key=tuple(sorted(types[c] for c in B));sizes[key]+=1
            for f,w in support:
                if bad(f,B):counts[key]+=w
        assert all(counts[key]<=size for key,size in sizes.items()),(p,line)
        nw+=1;ns+=len(support)
    assert (nu,nw,ns)==(299,33,366)
    print(f'PASS: {len(raw)} labeled profiles, {len(C)} orbits, {nu} universal, {nw} weighted ({ns} support points), min weight {minweight}')

if __name__=='__main__':verify(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('k4-cert.txt'))
