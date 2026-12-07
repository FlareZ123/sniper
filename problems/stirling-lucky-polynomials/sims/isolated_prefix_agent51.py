#!/usr/bin/env python3
"""Literal diagnostic of the isolated-singleton-gap collision mechanism."""
from itertools import permutations
from random import Random
from math import comb
import argparse

def park(w):
    occ=set(); out=[]
    for a in w:
        v=a
        while v in occ: v+=1
        occ.add(v);out.append(v-a)
    return tuple(out),occ

def scan(low,sel,m,n):
    counts={}
    for a in low:counts[a]=counts.get(a,0)+1
    for a in sel:counts[a]=2
    c=0;occ=set()
    for v in range(1,2*n+1):
        c+=counts.get(v,0)
        if c:occ.add(v);c-=1
    assert c==0
    i=m+1;T=0;good=set()
    while i<=n-2:
        if i-1 in occ:i+=1
        else:
            T+=1
            if i not in sel:i+=1
            else:
                if i+1 not in sel and i+2 not in sel:
                    assert i-1 not in occ and i in occ and i+1 in occ and i+2 not in occ
                    good.add(i)
                i+=3
    assert T>=n-m-len(low)-4*len(sel)-2
    return good,occ

def split(w,m):
    gaps=[[]];low=[]
    for x in w:
        if x<=m:low.append(x);gaps.append([])
        else:gaps[-1].append(x)
    return low,gaps

def join(low,gaps):
    w=[]
    for i,a in enumerate(low):w.extend(gaps[i]);w.append(a)
    w.extend(gaps[-1]);return tuple(w)

def check(w,m,r,exhaustive=False):
    n=len(w)//2;low,gaps=split(w,m);sel={x for g in gaps[:r] for x in g}
    lowpre=low[:r-1];d0,occ0=park(join(lowpre,gaps[:r]));good,occ=scan(lowpre,sel,m,n)
    assert occ0==occ
    isolated={v for v in sel if v-1 not in occ and v in occ and v+1 in occ and v+2 not in occ}
    assert good<=isolated
    ix=[i for i,g in enumerate(gaps[:r]) if len(g)==2 and g[0] in isolated]
    vals=[gaps[i][0] for i in ix]
    if len(ix)<2:return 0,0
    d,_=park(w);num=0
    for order in permutations(vals) if exhaustive else [sorted(vals),sorted(vals,reverse=True)]:
        ng=gaps.copy()
        for i,v in zip(ix,order):ng[i]=[v,v]
        nw=join(low,ng)
        assert park(join(lowpre,ng[:r]))==(d0,occ0)
        assert park(nw)[0]==d
        for v in range(1,n+1):
            i=nw.index(v);j=nw.index(v,i+1)
            assert all(x>v for x in nw[i+1:j])
        num+=1
    return 1,num

def words(n):
    if n==0:yield ();return
    for w in words(n-1):
        for p in range(len(w)+1):yield w[:p]+(n,n)+w[p:]

def randomword(n,rng):
    w=[]
    for i in range(1,n+1):
        p=rng.randrange(len(w)+1);w[p:p]=[i,i]
    return tuple(w)

def main():
    pa=argparse.ArgumentParser();pa.add_argument('--exact',type=int,default=6);pa.add_argument('--random',type=int,default=4000);a=pa.parse_args()
    for n in range(2,a.exact+1):
        N=O=P=0
        for w in words(n):
            for m in range(1,n):
                for r in range(1,2*m+2):
                    o,p=check(w,m,r,True);N+=1;O+=o;P+=p
        print('n',n,'prefixes/orbits/permutations',N,O,P,flush=True)
    rng=Random(51416813);O=P=0
    for _ in range(a.random):
        n=rng.randrange(20,501);m=rng.randrange(max(1,n//3),min(n-1,2*n//3)+1);w=randomword(n,rng);r=rng.randrange(1,min(2*m+1,n//4)+1)
        o,p=check(w,m,r);O+=o;P+=p
    print('random prefixes/orbits/permutations',a.random,O,P)
    hchecks=0
    for s in range(1,41):
        for I in range(s+1):
            for B in range(s+1):
                lhs=sum(comb(I,k)*comb(s-I,B-k)*16**(B-k) for k in range(max(0,B-s+I),min(I,B)+1))
                assert lhs*s**B<=comb(s,B)*(16*s-15*I)**B
                hchecks+=1
    print('exact hypergeometric inequalities',hchecks,'PASS')
    print('PASS; analytic proof, not an image census')

if __name__=='__main__':main()
