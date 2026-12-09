#!/usr/bin/env python3
"""Diagnostics for the support-greedy traceability bound (not a proof premise)."""
from itertools import combinations
from random import Random

def ex(a,b,c): return (a & ~(b|c)).bit_count()
def dist(a,b): return (a & ~b).bit_count()
def good(a,b,c):
    z=sorted([ex(a,b,c),ex(b,a,c),ex(c,a,b)])
    return not(z[-1]>=3 and z[-2]>=1)

def greedy(fam, r):
    if len(fam)<=1: return (fam[0] if fam else 0), [], 0
    a,b=max(combinations(fam,2),key=lambda ab: dist(*ab));d=dist(a,b)
    selected=[a,b];v=a|b;v0=v
    for h in fam:
        if (h&~v).bit_count()<2: continue
        for x,y in combinations(selected,2):
            assert dist(x,y)==d
            assert ex(h,x,y)==ex(x,h,y)==ex(y,h,x)==2
            assert dist(h,x)==dist(h,y)==d
        assert (h&~v).bit_count()==2
        v|=h;selected.append(h)
    assert all((h&~v).bit_count()<=1 for h in fam)
    m=len(selected)-2
    cs=[h&v0 for h in selected[2:]]
    ps=[h&~v0 for h in selected[2:]]
    assert all(p.bit_count()==2 for p in ps)
    assert all(not(p&q) for p,q in combinations(ps,2))
    if d>2 and m>=2:
        assert m*(d-2)<=r+d-4
        assert m<=r-1
    if d==2: assert len(set(cs))<=1
    return v,selected,d

def random_test():
    rng=Random(918271)
    cases=0; branches={}
    for r in range(3,8):
        for n in range(r+2, min(2*r+5,18)):
            pool=[sum(1<<j for j in c) for c in combinations(range(n),r)]
            for k in range(30):
                fam=[]
                for h in rng.sample(pool,min(65,len(pool))):
                    if all(good(h,x,y) for x,y in combinations(fam,2)):
                        fam.append(h)
                v,sel,d=greedy(fam,r);cases+=1
                branches[(d>2,len(sel)>2)]=branches.get((d>2,len(sel)>2),0)+1
    return cases,branches

def venn_test():
    cases=0
    # Venn cells for triples of r-uniform supports, excluding the common outside.
    for r in range(3,18):
        for p in range(r+1):
            for a in range(r-p+1):
                for b in range(r-p-a+1):
                    for c in range(min(r-p-a,r-p-b)+1):
                        x=r-p-b-c;y=r-p-a-b;z=r-p-a-c
                        if min(x,y,z)<0:continue
                        d=y+b
                        if max(x+c,x+b)>d or x<2:continue
                        if max(x,y,z)>=3 and sorted([x,y,z])[-2]>=1:continue
                        assert x==y==z==2
                        assert x+c==x+b==d
                        cases+=1
    return cases

def capacities():
    cases=0
    for s in range(1,151):
        A=s+3;t=6*A*A;n=2*t+s
        bound=A*A+3*A+sum(2*r+4*A+4 for r in range(3,A+1))
        assert bound==6*A*A-14 and n-bound>=t+1
        assert t>=s+3+3*A
        for r in range(3,A+1):
            assert 3*(t-4)>=n-r-3
            if r>=s+2: assert 2*(t-1)>=n-r
            else:
                delta=s+2-r
                assert 2*(t-2-delta)>=A+2
                assert 2+3*delta+2*(t-2-delta)==n-r
            cases+=1
    return cases

def structured_test():
    cases=0
    for r in range(3,25):
        core=(1<<(r-2))-1
        # All supports have the same r-2 core and disjoint two-coordinate petals.
        fam=[core|(3<<(r-2+2*i)) for i in range(12)]
        assert all(good(*z) for z in combinations(fam,3))
        v,sel,d=greedy(fam,r)
        assert d==2 and len(sel)==12
        # Pairwise core complements of size one: d=3, exactly r-1 supports.
        w=(1<<(r-1))-1
        fam=[(w^(1<<i))|(3<<(r-1+2*i)) for i in range(r-1)]
        assert all(good(*z) for z in combinations(fam,3))
        v,sel,d=greedy(fam,r)
        assert d==3 and len(sel)==r-1
        cases+=2
    return cases

if __name__=='__main__':
    print('Venn parameter cases:',venn_test())
    print('Capacity cases:',capacities())
    print('Random hereditary family cases and branch counts:',random_test())
    print('Structured sunflower/complement cases:',structured_test())
    print('PASS')
