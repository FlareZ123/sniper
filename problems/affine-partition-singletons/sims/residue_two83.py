#!/usr/bin/env python3
"""Exact finite inputs to the AG(3,11) residue-two exclusion, Agent 83.
No external dependencies. The analytic proof gives the reduction to these censuses.
"""
from itertools import product, combinations
from collections import Counter

p=11
F=range(p)
Q={x*x%p for x in range(1,p)}
N=set(range(1,p))-Q
A=(-1,-1,0,0,1,1,1,1,3,3,3)
B=(-1,-1,0,0,0,0,1,1,1,5,5)
K=(1,)*11

def poly_value(c,z):
    a=0
    for v in reversed(c):
        a=(a*z+v)%p
    return a

def profile_census():
    # All polynomials of exact degree d <= 4, not just orbit representatives.
    # Signed digit range [-2,7] and total negative magnitude <=2; sum 11.
    counts=Counter()
    for d in range(1,5):
        for c0 in product(F,repeat=d):
            for cd in range(1,p):
                c=c0+(cd,)
                vals=tuple(poly_value(c,z) for z in F)
                if 8 in vals:
                    continue
                vals=tuple(z if z<8 else z-11 for z in vals)
                if sum(vals)!=11 or sum(-z for z in vals if z<0)>2:
                    continue
                pat=tuple(sorted(vals))
                assert d==4 and pat in (A,B), (c, vals)
                assert (pat==B)==(cd in Q), (c,vals)
                assert sum((z-1)**2 for z in vals)==(44 if pat==B else 22)
                counts[(d,cd,pat)] += 1
    assert sum(counts.values())==110
    assert all(counts[(4,c,B if c in Q else A)]==11 for c in range(1,p))
    print('profile census: 110 nonconstant polynomials, exactly 11 per leading coefficient')

def local_geometry_census():
    # P=(0,0), Q0=(0,1); the unique type-B direction is horizontal.
    # U,V are the five x values on rows a,b. The radial incidence argument
    # proves U is a multiplicative square coset and fixes V; C is the three
    # remaining positive positions on the line P Q0.
    dirs=[(1,s) for s in F]+[(0,1)]
    tried=0
    hits=[]
    for a,b in combinations(range(2,p),2):
        for U in (Q,N):
            V={x*b*pow(a,-1,p)%p for x in U}
            if V!={x*(b-1)*pow(a-1,-1,p)%p for x in U}:
                continue
            for C in combinations(sorted(set(range(2,p))-{a,b}),3):
                H={(x,a) for x in U}|{(x,b) for x in V}|{(0,c) for c in C}
                assert len(H)==13
                tried+=1
                pats=[]
                for u,v in dirs:
                    f=[0]*p
                    for x,y in H:
                        f[(u*x+v*y)%p]+=1
                    f[0]-=1
                    f[v]-=1
                    pats.append(tuple(sorted(f)))
                if all(f in (A,B,K) for f in pats):
                    hits.append((a,b,tuple(sorted(U)),C))
    assert tried==1120
    assert hits==[(5,7,tuple(sorted(U)),(3,6,9)) for U in (Q,N)],hits
    print('local geometry: 1120 candidates, exactly two normalized configurations')

def conic_census():
    # For rich t in the irreducible-conic branch, g(t) is a nonsquare.
    # Three distinct x-values on y=0 must match five power sums.
    targets={tuple(sum(pow(x,j,p) for x in T)%p for j in range(1,6))
             for T in combinations(F,3)}
    assert len(targets)==165 # first three power sums determine the triple
    n=0
    for g,a,c in product(sorted(N),F,range(1,p)):
        m=tuple(((0 if j%2 else 2*pow(g,j//2,p))+
                 6*(pow(a+c,j,p)+pow(a-c,j,p)))%p for j in range(1,6))
        assert m not in targets,(g,a,c,m)
        n+=1
    assert n==550
    print('conic central triples: 550 targets vs 165 triples, no match')

def sextic_identity():
    # Directly cross-check the finite-field expansion in the proof.
    for v,w in product(F,repeat=2):
        lhs=(2*sum(pow(-2*v+s*w,6,p) for s in Q)+2*pow(6*v,6,p)-2*pow(v,6,p))%p
        assert lhs==(v*pow(w,5,p)-pow(v,6,p))%p
    print('sextic identity: all 121 field pairs PASS')

if __name__=='__main__':
    profile_census()
    local_geometry_census()
    conic_census()
    sextic_identity()
    print('PASS: all residue-two finite inputs')
