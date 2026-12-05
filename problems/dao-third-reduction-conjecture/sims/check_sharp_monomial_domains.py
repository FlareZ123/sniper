#!/usr/bin/env python3
"""Finite diagnostics of the exact monomial-coordinate domain construction.
The manuscript proves all n,L; this program checks representative injectivity,
all multiplication pairs, low-order filtrations and the delayed witness.
Only coefficient degrees <= cap are retained, which is enough for all tested
membership and equality claims modulo (x_1,...,x_n)^(cap+1).
"""
from itertools import product
import argparse


def compositions(d, n):
    if n == 1:
        yield (d,)
    else:
        for a in range(d+1):
            for b in compositions(d-a, n-1):
                yield (a,)+b


def le(a,b):
    return all(x<=y for x,y in zip(a,b))


def add(a,b):
    return tuple(x+y for x,y in zip(a,b))


def insert(ideal,a,cap):
    if sum(a)>cap or any(le(b,a) for b in ideal):
        return
    ideal.difference_update([b for b in ideal if le(a,b)])
    ideal.add(a)


def check(n,L):
    assert n>=2 and L>=5 and L%2
    D=L-2; q=2*L; T0=n*(D-1); cap=T0+3; C=cap+1
    lb=C*(L+1)*(n+1)*L+cap+q*C
    residues=[(1-2*D)%L]+[0]*(n-1)
    B=tuple(lb+((r-lb)%L)+(((lb+((r-lb)%L))%2==0)*L) for r in residues)
    assert all(b%2 for b in B)
    assert (2*D+sum(B))%L == 1
    gs=[(c,e) for c in product(range(L),repeat=n) for e in range(2)]
    index={g:i for i,g in enumerate(gs)}; z=(0,)*n; units=[tuple(int(i==j) for i in range(n)) for j in range(n)]
    one=index[z,0]; v=index[z,1]
    def b(g): return max(max(g[0]),L*g[1])
    def TT(g): return sum(g[0])+L*g[1]
    def F(g): return TT(g)-b(g)
    reps=[tuple(TT(g)*Bj+2*D*ci-q*C*F(g) for Bj,ci in zip(B,g[0])) for g in gs]
    assert all(min(a)>=0 for a in reps)
    assert len({tuple(x%q for x in a) for a in reps})==len(gs)
    # Low-order multiplication table, identity included. Explicit exponent
    # subtraction independently checks the carry formula.
    edges=[[] for _ in gs]
    pair_count=0
    for i,(c,e) in enumerate(gs):
        for j,(d,f) in enumerate(gs):
            S=add(c,d); h=tuple(x//L for x in S); cc=tuple(x%L for x in S)
            W=e+f+sum(h); g=(cc,W%2); k=index[g]; w=W//2
            coeff=tuple(w*Bj+D*hi+C*(F(g)-F(gs[i])-F(gs[j])) for Bj,hi in zip(B,h))
            assert min(coeff)>=0
            assert add(reps[k],tuple(q*x for x in coeff))==add(reps[i],reps[j])
            if i==v and j!=one: assert sum(coeff)>cap
            if j!=one and sum(coeff)<=cap: edges[i].append((k,coeff))
            pair_count+=1
    def par_times(ideals):
        nxt=[set() for _ in gs]
        for i,I in enumerate(ideals):
            for a in I:
                for x in units: insert(nxt[i],add(a,x),cap)
        return nxt
    def m_times(ideals):
        nxt=par_times(ideals)
        for i,I in enumerate(ideals):
            for k,coef in edges[i]:
                for a in I: insert(nxt[k],add(a,coef),cap)
        return nxt
    def expected_v(k):
        I=set(compositions(k-1,n)) if k-1<=cap else set()
        for x in units:
            for a in compositions(max(k-L,0),n):
                insert(I,add(a,tuple(D*xi for xi in x)),cap)
        return I
    powers=[[{z} for _ in gs]]
    for k in range(1,L+2):
        nxt=m_times(powers[-1]); powers.append(nxt)
        assert nxt[v]==expected_v(k),(n,L,k,nxt[v],expected_v(k))
    assert powers[L]!=par_times(powers[L-1])
    assert powers[L+1]==par_times(powers[L])
    # All higher powers follow by the proved reduction equality.
    for k in range(L+2,T0+4): powers.append(par_times(powers[-1]))
    f=(D-1,)*n
    assert not any(le(a,f) for a in powers[T0+2][v])
    for x in units: assert any(le(a,add(f,x)) for a in powers[T0+3][v])
    # Products with nonidentity basis monomials have coefficient degree >cap.
    print(f'n={n} L={L} rank={len(gs)} multiplication_pairs={pair_count} '
          f'r={L} last_failure_k={T0+1} d3={T0+2} PASS',flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--large', action='store_true'); a=p.parse_args()
    for n,L in [(2,5),(2,7),(3,5)]+([(3,7),(4,5)] if a.large else []):
        check(n,L)
