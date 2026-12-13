#!/usr/bin/env python3
"""Exact degree-five block entropy potential, tight patterns and amplification.
Only Python standard library. Run with --lean to print kernel-checkable guards.
"""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import combinations_with_replacement, permutations, product
from math import prod

D=5
L=(); C=(L,L); S=(L,L,C); B=(L,S)
# Exact exceptional shapes, followed by generic degree 1,2,3,4 states.
EX=(L,C,S); N=(1,3,6); A=(1,2,8)
DEG=(0,2,3,1,2,3,4)
G=(None,(Fraction(16),-8),(Fraction(16),-8),(Fraction(160),-13),(Fraction(16),-7))

@lru_cache(None)
def partitions(n):
    if n==0:return ((),)
    out=[]
    for p in partitions(n-1):
        out.append(tuple(sorted(((n-1,),)+p)))
        for i,g in enumerate(p):out.append(tuple(sorted(p[:i]+(g+(n-1,),)+p[i+1:])))
    return tuple(out)

def valid_parts(deg):
    return [p for p in partitions(len(deg)) if all(len(g)+max(deg[i] for i in g)<=D for g in p)]

# Generic positions are fixed individually; exact positions of equal shape may permute.
def coefficient(states):
    d=len(states);pp=valid_parts(tuple(DEG[s] for s in states))
    inds=[tuple(i for i,s in enumerate(states) if s==e) for e in range(3)]
    den=prod(len(tuple(permutations(ii))) for ii in inds)
    total=0
    for ps in product(*(permutations(ii) for ii in inds)):
        mp=dict(enumerate(range(d)))
        for ii,jj in zip(inds,ps):mp.update(zip(ii,jj))
        fixed=sum(tuple(sorted(tuple(sorted(mp[i] for i in g)) for g in p))==p for p in pp)
        cyc=[0,0,0];seen=set()
        for i,s in enumerate(states):
            if s>=3 or i in seen:continue
            cyc[s]+=1;j=i
            while j not in seen:seen.add(j);j=mp[j]
        total+=fixed*prod(a**c for a,c in zip(A,cyc))
    assert total%den==0
    return total//den

def mul(*terms):
    a,b=Fraction(1),0
    for u,v in terms:a*=u;b+=v
    return a,b

def guard_table():
    tight=[];strict=[]
    exact_parents={(0,0):2,(0,0,1):8}
    for d in range(1,5):
        for ss in combinations_with_replacement(range(7),d):
            f=coefficient(ss)
            if ss in exact_parents:
                assert f==exact_parents[ss];continue
            k=1+sum(N[s] for s in ss if s<3)
            a=mul((Fraction(f),-k),*(G[DEG[s]] for s in ss if s>=3));b=G[d]
            z,e=a[0]/b[0],a[1]-b[1]
            r=z**14*Fraction(448)**e
            assert r<=1,(d,ss,r)
            expected=(ss==(6,) or ss==(0,2) or ss in [(0,1,3),(0,1,4),(0,1,3,3),(0,1,3,4),(0,1,4,4)])
            assert (r==1)==expected,(d,ss,r,expected)
            entry=(d,ss,f,z,e,r)
            (tight if r==1 else strict).append(entry)
    return tight,strict

@lru_cache(None)
def size(T):return 1+sum(map(size,T))
@lru_cache(None)
def literal(T):
    out=set()
    for p in valid_parts(tuple(map(len,T))):
        for vals in product(*(literal(c) for c in T)):
            out.add(tuple(sorted(tuple(sorted(vals[i] for i in g)) for g in p)))
    return frozenset(out)
@lru_cache(None)
def count(T):
    d=len(T);pp=valid_parts(tuple(map(len,T)));groups=list(dict.fromkeys(T))
    inds=[tuple(i for i,t in enumerate(T) if t==g) for g in groups]
    aa=[count(g) for g in groups];den=prod(len(tuple(permutations(ii))) for ii in inds);total=0
    for ps in product(*(permutations(ii) for ii in inds)):
        mp={i:j for ii,jj in zip(inds,ps) for i,j in zip(ii,jj)}
        fixed=sum(tuple(sorted(tuple(sorted(mp[i] for i in g)) for g in p))==p for p in pp)
        cyc=[0]*len(groups);seen=set()
        for i,t in enumerate(T):
            if i in seen:continue
            cyc[groups.index(t)]+=1;j=i
            while j not in seen:seen.add(j);j=mp[j]
        total+=fixed*prod(a**c for a,c in zip(aa,cyc))
    assert total%den==0
    return total//den
@lru_cache(None)
def trees(n):
    if n==1:return ((),)
    out=set()
    for d in range(1,5):
        for ns in combinations_with_replacement(range(1,n),d):
            if sum(ns)==n-1:
                out.update(tuple(sorted(ts)) for ts in product(*(trees(k) for k in ns)))
    return tuple(sorted(out))

def main():
    tight,strict=guard_table()
    print('state guards',len(tight)+len(strict),'tight',len(tight),'strict',len(strict))
    print('tight',[(d,s,a) for d,s,a,*_ in tight])
    print('max strict ratio^14',max(t[-1] for t in strict))
    pp=valid_parts((0,2,1,1));mp={0:0,1:1,2:3,3:2}
    fixed=sum(tuple(sorted(tuple(sorted(mp[i] for i in g)) for g in p))==p for p in pp)
    assert len(pp)==14 and fixed==6
    nchecks=0
    for n in range(1,10):
        for T in trees(n):
            a=count(T);assert a==len(literal(T))
            if T not in EX:
                c,e=G[len(T)];assert (Fraction(a)/c)**14*Fraction(448)**(-n-e)<=1
            nchecks+=1
    print('literal recursive realization counts',nchecks)
    assert (size(S),count(S),size(B),count(B))==(6,8,8,16)
    Q=(L,L,L,L)
    for t in range(16):
        assert size(Q)==5+14*t and count(Q)==5*448**t
        Q=tuple(sorted((L,C,B,(Q,))))
    print('amplification 16 steps PASS; repeated generic swap 6 of 14 partitions fixed')
    import sys
    if '--lean' in sys.argv:
        print('import Std\n')
        for d,ss,f,z,e,r in sorted(tight+strict):
            lhs=z.numerator**14*448**max(e,0);rhs=z.denominator**14*448**max(-e,0)
            op='=' if r==1 else '<'
            print(f'example : {lhs} {op} {rhs} := by decide -- d={d}, states={ss}')
if __name__=='__main__':main()
