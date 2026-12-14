#!/usr/bin/env python3
"""Exhaustive mass-five four-type scalar census; exact C++ coset solver.
Run from any directory. Requires Python 3 and a C++17 compiler (g++).
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import prod
from pathlib import Path
import subprocess, tempfile, sys
from quad_aligned_mass5_agent103 import parity, comps, inconsistent

SHAPES=((4,5,8,10),(4,5,6,8),(4,5,8,12),(4,5,8,14))

def unique_profiles(E):
    U=tuple(g for g in range(4,16) if g not in E)
    out=[]
    for i in range(4):
        qs=[]
        for Q in combinations(U,2):
            gaps=[sum(1-2*(g in Q) for g in U if parity(w&g))+sum(1-2*(j==i) for j,g in enumerate(E) if parity(w&g)) for w in range(16)]
            if gaps[0]==0 and min(gaps[1:])>0:qs.append(Q)
        assert qs
        out.append(qs[0])
    return out

@lru_cache(None)
def perms(E):
    GL=[(a,b) for a,b in product(range(1,4),repeat=2) if a!=b]
    def lin(x,ab):return (ab[0] if x&1 else 0)^(ab[1] if x&2 else 0)
    out=set()
    for A,B,L in product(GL,GL,product(range(4),repeat=2)):
        f=tuple(4*lin(g>>2,A)+(lin(g&3,B)^lin(g>>2,L)) for g in E)
        if set(f)==set(E):out.add(tuple(E.index(g) for g in f))
    return tuple(sorted(out))

@lru_cache(None)
def fiber_options(m,p):
    if m<=2:vs=combinations_with_replacement(range(p),2*m+1)
    else:vs={tuple(sorted((t,)*(2*m-1)+s)) for t in range(1,p) for s in combinations_with_replacement(range(p),2)}
    out=[]
    for v in vs:
        if not any(v):continue # all-three theorem excludes an entirely in-H marked type
        M=max((v.count(t) for t in range(1,p)),default=0)
        a=max(0,M-m-1);b=max(0,M-m,int(0 not in v))
        d=m-a
        if d<=2:out.append((v,d,b-a,sum(v)%p))
    return sorted(out)

def canonical(f,p,E):
    return min(tuple(g[i] for i in perm) for s in range(1,p) for g in [tuple(tuple(sorted(s*x%p for x in v)) for v in f)] for perm in perms(E))

def census(p,E):
    raw=0;cases=set();masscounts=Counter()
    for m in comps(p,4):
        for a in product(*(fiber_options(x,p) for x in m)):
            d=sum(x[1] for x in a)
            if d>2 or (d==2 and not all(x[2]==1 for x in a)) or sum(x[3] for x in a)%p:continue
            f=tuple(x[0] for x in a)
            raw+=1;masscounts[tuple(sorted(m))]+=1
            cases.add(canonical(f,p,E))
    return raw,sorted(cases),masscounts

@lru_cache(None)
def profiles(E,r):
    U=tuple(g for g in range(4,16) if g not in E)
    seen=set();out=[]
    for Q in combinations(U,r):
        gap=[sum(1-2*(g in Q) for g in U if parity(w&g)) for w in range(16)]
        if min(gap)<0:continue
        deg={}
        for w,G in enumerate(gap):
            u=sum(parity(w&g)<<i for i,g in enumerate(E));d=4-r-G
            if d%2!=(r+parity(u))%2:d-=1
            if d>=0:deg[u]=max(deg.get(u,-1),d)
        ds=tuple(sorted(deg.items()))
        if ds not in seen:out.append((Q,ds));seen.add(ds)
    return out

def cubic_check(f,p,E):
    # Every pool has size <p, so ordinary averaging over a fixed-count slice
    # is defined, including degree 3. Large equal-projection groups are split.
    a=[]
    for i,v in enumerate(f):
        for t,n in sorted(Counter(v).items()):
            while n>=p:a.append((i,t,p-1));n-=p-1
            if n:a.append((i,t,n))
    n=tuple(x[2] for x in a);t=[x[1] for x in a]
    pivot=next(i for i,v in enumerate(t) if v)
    inds=[i for i in range(len(a)) if i!=pivot];inv2=pow(2,-1,p)
    data=[]
    for k in product(*(range(v+1) for v in n)):
        if sum(x*y for x,y in zip(k,t))%p:continue
        e=0
        for (i,_,_),ki in zip(a,k):e^=(ki&1)<<i
        z=tuple((k[i]-n[i]*inv2)%p for i in inds)
        y=1 if not any(k) else -1 if k==n else 0
        data.append((e,z,y))
    v=len(inds)
    for r in (1,0):
        for Q,ds in profiles(E,r):
            ms=[(u,a) for u,d in ds for k in range(d%2,d+1,2) for a in combinations_with_replacement(range(v),k)]
            rs=([(-1 if parity(e&u) else 1)*prod(z[i] for i in a)%p for u,a in ms]+[abs(y) if r%2==0 else y%p] for e,z,y in data)
            if inconsistent(rs,p):return Q,len(data),len(ms)
    return None

def run(exe,E,p=5):
    print('shape',E,'unique profiles',unique_profiles(E),'perms',perms(E),flush=True)
    raw,cases,masses=census(p,E)
    print('raw',raw,'canonical',len(cases),'by masses',sorted(masses.items()),flush=True)
    inp=[f'{p} '+ ' '.join(map(str,E))+f' {len(cases)}']
    for f in cases:inp.append(' '.join(str(x) for v in f for x in (len(v),*v)))
    res=subprocess.run([str(exe)],input='\n'.join(inp)+'\n',text=True,stdout=subprocess.PIPE,check=True)
    print(res.stdout,end='',flush=True)
    residual=[]
    for line in res.stdout.splitlines():
        if line.startswith('survivor '):
            i=int(line.split()[1]);f=cases[i];c=cubic_check(f,p,E)
            print('higher-degree terminal',i,f,c,flush=True)
            if c is None:residual.append(f)
    assert f'tested {len(cases)} survive ' in res.stdout
    print('FINAL survivors',len(residual),flush=True)
    assert not residual

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/'quad_coset_agent103'
        source=Path(__file__).with_name('quad_coset_agent103.cpp')
        subprocess.run(['g++','-std=c++17','-O3',str(source),'-o',str(exe)],check=True)
        for i in ([int(sys.argv[1])] if len(sys.argv)>1 else range(len(SHAPES))):run(exe,SHAPES[i])
