#!/usr/bin/env python3
"""Exact rational functions of the Schröder series for all mesh moments.

Uses interval profiles in mesh_profile.py. s=F(x), x=s*(1-s)/(1+s).
The answer is H(s) with rational coefficients. Coefficients in x can be
extracted by Lagrange inversion or ordinary substitution.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
import argparse,random
import sympy as sp
from mesh_profile import profile,histogram
s=sp.Symbol('s')
X=s*(1-s)/(1+s)
L=s/(1+s)
ROOT=(s-X)/2


def moments(P):
    m=len(P.intervals);zero=(0,)*m
    units=[tuple(int(i==j) for i in range(m)) for j in range(m)]
    add=lambda a,b:tuple(i+j for i,j in zip(a,b))
    terms=[[] for _ in (0,1)]
    for e in (0,1):
        for i,(l,r,pairs) in enumerate(P.operations[e]):
            v=[]
            if l:v.append((units[i],zero))
            if r:v.append((zero,units[i]))
            v.extend((units[j],units[h]) for j,h in pairs)
            terms[e].append(v)

    @lru_cache(None)
    def expansion(e,alpha):
        c=Counter({(zero,zero):1})
        for a,v in zip(alpha,terms[e]):
            for _ in range(a):
                d=Counter()
                for (u,w),k in c.items():
                    for i,j in v:d[add(u,i),add(w,j)]+=k
                c=d
        return c

    def leaf(alpha):return int(all(not a or b for a,b in zip(alpha,P.leaf)))

    @lru_cache(None)
    def roots(alpha):
        if alpha==zero:return ROOT,ROOT
        rhs=[];l=[];r=[]
        f=leaf(alpha)
        for e in (0,1):
            c=expansion(e,alpha)
            l.append(c.pop((alpha,zero),0));r.append(c.pop((zero,alpha),0))
            assert l[-1] in (0,1) and r[-1] in (0,1)
            val=X*f*(l[-1]*s+r[-1]*L)
            for (u,v),k in c.items():
                assert sum(a*b for a,b in zip(u,P.lengths))<sum(a*b for a,b in zip(alpha,P.lengths))
                assert sum(a*b for a,b in zip(v,P.lengths))<sum(a*b for a,b in zip(alpha,P.lengths))
                a=roots(u);b=roots(v)
                val+=k*(a[1-e]+X*leaf(u))*(sum(b)+X*leaf(v))
            rhs.append(sp.cancel(val))
        a=1-r[0]*L;b=-l[0]*s-r[0]*L
        c=-l[1]*s-r[1]*L;d=1-r[1]*L
        det=sp.cancel(a*d-b*c)
        return sp.cancel((d*rhs[0]-b*rhs[1])/det),sp.cancel((a*rhs[1]-c*rhs[0])/det)

    def whole(alpha):return sp.cancel(sum(roots(alpha))+X*leaf(alpha))
    def raw(r):return whole(tuple(r if j==P.root else 0 for j in range(m)))
    return raw,whole,roots


def lagrange(H,N):
    # [x^n]H(F(x)) = 1/n [s^(n-1)]H'(s) ((1+s)/(1-s))^n.
    num,den=sp.fraction(sp.cancel(sp.diff(H,s)))
    a,b=sp.Poly(num,s),sp.Poly(den,s)
    coeff=[]
    for i in range(N):
        coeff.append((a.nth(i)-sum(b.nth(j)*coeff[i-j] for j in range(1,min(i,b.degree())+1)))/b.nth(0))
    from math import comb
    out=[H.subs(s,0)]
    for n in range(1,N+1):
        phi=[sum(comb(n,j)*comb(n+i-j-1,i-j) for j in range(min(i,n)+1)) for i in range(n)]
        out.append(sum(coeff[j]*phi[n-1-j] for j in range(n))/n)
    return out


def validate(N=7,trials=80,seed=14142027):
    rng=random.Random(seed);checks=0
    for _ in range(trials):
        k=rng.randrange(1,min(5,N)+1);tau=list(range(k));rng.shuffle(tau)
        mask=rng.randrange(1<<((k+1)**2));P=profile(tau,mask)
        H=histogram(P,N);raw,whole,roots=moments(P)
        for r in range(1,4):
            a=lagrange(raw(r),N)
            b=[sum(c*j**r for j,c in h.items()) for h in H]
            assert a==b,(tau,mask,r,a,b)
            checks+=N
    print(f'{checks} exact rational-moment coefficients verified, {trials} patterns, orders 1..3, seed={seed}')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--check',type=int)
    p.add_argument('--trials',type=int,default=80)
    p.add_argument('--pattern',default='12')
    p.add_argument('--mask',type=int,default=0)
    p.add_argument('--order',type=int,default=2)
    a=p.parse_args()
    if a.check is not None:validate(a.check,a.trials)
    else:
        P=profile(tuple(int(v)-1 for v in a.pattern),a.mask);raw,_,_=moments(P)
        for r in range(a.order+1):print(r,sp.factor(raw(r)))
