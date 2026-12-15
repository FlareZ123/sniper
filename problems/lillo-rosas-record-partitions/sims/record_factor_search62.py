#!/usr/bin/env python3
"""Independent exact rational factor/peel check and broom formula."""
import argparse, collections, functools, math, time
from sympy.polys.factortools import dup_zz_factor
from sympy.polys.domains import ZZ
from collections import Counter, defaultdict
from fractions import Fraction as F

def conv(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return tuple(c)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--n',type=int,default=10)
    a=p.parse_args()
    start=time.monotonic()
    trees=[()]; order=[1]; ids={():0}; R=[(0,1)]
    @functools.lru_cache(None)
    def prunes(t):
        ans=Counter({():1})
        ch=trees[t]
        for c,mult in Counter(ch).items():
            rest=list(ch);rest.remove(c)
            for f,m in prunes(c):
                ans[(ids[tuple(sorted(rest+list(f)))],)]+=mult*m
        return tuple(ans.items())
    def generate(m,lo=0):
        if not m:
            yield ();return
        for c in range(lo,len(trees)):
            if order[c]>m:break
            for tail in generate(m-order[c],c):yield (c,)+tail
    def fac(pol):
        g=math.gcd(*pol)
        _,pairs=dup_zz_factor([v//g for v in reversed(pol)],ZZ)
        return tuple((tuple(int(x) for x in f),int(m)) for f,m in pairs)
    for n in range(2,a.n+1):
        for ch in list(generate(n-1)):
            i=len(trees);ids[ch]=i;trees.append(ch);order.append(n)
            pol=[0]*(n+1)
            for f,m in prunes(i):
                assert len(f)<=1
                q,s=(R[f[0]],order[f[0]]) if f else ((1,),0)
                scale=math.factorial(n-1)//math.factorial(s)
                for j,v in enumerate(q):pol[j+1]+=m*scale*v
            assert sum(pol)==math.factorial(n) and pol[-1]>0 and pol[1]==math.factorial(n-1)
            R.append(tuple(pol))
    facts=[fac(pol) for pol in R]
    inv=defaultdict(set)
    for i,fs in enumerate(facts):
        for f,e in fs:inv[f].add(i)
    queue=collections.deque(f for f,S in inv.items() if len(S)==1)
    alive=set(range(len(facts)))
    while queue:
        f=queue.popleft();S=inv[f]
        if len(S)!=1:continue
        i=next(iter(S));alive.remove(i)
        for g,e in facts[i]:
            inv[g].remove(i)
            if len(inv[g])==1:queue.append(g)
    assert not alive, ('unresolved core, not counterexample',len(alive))
    print('PASS rational factor peel:',len(trees),'rooted types,',len(inv),'factors, seconds',time.monotonic()-start)
    checked=0
    for m in range(2,a.n):
        t=ids[(0,)*m]
        for k in range(a.n-m):
            path=(F(1),)
            for j in range(k+1):path=conv(path,(F(j,j+1),F(1,j+1)))
            Q=tuple(math.comb(k+j,j) for j in range(m,-1,-1))
            pred=tuple(v/sum(Q) for v in conv(path,Q))
            assert pred==tuple(F(v,math.factorial(k+m+1)) for v in R[t])
            checked+=1
            if k+m+1<a.n:t=ids[(t,)]
    print('PASS exact broom formula:',checked,'cases')

if __name__=='__main__':main()
