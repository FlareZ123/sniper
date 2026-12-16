#!/usr/bin/env python3
"""Exact diagnostics for weighted Boolean downsets and binary interval inequalities."""
from fractions import Fraction
from itertools import product
import random


def digit_prefix(weights):
    vals=[1]
    for w in weights:
        vals+= [w*x for x in vals]
    p=[0]
    for v in vals:p.append(p[-1]+v)
    return vals,p


def interval_check(weights,z):
    vals,p=digit_prefix(weights);N=len(vals);tests=0
    for a in range(N+1):
        for b in range(N-a+1):
            v=p[a+b]-p[a];lo=p[b];hi=p[N]-p[N-b]
            assert lo<=v<=hi,(weights,a,b,'weak')
            if a>=b: assert v>=z*lo,(weights,a,b,'prefix')
            if a+b<=N-b: assert hi>=z*v,(weights,a,b,'suffix')
            tests+=1
    return tests


def equal_pairs(a,b):
    # z>1: b=0, a a power of two, or recurse after leading shared bit.
    if b==0:return True
    H=1<<(a.bit_length()-1)
    if a==H:return True
    if b<H:return False
    return equal_pairs(a-H,b-H)


def formula(weights,m):
    low=sorted((w for w in weights if w>1),reverse=True)
    high=[w for w in weights if w<=1]
    v,p=digit_prefix(low); H=len(v)
    u,_=digit_prefix(high);u.sort(reverse=True)
    q,r=divmod(m,H)
    return p[-1]*sum(u[:q])+(u[q]*p[r] if r else 0)


def downsets(d):
    # All order ideals: choose each subset in increasing numeric mask order,
    # only if all its immediate predecessors were included.
    N=1<<d
    def rec(j,f):
        if j==N:
            yield f;return
        yield from rec(j+1,f)
        q=j
        while q:
            bit=q&-q;q-=bit
            if not (f>>(j^bit))&1:break
        else:yield from rec(j+1,f|(1<<j))
    return list(rec(0,0))


def exhaustive(weights,ideals):
    vals,_=digit_prefix(weights);N=len(vals)
    best=[-1]*(N+1)
    for f in ideals:
        m=f.bit_count();s=0;g=f
        while g:
            l=g&-g;g-=l;s+=vals[l.bit_length()-1]
        if s>best[m]:best[m]=s
    expect=[formula(weights,m) for m in range(N+1)]
    assert best==expect,(weights,best,expect)
    return len(ideals),N+1


def main():
    rng=random.Random(1912)
    c=0
    for d in range(1,8):
        for _ in range(25):
            z=rng.randint(1,4)
            weights=[z+rng.randint(0,7) for _ in range(d)]
            c+=interval_check(weights,z)
    print('all interval checks',c)
    c=0
    for z in [2,3,Fraction(5,4)]:
        _,p=digit_prefix([z]*9)
        for a in range(1,257):
            for b in range(a+1):
                assert (p[a+b]==p[a]+z*p[b])==equal_pairs(a,b),(z,a,b)
                c+=1
    print('uniform equality checks',c)
    count=cases=0
    pool=[Fraction(1,3),Fraction(1,2),Fraction(3,4),Fraction(1),Fraction(5,4),Fraction(2),Fraction(3),Fraction(5)]
    for d in range(0,6):
        ideals=downsets(d);print('dimension',d,'ideals',len(ideals))
        samples=list(product(pool,repeat=d)) if d<=3 else [[rng.choice(pool) for _ in range(d)] for _ in range(25 if d==5 else 100)]
        for w in samples:
            n,k=exhaustive(w,ideals);count+=n;cases+=k
    print('exact exhaustive family evaluations',count,'size/weight cases',cases)
    print('PASS')
if __name__=='__main__':main()
