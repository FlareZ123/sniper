#!/usr/bin/env python3
"""Exact arithmetic and finite dual/cover diagnostics for the defect theorem.
No finite check is a premise of the asymptotic proof.
"""
from itertools import combinations, product
from math import comb, prod
from collections import defaultdict


def count(s, assignment):
    n = [[1 + (i == assignment[j]) for j in range(3)] for i in range(s-1)]
    rows = range(s-1)
    labels = range(3)
    forced = s * sum((-1)**len(J) * prod(s-sum(n[i][j] for j in J) for i in rows)
                     for h in range(4) for J in combinations(labels, h))
    doubled = sum(n[i][j]*n[i][h] *
                  (prod(s-n[z][j]-n[z][h] for z in rows if z != i)
                   -prod(s-sum(n[z]) for z in rows if z != i))
                  for i in rows for j,h in combinations(labels,2))
    triple_num = sum(prod(n[i])*prod(s-sum(n[z]) for z in rows if z != i) for i in rows)
    assert triple_num % (s-3) == 0
    return forced, doubled, triple_num//(s-3)


def canonical(s):
    q,r=s-2,s-3
    g=(q**(s-1)-r**(s-1)+q-1)//q
    return s**s-3*(s-1)**s+3*q**s-r**s+3*s*g+s*r**(s-3)


def verify_coefficients(k):
    # Coefficient of u^t, multiplied by two. Direct binomial sums for one
    # marked column and one marked pair; cross terms must cancel exactly.
    for t in range(k+1):
        sign=(-1)**t
        nj=comb(k-1,t-1) if 1<=t<=k else 0
        njh=comb(k-2,t-2) if 2<=t<=k else 0
        njhl=comb(k-3,t-3) if k>=3 and 3<=t<=k else 0
        twice_alpha=-sign*nj
        beta=sign*njh
        # D_j, C_jh, e_j^2, e_j*e_h, e_j, in that order.
        zero=[-sign*nj,-2*sign*njh,sign*nj,2*sign*njh,
              sign*nj*(2*t-t*t)]
        doubles=[0,2*beta,0,0,2*sign*njhl*comb(k-1,2)]
        external=[0,0,-2*sign*nj,-4*sign*njh,sign*nj*t*t]
        excess2=[0,0,0,2*beta,-2*sign*njhl*comb(k-1,2)]
        got=[sum(x) for x in zip(zero,doubles,external,excess2)]
        expected=[twice_alpha,0,twice_alpha,0,2*sign*nj*t]
        assert got==expected,(k,t,got,expected)


def finite_cover(s,assignment):
    # Independent literal minimal-transversal enumeration and every s-subset
    # dual load. Row 0 has no special; active duplicate rows are shifted by 1.
    rows=[tuple(range(i*s,(i+1)*s)) for i in range(s)]
    lab={}; specials=[]; ordinary=[]
    for i,row in enumerate(rows):
        counts=[0]*3 if i==0 else [1+(i-1==assignment[j]) for j in range(3)]
        a=[]; off=0
        for j,c in enumerate(counts):
            a.append(row[off:off+c]); off+=c
            for x in a[-1]: lab[x]=j
        specials.append(a);ordinary.append(row[off:])
    def mask(xs): return sum(1<<x for x in xs)
    def labels(xs): return {lab[x] for x in xs if x in lab}
    r=s-3; denom=s*r
    loads=defaultdict(int); cover=set(); num=[0]*3
    def add(T,e,R):
        num[e]+=1; w=[denom,r,1][e]
        cover.add(mask(R))
        for drop in combinations(T,e):
            loads[mask(T)^mask(drop)]+=w
    for T in product(*rows):
        if len(labels(T))==3: add(T,0,T)
    for i in range(1,s):
        others=[h for h in range(s) if h!=i]
        for j,h in combinations(range(3),2):
            ell=3-j-h
            for pair in product(specials[i][j],specials[i][h]):
                for xs in product(*(ordinary[z]+specials[z][ell] for z in others)):
                    if ell not in labels(xs): continue
                    add(pair+xs,1,pair+xs[1:])
        regular=next(z for z in others if z!=0 and len(ordinary[z])==r)
        regidx=others.index(regular)
        for triple in product(*specials[i]):
            for xs in product(*(ordinary[z] for z in others)):
                R=triple+tuple(x for h,x in enumerate(xs) if h not in (0,regidx))
                add(triple+xs,2,R)
    assert max(loads.values())<=denom
    assert len(cover)==sum(count(s,assignment))
    assert sum(num[i]*[denom,r,1][i] for i in range(3))==len(cover)*denom
    return num,len(loads),len(cover)


def main():
    for k in range(2,13): verify_coefficients(k)
    A,B,C=(0,0,0),(0,0,1),(0,1,2)
    for s in range(6,61):
        a,b,c=(sum(count(s,f)) for f in (A,B,C))
        r=s-3;q=s-2;m=s-1
        v=(q-1)*q**(m-3)
        assert (b-c)*r==-v*r+(3*r**3+r-1)*r**(m-4)
        assert (a-c)*r==-3*v*r+(3*r-1)*(3*r*r+2*r+1)*r**(m-4)
        assert c<b<a and c<canonical(s)
    for f in (A,B,C): print('s=6 finite dual and cover:',f,finite_cover(6,f))
    assert count(10,C)==(2497478560,317030868,6742008)
    assert canonical(10)==2838622930
    print('PASS: 11 exact polynomial coefficient identities, 55 sizes/three exact formulas, three literal finite cover/dual instances, s=10 witness')


if __name__=='__main__': main()
