#!/usr/bin/env python3
"""Exact finite checks for the nonpartite regular configuration proof.
No simulation and no asymptotic inference from these checks.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb, prod


def fall(x, s):
    return prod(range(x-s+1, x+1)) if x >= s else 0


def valid(stubs, d):
    return len({s//d for s in stubs}) == len(stubs)


def overlap_checks():
    checks = 0
    for n, d, k in [(3,2,3),(4,2,2),(4,2,4),(6,1,3)]:
        L, Q = n*d, n*d//k
        maxm = n//k
        first, cross = Counter(), Counter()
        for pi in permutations(range(L)):
            counts = [sum(valid([pi[k*b+i] for b in S for i in range(k)],d)
                          for S in combinations(range(Q),m)) for m in range(maxm+1)]
            for m in range(maxm+1):
                first[m] += counts[m]
                for l in range(maxm+1): cross[m,l] += counts[m]*counts[l]
        total = sum(1 for _ in permutations(range(L)))
        for m in range(maxm+1):
            s = k*m
            bs = F(fall(n,s)*d**s,fall(L,s))
            assert F(first[m],total) == comb(Q,m)*bs
            for l in range(maxm+1):
                t = k*l
                bt = F(fall(n,t)*d**t,fall(L,t))
                # Fix a valid s-set; its vertex labels and stub choices are symmetric.
                A = {v*d for v in range(s)}
                q = Counter(len(A & set(B)) for B in combinations(range(L),t) if valid(B,d))
                qden = sum(q.values())
                expect = F(0)
                for r in range(min(m,l)+1):
                    if l-r > Q-m: continue
                    h = F(comb(m,r)*comb(Q-m,l-r),comb(Q,l))
                    j = k*r
                    hstub = F(comb(s,j)*comb(L-s,t-j),comb(L,t))
                    expect += h*F(q[j],qden)/hstub
                assert F(cross[m,l],total) == comb(Q,m)*bs*comb(Q,l)*bt*expect
                checks += 1
    return checks


def atomic_patterns(res, k, shadow):
    images = [v for v,r in enumerate(res) for _ in range(r)]
    T = len(images); blocks = [range(i,i+k) for i in range(0,T,k)]
    # Each pattern is a sorted tuple of (position, distinguished image).
    pair_events, double_events = set(), set()
    for block in blocks:
        for a,b in combinations(block,2):
            for i,j in permutations(range(T),2):
                v,w=images[i],images[j]
                if v==w or tuple(sorted((v,w))) in shadow:
                    pair_events.add(((a,i),(b,j)))
    for left,right in combinations(blocks,2):
        for (a,b),(c,e) in product(combinations(left,2),combinations(right,2)):
            for x,y in [(c,e),(e,c)]:
                for i,j,u,v in permutations(range(T),4):
                    if (images[i]==images[u] and images[j]==images[v] and
                        images[i]!=images[j] and tuple(sorted((images[i],images[j]))) not in shadow):
                        double_events.add(tuple(sorted(((a,i),(b,j),(x,u),(y,v)))))
    return images, pair_events, double_events


def check_atomic():
    checks, configurations = 0, 0
    for res,k,shadow in [([2,2,2],3,set()),([1,1,1,1,2],3,{(0,1),(1,2),(0,2)}),
                         ([2,2,2,2],4,{(0,1),(1,2)}),([2,2,2,2,2,2],3,{(0,1),(2,3),(4,5)}),
                         ([3,2,1,1,1,1],3,{(0,2),(0,3),(2,3)})]:
        T=sum(res); Q=T//k; B=sum(fall(r,2) for r in res)
        S=sum(res[v]*res[w] for v,w in shadow)
        validpairs=sum(fall(res[v],2)*fall(res[w],2)
                       for v in range(len(res)) for w in range(len(res))
                       if v!=w and tuple(sorted((v,w))) not in shadow)
        images,P,D=atomic_patterns(res,k,shadow)
        assert len(P)==Q*comb(k,2)*(B+2*S)
        assert len(D)==2*comb(Q,2)*comb(k,2)**2*validpairs
        checks += 2
        if T>8: continue
        for pi in permutations(range(T)):
            blocks=[{images[pi[j]] for j in range(a,a+k)} for a in range(0,T,k)]
            linear=(all(len(e)==k and all(tuple(sorted(p)) not in shadow for p in combinations(e,2)) for e in blocks)
                    and all(len(e&f)<=1 for e,f in combinations(blocks,2)))
            bad=any(all(pi[a]==b for a,b in event) for event in P|D)
            assert linear == (not bad)
            configurations += 1
    return checks, configurations


def planted_identities():
    count=0
    for n in range(3,10):
        for d in range(2,7):
            for k in range(3,min(n,5)+1):
                # At most two planted uses; only the algebraic identities are tested here.
                for c in product(range(3),repeat=n):
                    if sum(c)%k: continue
                    K=sum(c); C=c.count(2); L=n*d; T=L-K
                    if T<=0: continue
                    B=sum(fall(d-x,2) for x in c)
                    assert B==(d-1)*(L-2*K)+2*C
                    D=F(d-1); x=F(K,T); y=F(C,T)
                    assert (D*(1-x)+2*y)**2+2*(x*D**2-4*D*y)==D**2+D**2*x**2-4*D*y-4*D*x*y+4*y*y
                    count+=1
    return count


def partial_matching_check():
    checks=0
    for k,a,b in [(2,2,2),(3,1,2),(3,2,2)]:
        A,B=k*a,k*b
        for C in range(min(A,B)+1):
            total=hits=0
            for X,Y in product(combinations(range(A),C),combinations(range(B),C)):
                for Yp in permutations(Y):
                    counts=Counter((x//k,y//k) for x,y in zip(X,Yp))
                    hits+=sum(comb(z,2) for z in counts.values())
                    total+=1
            expected=F(0) if C<2 else F(2*a*b*comb(k,2)**2*fall(C,2),fall(A,2)*fall(B,2))
            assert F(hits,total)==expected
            checks+=1
    return checks

if __name__=='__main__':
    print('overlap moment cases:',overlap_checks())
    print('atomic counts and configuration equivalence:',check_atomic())
    print('planted count/cancellation identities:',planted_identities())
    print('planted internal first moment cases:',partial_matching_check())
    print('PASS')
