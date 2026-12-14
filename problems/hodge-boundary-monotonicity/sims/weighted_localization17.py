#!/usr/bin/env python3
"""Exact rational regression of the weighted vertex-localization identities.
Independent raw oriented cochains, explicit finite indicator-product integration.
No floating eigensolver; finite tests support but do not replace the proof.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random
from math import prod

def subsets(v,k):
    return list(combinations(v,k))
def sign(i,S):
    return (-1)**S.index(i)
def remove(S,i):
    return tuple(v for v in S if v!=i)
def union(F,i):
    return tuple(sorted((*F,i)))
def delta(f,S):
    return sum(sign(i,S)*f.get(remove(S,i),0) for i in S)
def dot(x,y):
    return sum(a*b for a,b in zip(x,y))
def check(n,p,facets,ms,rng):
    V=tuple(range(n)); X={F for G in facets for k in range(len(G)+1) for F in subsets(G,k)}
    if not X: return False
    layers={k:[F for F in subsets(V,k) if F in X] for k in range(p-1,p+2)}
    m=lambda S:prod((w[S] for w in ms),start=Q(1))
    f={S:Q(rng.randrange(-3,4),rng.randrange(1,5)) for S in layers[p]}
    low=p-1
    f_norm=sum(m(S)*f[S]**2 for S in layers[p])
    up=sum(m(T)*delta(f,T)**2 for T in layers[p+1])
    down=sum(sum(sign(i,union(F,i))*m(union(F,i))*f[union(F,i)] for i in V if i not in F and union(F,i) in f)**2/m(F) for F in layers[low])
    # Compute localization norms and energies directly using step cells in a product of intervals.
    loc_norm=loc_energy=Q(0)
    for i in V:
        G=[F for F in layers[low] if i not in F and union(F,i) in f]
        if not G: continue
        vals=[{F:w[union(F,i)]/w[F] for F in G} for w in ms]
        cuts=[sorted({Q(0),*v.values()}) for v in vals]
        for cell in product(*(list(zip(c,c[1:])) for c in cuts)):
            vol=prod((b-a for a,b in cell),start=Q(1))
            g={F:sign(i,union(F,i))*f[union(F,i)] for F in G if all(v[F]>=cell[j][1] for j,v in enumerate(vals))}
            loc_norm+=vol*sum(m(F)*v*v for F,v in g.items())
            loc_energy+=vol*sum(m(S)*delta(g,S)**2 for S in layers[p])
    assert loc_norm==p*f_norm,(loc_norm,p*f_norm)
    local=Q(0)
    for T in subsets(V,p+1):
        I=[i for i in T if remove(T,i) in f]
        a={i:sign(i,T)*f[remove(T,i)] for i in I}
        d=[{(i,j):w[remove(T,i)]*w[remove(T,j)]/(w[T]*w[remove(remove(T,i),j)]) for i in I for j in I if i!=j} for w in ms]
        M=lambda i,j:m(T)*prod((v[i,j] for v in d),start=Q(1))
        C=lambda i,j,k:m(T)*prod((min(v[i,j],v[i,k]) for v in d),start=Q(1))
        # Closed-form local matrix.
        K=sum(M(i,j)*a[j]**2 for i in I for j in I if i!=j)+2*sum((M(j,k)+sum(C(i,j,k) for i in I if i!=j and i!=k))*a[j]*a[k] for j,k in combinations(I,2))
        # Independent threshold-graph integration, with exact finite cells.
        edges=[(i,j) for i,j in combinations(I,2)]
        cuts=[sorted({Q(0),*([v[i,j] for i,j in edges])}) for v in d]
        K2=Q(0)
        for cell in product(*(list(zip(c,c[1:])) for c in cuts)):
            vol=prod((b-a for a,b in cell),start=Q(1))
            adj={i:[j for j in I if i!=j and all(v[i,j]>=cell[l][1] for l,v in enumerate(d))] for i in I}
            K2+=vol*(sum(sum(a[j] for j in adj[i])**2 for i in I)+sum(a[i]*sum(a[j] for j in adj[i]) for i in I))
        assert K==m(T)*K2,(K,m(T)*K2)
        # Generated factors satisfy log-concavity or are binary-matroid rank masses.
        assert K>=((len(I)-1)*m(T)*sum(a.values())**2 if I else 0),(T,K)
        local+=K
    assert loc_energy==down+local,(loc_energy,down,local)
    assert loc_energy>=p*up+down
    return True

def binary_rank(S,cols):
    basis={}
    for i in S:
        x=cols[i]
        while x:
            k=x.bit_length()-1
            if k in basis: x^=basis[k]
            else: basis[k]=x;break
    return len(basis)

def main():
    rng=Random(1705291); count=0
    for n in range(3,8):
        V=tuple(range(n)); allS=[S for k in range(n+1) for S in subsets(V,k)]
        for p in range(1,n):
            for rep in range(12):
                facets=[T for T in subsets(V,p+1) if rng.random()<0.5]+[S for S in subsets(V,p) if rng.random()<0.35]
                factors=[]
                # Nonuniform modular factor.
                b=[Q(rng.randrange(1,6),rng.randrange(1,6)) for _ in V]
                factors.append({S:prod((b[i] for i in S),start=Q(1)) for S in allS})
                # One overlapping concave-cardinality and one arbitrary representable-matroid factor.
                H={i for i in V if rng.random()<0.7}
                ratios=sorted([Q(rng.randrange(1,6),rng.randrange(1,6)) for _ in H],reverse=True)
                seq=[Q(1)]
                for r in ratios:seq.append(seq[-1]*r)
                factors.append({S:seq[len(H.intersection(S))] for S in allS})
                cols=[rng.randrange(8) for _ in V];base=Q(rng.randrange(1,5))
                factors.append({S:base**binary_rank(S,cols) for S in allS})
                count+=check(n,p,facets,factors,rng)
    print(f'{count} exact rational complex/cochain cases; all localization, local-kernel and bound checks passed')
if __name__=='__main__':main()
