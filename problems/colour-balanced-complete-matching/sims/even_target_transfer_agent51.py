#!/usr/bin/env python3
"""Finite diagnostics for the even-target halving transfers.
The proofs in the accompanying manuscript, not these tests, give the lower bounds.
"""
from collections import Counter
from itertools import combinations, permutations
from random import Random
from math import comb


def base_matrix(h, u, rng):
    s = h*u
    palette = [c for c in range(h) for _ in range(s*u)]
    rng.shuffle(palette)
    return [palette[i*s:(i+1)*s] for i in range(s)]


def odd_source(m, u):
    """Hogan--Scott--Tsarev Theorem 5.1, with odd u."""
    r, a = 2*m, m*u
    cross = {ij:c for c,ij in enumerate(combinations(range(r),2))}
    d = len(cross)
    return [[d+(i//a)//2 if i//a==j//a else cross[tuple(sorted((i//a,j//a)))]
             for j in range(r*a)] for i in range(r*a)]


def check_base(base, t):
    assert t>=2 and t%2==0
    s=len(base); h=2*s//t
    assert h%2==0 and s==h*(t//2)
    assert Counter(c for row in base for c in row)==Counter({c:s*(t//2) for c in range(h)})
    return s,h


def bipartite_lift(base,t):
    s,h=check_base(base,t); a=s*t//2; b=a+1; N=s*b
    cross={ij:c for c,ij in enumerate(combinations(range(s),2))}
    d=len(cross); k=s*s//2+s//t
    diag=[d+i if i<h else d+h+(i-h)//2 for i in range(s)]
    col=[None]*N
    for i in range(N):
        if i>=s*a:
            col[i]=[d+base[i-s*a][j//b] for j in range(N)]
        else:
            g=i//a
            col[i]=[diag[g] if g==j//b else cross[tuple(sorted((g,j//b)))] for j in range(N)]
    assert Counter(c for row in col for c in row)==Counter({c:t*N for c in range(k)})
    return col, a,b,d,k


def complete_lift(base,t):
    s,h=check_base(base,t); q=s*t+1; b=2*t; n=s*q+s+b
    cross={ij:c for c,ij in enumerate(combinations(range(s),2))}
    d=len(cross); k=s*s//2+s//t+1; L=t*(n-1)
    diag=[d+i if i<h else d+h+(i-h)//2 for i in range(s)]
    C={}
    for i,j in combinations(range(s*q),2):
        gi,gj=i//q,j//q
        C[i,j]=diag[gi] if gi==gj else cross[gi,gj]
    for x in range(s):
        for i in range(s*q): C[i,s*q+x]=d+base[x][i//q]
    extra=iter((i,y) for i in range(s*q) for y in range(s*q+s,n))
    for c in range(d):
        for _ in range(L-q*q): C[next(extra)]=c
    # Reserve one fixed perfect matching of Y for the last colour.
    for y in range(s*q+s,n,2): C[y,y+1]=k-1
    count=Counter(C.values())
    fill=iter(c for c in range(k) for _ in range(L-count[c]))
    for i,j in combinations(range(n),2):
        if (i,j) not in C: C[i,j]=next(fill)
    assert next(fill,None) is None
    assert Counter(C.values())==Counter({c:L for c in range(k)})
    return C,q,d,k,n


def discrepancy(values,k,t):
    count=Counter(values)
    return sum(abs(count[i]-t) for i in range(k))


def project(base,edges):
    """Select one interface edge per group, complete arbitrarily."""
    s=len(base); seen=set(); partial={}
    for x,g in edges:
        if g not in seen:
            assert x not in partial
            partial[x]=g; seen.add(g)
    missingx=[x for x in range(s) if x not in partial]
    missingg=[g for g in range(s) if g not in seen]
    assert len(missingx)==len(missingg)
    partial.update(zip(missingx,missingg))
    return [partial[x] for x in range(s)]


def bip_witness(base,t,p):
    s,h=check_base(base,t); a=s*t//2; b=a+1; N=s*b
    left=[iter(range(i*a,(i+1)*a)) for i in range(s)]
    right=[iter(range(i*b,(i+1)*b)) for i in range(s)]
    M=[]
    for x,g in enumerate(p): M.append((s*a+x,next(right[g])))
    for i in range(s):
        for j in range(s):
            if i!=j:
                for _ in range(t//2): M.append((next(left[i]),next(right[j])))
    for i in range(s):
        for _ in range(t//2): M.append((next(left[i]),next(right[i])))
    assert len(M)==N
    return M


def complete_witness(base,t,p):
    s,h=check_base(base,t); q=s*t+1; n=s*q+s+2*t
    groups=[iter(range(i*q,(i+1)*q)) for i in range(s)]
    M=[]
    for x,g in enumerate(p): M.append((next(groups[g]),s*q+x))
    for i,j in combinations(range(s),2):
        for _ in range(t): M.append((next(groups[i]),next(groups[j])))
    for i in range(s):
        for _ in range(t//2): M.append((next(groups[i]),next(groups[i])))
    M.extend((y,y+1) for y in range(s*q+s,n,2))
    assert len(M)==n//2
    return M


def test_bip(base,t,rng,trials=100):
    C,a,b,d,k=bipartite_lift(base,t); s,h=check_base(base,t); N=len(C)
    def check(M):
        assert len({i for i,j in M})==len({j for i,j in M})==N
        F=discrepancy((C[i][j] for i,j in M),k,t)
        R=project(base,[(i-s*a,j//b) for i,j in M if i>=s*a])
        D=discrepancy((base[x][g] for x,g in enumerate(R)),h,t//2)
        assert D<=7*F, (D,F)
        return F
    p=list(range(s)); rng.shuffle(p)
    W=bip_witness(base,t,p)
    assert check(W)==discrepancy((base[x][g] for x,g in enumerate(p)),h,t//2)
    done=1
    if N<=7:
        for P in permutations(range(N)): check(list(enumerate(P))); done+=1
    for _ in range(trials):
        P=list(range(N)); rng.shuffle(P); check(list(enumerate(P)))
        W2=W.copy(); i,j=rng.sample(range(N),2)
        u,v=W2[i]; x,y=W2[j]; W2[i]=(u,y);W2[j]=(x,v);check(W2)
        done+=2
    return done


def test_complete(base,t,rng,trials=100):
    C,q,d,k,n=complete_lift(base,t); s,h=check_base(base,t)
    def check(M):
        assert len(M)==n//2 and len({v for e in M for v in e})==n
        F=discrepancy((C[tuple(sorted(e))] for e in M),k,t)
        I=[]
        for i,j in M:
            i,j=sorted((i,j))
            if i<s*q<=j<s*q+s: I.append((j-s*q,i//q))
        R=project(base,I)
        D=discrepancy((base[x][g] for x,g in enumerate(R)),h,t//2)
        assert D<=7*F+19*t, (D,F,t)
        return F
    p=list(range(s));rng.shuffle(p);W=complete_witness(base,t,p)
    assert check(W)==discrepancy((base[x][g] for x,g in enumerate(p)),h,t//2)
    done=1
    for _ in range(trials):
        P=list(range(n));rng.shuffle(P);check(list(zip(P[::2],P[1::2])))
        W2=W.copy();i,j=rng.sample(range(n//2),2)
        u,v=W2[i];x,y=W2[j];W2[i]=(u,x);W2[j]=(v,y);check(W2);done+=2
    return done


if __name__=='__main__':
    rng=Random(511702)
    cases=[]
    for t,h in [(2,2),(2,4),(2,6),(2,8),(4,2),(4,4),(6,2),(6,4),(8,2)]:
        cases.append((base_matrix(h,t//2,rng),t))
    for m,u in [(1,1),(2,1),(1,3)]: cases.append((odd_source(m,u),2*u))
    B=C=0
    for base,t in cases:
        B+=test_bip(base,t,rng)
        C+=test_complete(base,t,rng)
    # Divisibility of recursion: each bipartite doubling decreases v2(h) by one.
    arithmetic=0
    for v in range(1,9):
        for u in (1,3,5):
            h=2*(2**v)**2;t=u
            for j in range(v):
                assert h%2==0
                t*=2;s=h*t//2
                hnew=s*s//2+s//t
                assert hnew%(2**(v-j))==0
                h=hnew;arithmetic+=1
    print(f'{len(cases)} complete and bipartite balanced construction pairs; '
          f'{B} bipartite and {C} complete matching checks; {arithmetic} recursive arithmetic checks PASS')
