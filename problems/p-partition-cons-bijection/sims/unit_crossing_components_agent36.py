#!/usr/bin/env python3
"""Exact rational regression for Agent36's unit-rate crossing-component theorem."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb
from functools import lru_cache


def sign(x):
    return (x > 0) - (x < 0)


def trim(p):
    p = list(p)
    while p and not p[-1]:
        p.pop()
    return p


def remainder(a, b):
    a = trim(a)
    while len(a) >= len(b):
        c, k = a[-1] / b[-1], len(a) - len(b)
        for i, x in enumerate(b):
            a[i+k] -= c*x
        a = trim(a)
    return a


def sturm(p):
    s = [trim(p), trim([i*p[i] for i in range(1,len(p))])]
    while s[-1]:
        r = remainder(s[-2], s[-1])
        if not r:
            break
        s.append([-x for x in r])
    return [x for x in s if x]


def variations(s, x):
    if x == '-inf' or x == '+inf':
        signs = [sign(p[-1]) * (-1 if x=='-inf' and (len(p)-1)%2 else 1) for p in s]
    else:
        signs = [sign(sum(c*x**i for i,c in enumerate(p))) for p in s]
    signs = [a for a in signs if a]
    return sum(a!=b for a,b in zip(signs, signs[1:]))


def affine(p, q, d):
    return [sum(p[j]*comb(j,i)*q**(j-i)*d**i for j in range(i,len(p))) for i in range(len(p))]


def lower_ideals(n):
    edges = list(combinations(range(n),2))
    for mask in range(1<<len(edges)):
        lo = [1<<i for i in range(n)]
        for j,(u,v) in enumerate(edges):
            if mask>>j&1:
                lo[v] |= 1<<u
        if all(not (lo[u]&~lo[v]) for u,v in edges if lo[v]>>u&1):
            yield lo


def crossing(A,B):
    return bool(A&B and A&~B and B&~A)


def marked_distribution(lo, selected):
    n = len(lo)
    up = [sum(1<<j for j in range(n) if lo[j]>>i&1) for i in range(n)]
    @lru_cache(None)
    def f(A):
        if not A:
            return (Q(1),)
        out = [Q(0)]*(len(selected)+1)
        for v in range(n):
            if A>>v&1:
                for i,c in enumerate(f(A&~up[v])):
                    if c:
                        out[i+(v in selected)] += c/A.bit_count()
        return tuple(out)
    return f((1<<n)-1)


def cubic_check():
    counts = [0,0,0]
    rr = [0,0,0]
    for n in range(1,7):
        for lo in lower_ideals(n):
            for I in combinations([i for i in range(n) if lo[i].bit_count()>1],3):
                adj = [(i,j) for i,j in combinations(I,2) if crossing(lo[i],lo[j])]
                if len(adj)<2:
                    continue
                typ = 0 if len(adj)==3 else 1 if any(lo[i]&lo[j]==0 for i,j in combinations(I,2)) else 2
                counts[typ]+=1
                p = {i:Q(1,lo[i].bit_count()) for i in I}
                J = {}
                for i,j in combinations(I,2):
                    J[i,j] = p[i]*p[j]
                    if crossing(lo[i],lo[j]):
                        J[i,j] *= Q(lo[i].bit_count()+lo[j].bit_count(),(lo[i]|lo[j]).bit_count())
                union = lo[I[0]]|lo[I[1]]|lo[I[2]]
                maxs = [i for i in I if not any(i!=j and lo[j]>>i&1 for j in I)]
                K = sum(J[tuple(j for j in I if j!=i)] for i in maxs)/union.bit_count()
                s1,s2,s3 = sum(p.values()),sum(J.values()),K
                coeff = marked_distribution(lo,I)
                moments = [sum(comb(j,k)*coeff[j] for j in range(k,4)) for k in range(4)]
                assert moments==[1,s1,s2,s3]
                D=s1*s1-3*s2; R=2*s1**3-9*s1*s2+27*s3
                pol=[-s3,s2,-s1,Q(1)]
                s=sturm(pol)
                # For a real cubic, zero discriminant also implies all roots real.
                expected=(D>=0 and R*R<=4*D**3)
                if R*R!=4*D**3:
                    assert expected==(variations(s,Q(0))-variations(s,Q(1))==3)
                rr[typ]+=expected
    print('cubic cases (triangle, disjoint path, nested path):',counts,'RR:',rr)


def star_monic(a, bs, cs):
    m=len(bs)
    qs=[Q(1,b) for b in bs]
    ss=[b-c for b,c in zip(bs,cs)]
    @lru_cache(None)
    def joint(S, center):
        if not center:
            out=Q(1)
            for i in range(m):
                if S>>i&1:
                    out*=qs[i]
            return out
        if not S:
            return Q(1,a)
        return (joint(S,False)+sum(joint(S^(1<<i),True) for i in range(m) if S>>i&1))/(a+sum(ss[i] for i in range(m) if S>>i&1))
    out=[Q(0)]*(m+2)
    for S in range(1<<m):
        for center in (0,1):
            k=S.bit_count()+center
            out[m+1-k]+=(-1)**k*joint(S,bool(center))
    return out


def symmetric_check():
    cases=0
    for m in range(2,9):
        for b in range(2,10):
            for c in range(1,b):
                for a in sorted(set([m*c+1,m*c+2,m*c+7,max(m*c+1,b),max(m*c+1,2*b),max(m*c+1,10*b)])):
                    beta,t=Q(a,b-c),Q(c,b)
                    q,d=Q(1,b),Q(c,b*(b-c))
                    mu=[Q(1)]
                    for j in range(1,m+1):
                        mu.append(mu[-1]*j/(beta+j))
                    h=[(-1)**(m-i+1)*comb(m,i)*mu[m-i] for i in range(m+1)]+[beta*t]
                    h[m]+=beta*(1-t)
                    direct=affine(star_monic(a,[b]*m,[c]*m),q,d)
                    assert [x*a/d**m for x in direct]==h
                    s=sturm(h)
                    counts=[variations(s,'-inf')-variations(s,Q(0)),variations(s,Q(0))-variations(s,Q(1)),variations(s,Q(1))-variations(s,'+inf')]
                    assert counts[1]==(m%2==0)
                    assert counts[0]+counts[2]<=2
                    assert not (counts[0] and counts[2])
                    cases+=1
    for a in range(3,61):
        p=star_monic(a,[2,2],[1,1]); s=sturm(p)
        assert (variations(s,Q(0))-variations(s,Q(1))==3)==(a>=7)
    print('symmetric stars:',cases,'plus 58 sharp b=2,c=1 cases')


def heterogeneous_check():
    cases=0
    for m in range(2,6):
        for bs in combinations(range(2,10),m):
            for cs in ([1]*m,[b-1 for b in bs]):
                qs=sorted(Q(1,b) for b in bs)
                augmented=[Q(0)]+qs+[Q(1)]
                gap=min(y-x for x,y in zip(augmented,augmented[1:]))
                bound=2*(1+sum(Q(c,b) for b,c in zip(bs,cs)))/gap
                a=max(sum(cs)+1,bound.numerator//bound.denominator+1)
                p=star_monic(a,bs,cs); s=sturm(p)
                assert variations(s,Q(0))-variations(s,Q(1))==m+1
                cases+=1
    print('heterogeneous threshold stars:',cases)


if __name__=='__main__':
    cubic_check(); symmetric_check(); heterogeneous_check()
    print('PASS')
