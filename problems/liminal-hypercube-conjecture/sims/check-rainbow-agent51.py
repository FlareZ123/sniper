"""Finite constructive regression, not the proof. All sets as integer masks."""
from itertools import combinations
from math import comb
from random import Random

def one_rainbow(coords):
    n=len(coords)
    if n==3: return {2:(1<<coords[0])|(1<<coords[1])}
    if n==4:
        a,b,c,d=map(lambda i:1<<i,coords)
        return {2:a|b,3:a|c|d}
    u,v=1<<coords[-2],1<<coords[-1]
    return {2:u|v,**{i+1:s|v for i,s in one_rainbow(coords[:-2]).items()},n-1:sum(1<<j for j in coords[:-1])}

def filler(coords):
    return {1:1<<coords[0],**one_rainbow(coords[1:])}

def half_family(coords,k,L,mode):
    x=1<<coords[0]; Y=coords[1:k+1]
    result={2:[x|(1<<y) for y in Y]}
    if mode=='simple':
        W=coords[k+1:2*k+1]; F=filler(coords[2*k+1:])
        for i in range(3,L+1): result[i]=[x|(1<<w)|F[i-2] for w in W]
    else:
        r=2
        while comb(r,2)<2*k: r+=1
        pairs=[(1<<u)|(1<<v) for u,v in combinations(coords[k+1:k+r+1],2)]
        result[3]=[x|p for p in pairs[:k]]
        F=filler(coords[k+r+1:])
        for i in range(4,L+1): result[i]=[x|p|F[i-3] for p in pairs[k:2*k]]
    return result

def all_family(coords,k,mode):
    N=len(coords); L=N//2; full=sum(1<<i for i in coords)
    early=half_family(coords,k,L,mode)
    late=half_family(coords,k,N-L-1,mode)
    return {**early,**{N-i:[full^s for s in sets] for i,sets in late.items()}}

def check(n,k,mode):
    N=n-1; full=(1<<n)-1; fam=all_family(list(range(1,n)),k,mode)
    assert sorted(fam)==list(range(2,n-2))
    members=[]
    for i,sets in sorted(fam.items()):
        assert len(set(sets))==k and all(s.bit_count()==i for s in sets)
        for s in sets:
            assert not s&1
            for j,t in members:
                assert s&t!=t
                assert (s^t).bit_count()>=i-j+2
            members.append((i,s))
    star=[0]+[1<<i for i in range(k-1)]
    for first in (0,1):
        initial=[v^first for v in star]
        for i,s in members:
            assert s not in initial
            assert s.bit_count()>i-1
            for v in initial:
                if v.bit_count()==2: assert (v^s).bit_count()>i-2
        last=[full^(1<<i) for i in range(k)]
        for s in last:
            assert s.bit_count()==n-1
            assert all((s^t).bit_count()>n-2-i for i,t in members)
            assert all((s^v).bit_count()>n-4 for v in initial if v.bit_count()==2)
        assert all((full^t).bit_count()>n-2-i for i,t in members)
    return len(members)

if __name__=='__main__':
    rng=Random(51); cases=sets=0
    for k in range(2,31):
        r=2
        while comb(r,2)<2*k:r+=1
        for mode,base in [('simple',4*k+2),('pairs',2*k+2*r)]:
            for n in (base,base+1,base+rng.randint(2,10)):
                sets+=check(n,k,mode);cases+=1
    print('constructive cases',cases,'rainbow sets',sets)
