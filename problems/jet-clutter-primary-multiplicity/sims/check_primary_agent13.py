"""Exact checks of root-rank vs direct localized jet equations; SymPy, NetworkX."""
from itertools import product, combinations
from fractions import Fraction
from math import factorial, prod
import sympy as sp


def minimal_covers(edges, n, k):
    for a in product(range(k+1), repeat=n):
        sums=[sum(a[v] for v in E) for E in edges]
        if any(s<k for s in sums):continue
        tight={v for E,s in zip(edges,sums) if s==k for v in E}
        if all(not w or v in tight for v,w in enumerate(a)):yield a


def multiplicity_rank(edges,a,k,p=0):
    roots={}; N=0
    for v,w in enumerate(a):
        if w<k:roots[v]=tuple(range(N,N+w)); N+=w
    D=prod(factorial(w) for w in a if w<k)
    rows={}; weights=[k**i for i in range(N)]
    def addrow(row):
        while row:
            j=min(row); val=row[j]
            if j not in rows:
                inv=pow(val,-1,p) if p else 1/val
                rows[j]={i:((x*inv)%p if p else x*inv) for i,x in row.items()}
                return
            for i,x in rows[j].items():
                y=row.get(i,0)-val*x
                if p:y%=p
                if y:row[i]=y
                elif i in row:del row[i]
    for E in edges:
        if any(a[v]==k for v in E):continue
        Z=sum((roots[v] for v in E),())
        for r in range(len(Z)-k+1,len(Z)+1):
            supports=list(combinations(Z,r))
            for m in product(range(k),repeat=N):
                base=sum(x*w for x,w in zip(m,weights))
                row={base+sum(weights[j] for j in S):(1 if p else Fraction(1))
                     for S in supports if all(m[j]<k-1 for j in S)}
                if row:addrow(row)
    dim=k**N-len(rows)
    assert dim%D==0,(edges,a,k,p,dim,D)
    return dim//D


def std_monomial_count(polys,variables,p):
    if not variables:return 1
    G=sp.groebner(polys,*variables,order='grevlex',domain=sp.GF(p) if p else sp.QQ)
    lead=[g.LM(order=G.order).exponents for g in G.polys]
    if (0,)*len(variables) in lead:return 0
    bounds=[min(v[i] for v in lead if v[i] and sum(v)==v[i]) for i in range(len(variables))]
    return sum(not any(all(x>=y for x,y in zip(m,u)) for u in lead) for m in product(*(range(b) for b in bounds)))


def direct_localized(edges,a,k,p=0):
    # Fix higher coefficients in the residue field, first nonzero coefficient 1.
    # To isolate the origin, impose low-variable powers > total possible root degree.
    N=sum(w for w in a if w<k); B=N*(k-1)+1
    t=sp.Symbol('t'); variables=[]; series=[]
    for v,w in enumerate(a):
        coeff=[]
        for j in range(k):
            if j<w:
                x=sp.Symbol(f'x{v}_{j}');variables.append(x);coeff.append(x)
            else:coeff.append(1 if j==w else 1+(v+2*j)%5)
        series.append(sum(c*t**j for j,c in enumerate(coeff)))
    polys=[]
    for E in edges:
        P=sp.Poly(sp.prod(series[v] for v in E),t)
        polys.extend(P.nth(j) for j in range(k))
    polys.extend(x**B for x in variables)
    return std_monomial_count(polys,variables,p)


def direct_q(edges,a,k,p=0):
    t=sp.Symbol('t'); variables=[]; series=[]
    for v,w in enumerate(a):
        if w==k:series.append(0);continue
        vs=tuple(sp.Symbol(f'q{v}_{j}') for j in range(w)); variables.extend(vs)
        series.append(t**w+sum(x*t**j for j,x in enumerate(vs)))
    polys=[]
    for E in edges:
        P=sp.Poly(sp.prod(series[v] for v in E),t)
        polys.extend(P.nth(j) for j in range(k))
    return std_monomial_count(polys,variables,p)


def check_case(edges,a,k,p):
    r=multiplicity_rank(edges,a,k,p)
    q=direct_q(edges,a,k,p)
    j=direct_localized(edges,a,k,p)
    assert r==q==j,(edges,a,k,p,r,q,j)
    return r


if __name__=='__main__':
    import sys
    from networkx import graph_atlas_g, is_bipartite, connected_components
    tested=0
    for G in graph_atlas_g():
        n=len(G)
        if not (1<=n<=4):continue
        es=list(G.edges())
        for k in (2,3):
            for a in minimal_covers(es,n,k):
                N=sum(w for w in a if w<k)
                if k**N>1000:continue
                for p in (0,2,3):
                    r=check_case(es,a,k,p);tested+=1
                    if k==2:
                        H=G.subgraph([i for i,w in enumerate(a) if w==1]); b=sum(p==2 or is_bipartite(H.subgraph(C)) for C in connected_components(H))
                        assert r==2**b,(es,a,p,r,b)
        print('graph',n,es,'cumulative',tested,flush=True)
    examples=[(3,[(0,1,2)]),(4,[(0,1,2),(0,2,3)]),(4,[(0,1,2),(0,1,3),(0,2,3),(1,2,3)]),
              (6,[(0,1,2),(1,2,3),(0,2,4),(0,1,5)])]
    for n,es in examples:
        for k in (2,3):
            for a in minimal_covers(es,n,k):
                N=sum(w for w in a if w<k)
                if k**N>500:continue
                for p in (0,2,3):
                    r=check_case(es,a,k,p);tested+=1
                    if len(es)==1: assert r==factorial(k)//prod(factorial(w) for w in a)
        print('clutter',n,es,'cumulative',tested,flush=True)
    print('PASS',tested,'exact three-way cases',flush=True)
