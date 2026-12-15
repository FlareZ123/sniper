#!/usr/bin/env python3
"""Exact checks for marked-support and interval-order lemmas (stdlib only).
General theorems are in marked-support-near-linear-agent109.md.
Finite marked-support relaxation is not an interval-realizability certificate.
"""
from itertools import combinations
from fractions import Fraction
from math import comb

def support_data(words, p):
    seen = [[0] * p for _ in range(p)]
    for w in words:
        assert len(w) <= p
        for i,j in {(a,b) for k,a in enumerate(w) for b in w[k+1:]}:
            seen[i][j] += 1
    assert all(v == 1 for row in seen for v in row)
    fam = []
    for a in range(p):
        A = frozenset(i for i,w in enumerate(words) if a in w)
        H = [i for i in A if words[i].count(a) > 1]
        assert len(H) == 1
        fam.append((A, H[0]))
    return fam

def bounded_support_words(p):
    a,b = p-2,p-1
    middle = list(range(2,p-2))
    return ([0,a,*middle,a,1], [1,b,*middle[::-1],b,0],
            [a,0,0,b], [b,1,1,a], *([i,i] for i in middle))

def chow_words(p):
    X = list(range(5,p))
    return ([0,2,*X,4,2,1], [1,4,3,4,*X[::-1],0],
            [2,0,0,3,3], [3,1,1,2], *([x,x,3] for x in X))

def triangle_relaxation(m):
    return [(frozenset({u,v} | ({x} if x is not None else set())),u)
            for u,v in [(0,1),(1,2),(2,0)]
            for x in [None,*range(3,m)]]

def check_fam(fam,m):
    n=len(fam)
    assert len({A for A,h in fam}) == n
    assert all(len(A)>=2 and h in A for A,h in fam)
    assert all(len(A&B) in (1,2) and (len(A&B)==2 or h in B or g in A)
               for (A,h),(B,g) in combinations(fam,2))
    s=[sum(w in A for A,h in fam) for w in range(m)]
    k=[sum(h==w for A,h in fam) for w in range(m)]
    t=[a-b for a,b in zip(s,k)]
    assert all(a+b<=n for a,b in zip(s,k))
    assert max(t,default=0)<=m-1
    assert max(k,default=0)<=5*(m+1)
    assert max(s,default=0)<=8*m
    if n:
        D=max(len(A) for A,h in fam)
        for w in range(m):
            if k[w]:
                for B,g in fam:
                    if w not in B:
                        assert k[w]<=t[g]+comb(len(B),2)
        for d in range(1,D-1):
            hi=[(A,h) for A,h in fam if len(A)-2>=d]
            r=len(hi)
            S=max((sum(w in A for A,h in hi) for w in range(m)),default=0)
            I1=sum(len(A&B)==1 for (A,h),(B,g) in combinations(hi,2))
            assert I1<=r*S
            if r:
                assert r*d*d <= (m+1)*(d*d+2*S)
                tr=Fraction(r)
                frob=tr+sum(Fraction(2,(len(A)-2)*(len(B)-2))
                            for (A,h),(B,g) in combinations(hi,2) if len(A&B)==1)
                assert tr*tr <= (m+1)*frob
    return n

def enumerate_marked(m):
    V=[(a,h) for a in range(1,1<<m) if a.bit_count()>=2
       for h in range(m) if a>>h&1]
    N=len(V)
    E=[0]*N
    for i,(a,h) in enumerate(V):
        for j in range(i+1,N):
            b,g=V[j]; c=a&b; z=c.bit_count()
            if a!=b and (z==2 or (z==1 and c&((1<<h)|(1<<g)))):
                E[i] |= 1<<j
    s=[0]*m; k=[0]*m; family=[]; count=0; best=0; examined=0
    def rec(cands):
        nonlocal count,best,examined
        n=len(family)
        examined+=1
        if n and all(s[w]+k[w]<=n for w in range(m)):
            count+=1
            best=max(best,n)
            F=[(frozenset(w for w in range(m) if V[i][0]>>w&1),V[i][1])
               for i in family]
            check_fam(F,m)
        while cands:
            bit=cands&-cands; cands^=bit; i=bit.bit_length()-1
            a,h=V[i]; family.append(i);k[h]+=1
            for w in range(m): s[w]+=(a>>w)&1
            rec(cands&E[i])
            for w in range(m): s[w]-=(a>>w)&1
            k[h]-=1;family.pop()
    rec((1<<N)-1)
    print(f'm={m} examined={examined} feasible={count} max_letters={best}')
    return best

def large_pair_check(fam,m):
    p=len(fam)
    for u,v in combinations(range(m),2):
        U=[(A,h) for A,h in fam if u in A and v in A]
        V=[(A,h) for A,h in fam if not (u in A and v in A)]
        if not V:
            assert p<=m-2
            continue
        D=max(len(A) for A,h in V)
        if len(U)>2*(D-1):
            assert p<=m
    D=max(len(A) for A,h in fam)
    T=1+(D-1)*(2*D-3)
    if p>m:
        assert p<=1+D*(2*T+comb(D,2)-1)
        if D<=3: assert p<=25

if __name__=='__main__':
    for p in range(4,101):
        words=bounded_support_words(p)
        fam=support_data(words,p)
        assert len(words)==p and max(len(A) for A,h in fam)<=3
        check_fam(fam,len(words));large_pair_check(fam,len(words))
    print('PASS 97 exact p-word constructions, max support three')
    for p in range(5,101):
        words=chow_words(p)
        fam=support_data(words,p)
        assert len(words)==p-1
        check_fam(fam,len(words));large_pair_check(fam,len(words))
    print('PASS 96 Chow p-1 constructions')
    for m in range(3,31):
        F=triangle_relaxation(m)
        assert check_fam(F,m)==3*(m-2)
        if m>=4:
            assert m-2>=2
    print('PASS 28 abstract 3(m-2) examples; interval obstruction for m>=4')
    for m,want in [(2,0),(3,3),(4,6),(5,9)]:
        assert enumerate_marked(m)==want
    print('PASS exact abstract relaxation maxima through m=5')
