#!/usr/bin/env python3
"""Corroboration for the one-sided boundary and trace asymptotic theorems.
No solver or floating point. Exhaustive t<=4, seeded random families t<=10.
"""
from itertools import combinations
from math import comb
import random

def intersecting(h):
    return all(a & b for a in h for b in h)

def bnd(h,t):
    down=sum((a^(1<<i)) not in h for a in h for i in range(t) if a>>i&1)
    up=sum((a|(1<<i)) not in h for a in h for i in range(t) if not a>>i&1)
    return down,up

def common_downset(h,t):
    if not h:return True
    for i in range(t):
        x=1<<i
        if all(a&x for a in h) and all((a^(1<<j)) in h for a in h for j in range(t) if j!=i and a>>j&1):return True
    return False

def star_minus_two(h,t):
    if not h:return True
    for i in range(t):
        for j,k in combinations([q for q in range(t) if q!=i],2):
            if h=={a for a in range(1<<t) if a>>i&1 and not (a>>j&1 or a>>k&1)}:return True
    return False

def verify(h,t):
    assert intersecting(h)
    d,u=bnd(h,t)
    assert d>=len(h)
    assert (d==len(h))==common_downset(h,t)
    assert sum(2*a.bit_count()-t for a in h)==d-u
    if all(sum((a|1<<j) not in h for j in range(t) if not a>>j&1)<=2 for a in h):
        s=sum(2*a.bit_count()-t+1 for a in h)
        assert s>=0
        assert (s==0)==star_minus_two(h,t)
        for k in (t+3,t+8,2*t+10):
            delta=sum(comb(2*k-t,k-a.bit_count())-comb(2*k-t,k-1-a.bit_count()) for a in h)
            if delta<0:return False
    return True

def main():
    count=0;bad=0;eq=0;valid=0
    for t in range(1,5):
        n=1<<t
        for m in range(1<<n):
            h={a for a in range(n) if m>>a&1}
            if intersecting(h):
                count+=1
                bad+=not verify(h,t)
                eq+=bnd(h,t)[0]==len(h)
                valid+=all(sum((a|1<<j) not in h for j in range(t) if not a>>j&1)<=2 for a in h)
    print('exhaustive intersecting families, equality, up-defect<=2, finite trace negatives:',count,eq,valid,bad)
    rng=random.Random(327076)
    count=0;bad=0;valid=0
    for t in range(5,11):
        for _ in range(200):
            n=1<<t
            if rng.randrange(3)==0:
                x=1<<rng.randrange(t)
                trace=[a for a in range(n) if a&x]
                cap=rng.sample(trace,rng.randrange(1,min(15,len(trace))+1))
                h={a for a in trace if any(a&b==a for b in cap)}
            else:
                order=list(range(1,n));rng.shuffle(order)
                gens=[]
                for a in order:
                    if all(a&b for b in gens) and not any(a&b==b for b in gens):
                        gens=[b for b in gens if b&a!=a];gens.append(a)
                h={a for a in range(n) if any(a&b==b for b in gens)}
                if rng.randrange(2):h={a for a in h if rng.randrange(4)}
            count+=1
            bad+=not verify(h,t)
            valid+=all(sum((a|1<<j) not in h for j in range(t) if not a>>j&1)<=2 for a in h)
    print('seeded intersecting families, up-defect<=2, finite trace negatives:',count,valid,bad)

if __name__=='__main__':main()
