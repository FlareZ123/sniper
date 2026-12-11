"""Exact shifted-cubic curvature checks for four-element iterated sumsets."""
from itertools import combinations, product
from math import gcd
from random import Random
from farey_euler4 import egcd, edges_triangles, full_relations


def basis_coeff(A,d):
    a,b,c=A[1:]; g0=gcd(a,b,c); a,b,c=a//g0,b//g0,c//g0
    g,r,s=egcd(a,b); _,x,y,z=d
    assert z%g==0
    j=z//g
    i=(x+c*r*j)//(b//g)
    assert (x,y,z)==(i*(b//g)-c*r*j,-i*(a//g)-c*s*j,g*j)
    return i,j


def oriented(A,h,D,i):
    P={}
    for d in D:
        if sum(a*b for a,b in zip(A,d))!=0:
            continue
        p=basis_coeff(A,d)
        # Prefer increasing coordinate i; break ties by original lex order.
        if d[i]>0:
            p=tuple(-a for a in p); d=tuple(-a for a in d)
        P[p]=tuple(max(a,0) for a in d)
    return P


def second(A,h,D,i,j):
    P=oriented(A,h,D,i)
    # Nonhorizontal ties are arrangement boundaries, which the proof counts separately.
    # Check d_i nonzero for b!=0 and d_j sign fixed under v_j variation.
    for d in D:
        if sum(a*b for a,b in zip(A,d))==0:
            p=basis_coeff(A,d)
            if p[1] and (d[i]==0 or d[j]==0):
                return None
    E,T=edges_triangles(P)
    def contribution(S):
        m=sum(max(P[p][l] for p in S) for l in range(4))
        if m>h+1:
            return 0
        top=max(P[p][j] for p in S)
        if top==0:
            return 0
        slopes={p[1] for p in S if P[p][j]==top}
        if len(slopes)>1:
            return None
        b=next(iter(slopes))
        return b*b*(h-m+2)
    total=0
    for S,sign in [( (p,),1) for p in P]+[(e,-1) for e in E]+[(t,1) for t in T]:
        x=contribution(S)
        if x is None:
            return None
        total+=sign*x
    # Independent row-slice count: each selected minimum contributes b^2 at the top sum h+1.
    other=[l for l in range(4) if l not in (i,j)]
    literal=0
    for a in range(h+2):
        for b in range(h+2-a):
            eligible=[p for p in P if P[p][other[0]]<=a and P[p][other[1]]<=b]
            if not eligible:
                continue
            t=min(P[p][j] for p in eligible)
            if a+b+t!=h+1 or t==0:
                continue
            slopes={p[1] for p in eligible if P[p][j]==t}
            if len(slopes)>1:
                return None
            literal+=next(iter(slopes))**2
    assert total==literal and total>=0,(A,h,i,j,total,literal)
    return total


def main():
    rng=Random(20261211); checks=positive=profiles=certified=0
    for h in range(2,13):
        D=full_relations(h+1)
        for A in [(0,)+a for a in combinations(range(1,11),3)]+[(0,)+tuple(sorted(rng.sample(range(1,160),3))) for _ in range(200)]:
            active=[basis_coeff(A,d) for d in D if sum(x*y for x,y in zip(A,d))==0 and sum(max(x,0) for x in d)<=h]
            rank2=any(a*d-b*c for (a,b),(c,d) in combinations(active,2))
            if not rank2:
                continue
            profiles+=1; any_positive=False; all_generic=True
            for i,j in product(range(4),repeat=2):
                if i==j:
                    continue
                z=second(A,h,D,i,j)
                if z is None:
                    all_generic=False
                    continue
                checks+=1; positive+=z>0; any_positive|=z>0
            if all_generic:
                assert any_positive,(A,h)
                certified+=1
    print(f'PASS {checks} exact cubic Hessian/row-slice comparisons ({positive} positive), {profiles} rank-two profiles, {certified} fully generic profiles')

if __name__=='__main__':
    main()
