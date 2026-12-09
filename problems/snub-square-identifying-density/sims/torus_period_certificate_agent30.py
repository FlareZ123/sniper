#!/usr/bin/env python3
"""Exact small even period-lattice exclusion. Python stdlib + C++17/BMI2."""
from array import array
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction
from math import gcd
from pathlib import Path
from struct import pack
from subprocess import run
from tempfile import TemporaryDirectory
import argparse, sys
import patch21_certificate_agent30 as cert
from patch21_certificate_agent30 import (SCALE, SHIFTS, DATA, g, reflect, ball, closed,
                                         SHIFTS21, projector, pairs, adjust)

P = sorted((x,y) for x in range(-2,3) for y in range(-2,3) if abs(x)+abs(y)<4)
M = 70179996
INF = 2147483647

def charges(out):
    oldvs = sorted(ball((0,0),2)); assert len(oldvs)==17
    oldparts = pairs(range(1<<17),17); root=1<<oldvs.index((0,0))
    old = adjust(oldvs,oldparts,[22*SCALE*bool(p&root) for p in range(1<<17)],SHIFTS,DATA,612)
    S=set(P); idx={v:i for i,v in enumerate(P)}; assert set(oldvs)<=S
    cs=set(); centers=set().union(*(ball(v,2) for v in S))
    for v in centers:
        a=closed(v)
        if a<=S: cs.add(a)
        for w in ball(v,2)-{v}:
            b=a^closed(w)
            if b<=S: assert b; cs.add(b)
    cm=[sum(1<<idx[u] for u in c) for c in cs if not any(d<c for d in cs)]
    assert len(cm)==29
    rl,rh=projector(tuple(map(reflect,P)),idx,21); patterns=[]; total=0
    for p in range(1<<21):
        if not all(p&m for m in cm):continue
        total+=1
        if p<=(rl[p&1023]|rh[p>>10]):patterns.append(p)
    assert (total,len(patterns))==(1531964,766987)
    parts=pairs(patterns,21); al,ah=projector(oldvs,idx,21)
    charge=[old[al[l]|ah[r]] for l,r in parts]
    charge=adjust(P,parts,charge,SHIFTS21,Path(cert.__file__).with_suffix('.b64').read_text().strip(),1059)
    assert (min(charge),charge.count(M))==(M,1)
    q=array('i',[INF])*(1<<21)
    assert q.itemsize==4 and sys.byteorder=='little'
    for p,z in zip(patterns,charge):
        e=z-M; assert 0<=e<INF
        q[p]=q[rl[p&1023]|rh[p>>10]]=e
    assert sum(z!=INF for z in q)==total
    with open(out,'wb') as f:q.tofile(f)

def lattices(n):
    assert n%4==0
    L=[(a,b,n//(4*a)) for a in range(1,n//4+1) if n//4%a==0 for b in range(a)]
    for a,b,d in L:
        if a in (1,2,3) or d*a//gcd(a,b) in (1,2,3):continue
        def contains(x,y):return y%d==0 and (x-y//d*b)%a==0
        R=[(aa,bb,dd) for aa,bb,dd in L if contains(0,aa) and contains(dd,bb)]
        assert len(R)==1
        if (a,b,d)<=R[0]:yield a,b,d

def problem(n,a,b,d):
    k=(9*n-1)//28; B=22*SCALE*k-M*n
    assert 0<=B<INF and Fraction(k-1,n)<Fraction(M,22*SCALE) and n<=128
    vs=[(x,y) for x in range(2*a) for y in range(2*d)];idx={v:i for i,v in enumerate(vs)}
    def rep(v):
        x,y=v; h,y=divmod(y,2*d);return ((x-h*2*b)%(2*a),y)
    cs=set()
    for v in vs:
        cs.add(frozenset(idx[rep(w)] for w in closed(v)))
        for w in ball(v,2)-{v}:cs.add(frozenset(idx[rep(u)] for u in closed(v)^closed(w)))
    cs=sorted((c for c in cs if not any(t<c for t in cs)),key=lambda c:tuple(sorted(c)))
    ints=[a,b,d,n,k,B,len(cs)]
    for v in vs:ints.extend(idx[rep(g(v,u))] for u in P)
    for c in cs:ints.extend([len(c),*sorted(c)])
    return pack('<'+'i'*len(ints),*ints)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('sizes',type=int,nargs='*',default=[72])
    parser.add_argument('--jobs',type=int,default=1)
    args=parser.parse_args()
    eligible=[n for n in range(4,129,4) if (9*n-1)//28*22*SCALE>=M*n]
    assert eligible==[72,100,128]
    assert all(n in eligible for n in args.sizes)
    with TemporaryDirectory() as tmp:
        q=Path(tmp)/'q.bin'; exe=Path(tmp)/'search'
        charges(q)
        run(['g++','-O3','-mbmi2','-std=c++17',str(Path(__file__).with_suffix('.cpp')),'-o',str(exe)],check=True)
        def search(item):
            n,a,b,d=item
            r=run([str(exe),str(q)],input=problem(n,a,b,d),capture_output=True,check=True)
            s=r.stdout.decode().strip(); assert s.startswith('EXCLUDED ')
            print(s,flush=True)
        for n in args.sizes:
            L=list(lattices(n)); assert len(L)=={72:15,100:16,128:33}[n]
            with ThreadPoolExecutor(max_workers=args.jobs) as pool:list(pool.map(search,[(n,*l) for l in L]))
            print('Excluded all',len(L),'reflection-reduced HNF lattices of area',n,flush=True)
if __name__=='__main__':main()
