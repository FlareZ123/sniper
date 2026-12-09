#!/usr/bin/env python3
"""Exact singular leading terms of interval-profile moments at the Schroeder radius.

Arithmetic in Q(sqrt(2)), with no symbolic polynomial elimination. A Jet
represents zero, a finite positive value and its derivative in s, or a
positive leading coefficient times (sqrt(2)-1-s)^(-q), q>=1.
"""
from dataclasses import dataclass
from fractions import Fraction as Q
from collections import Counter,defaultdict
from functools import lru_cache
from mesh_profile import profile
from itertools import product
import argparse

@dataclass(frozen=True)
class A:
    a: Q=Q(0)
    b: Q=Q(0)
    @staticmethod
    def cast(v):return v if isinstance(v,A) else A(Q(v),Q(0))
    def __add__(u,v):
        v=A.cast(v);return A(u.a+v.a,u.b+v.b)
    __radd__=__add__
    def __neg__(u):return A(-u.a,-u.b)
    def __sub__(u,v):return u+-A.cast(v)
    def __rsub__(u,v):return A.cast(v)+-u
    def __mul__(u,v):
        v=A.cast(v);return A(u.a*v.a+2*u.b*v.b,u.a*v.b+u.b*v.a)
    __rmul__=__mul__
    def inv(u):
        d=u.a*u.a-2*u.b*u.b
        return A(u.a/d,-u.b/d)
    def __truediv__(u,v):return u*A.cast(v).inv()
    def __rtruediv__(u,v):return A.cast(v)*u.inv()
    def __bool__(u):return bool(u.a or u.b)
    def __str__(u):
        if not u.b:return str(u.a)
        if not u.a:return f'{u.b}*sqrt(2)'
        return f'{u.a}{"+" if u.b>0 else ""}{u.b}*sqrt(2)'
    def __float__(u):return float(u.a)+float(u.b)*2**.5

ZERO=A();ONE=A.cast(1);S=A(-1,1);X=A(3,-2);L=A(1,Q(-1,2));HALF=A.cast(Q(1,2))
@dataclass(frozen=True)
class Jet:
    q:int=-1
    c:A=ZERO
    d:A=ZERO
    def __add__(u,v):
        if u.q!=v.q:return u if u.q>v.q else v
        return Jet(u.q,u.c+v.c,u.d+v.d)
    def __mul__(u,v):
        if min(u.q,v.q)<0:return Jet()
        return Jet(u.q+v.q,u.c*v.c,u.c*v.d+u.d*v.c if u.q+v.q==0 else ZERO)
    def scale(u,n):return Jet(u.q,u.c*n,u.d*n) if n and u.q>=0 else Jet()
    def __str__(u):return f'{u.q}:{u.c}'+(f';d={u.d}' if u.q==0 else '')

jX=Jet(0,X,ZERO);jS=Jet(0,S,ONE);jL=Jet(0,L,HALF);jR=Jet(0,(S-X)/2,HALF)


def singular_moments(P):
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
    def leaf(alpha):return jX if all(not a or b for a,b in zip(alpha,P.leaf)) else Jet()
    @lru_cache(None)
    def roots(alpha):
        if alpha==zero:return (jR,jR)
        h=[];l=[];r=[]
        for e in (0,1):
            c=expansion(e,alpha).copy()
            l.append(c.pop((alpha,zero),0));r.append(c.pop((zero,alpha),0))
            v=leaf(alpha)*(jS.scale(l[-1])+jL.scale(r[-1]))
            for (u,w),k in c.items():
                a=roots(u)[1-e]+leaf(u);b=whole(w)
                v=v+(a*b).scale(k)
            h.append(v)
        if all(l+r):
            v=h[0]+h[1]
            j=Jet(v.q+1,v.c/4) if v.q>=0 else Jet()
            return (j,j)
        # B(s) and its s-derivative at s0
        B=((r[0]*L,l[0]*S+r[0]*L),(l[1]*S+r[1]*L,r[1]*L))
        D=((r[0]*HALF,l[0]*ONE+r[0]*HALF),(l[1]*ONE+r[1]*HALF,r[1]*HALF))
        a,b,c,d=ONE-B[0][0],-B[0][1],-B[1][0],ONE-B[1][1]
        det=a*d-b*c;R=((d/det,-b/det),(-c/det,a/det))
        RD=tuple(tuple(sum(R[i][j]*D[j][k]*R[k][l] for j,k in product(range(2),repeat=2)) for l in range(2)) for i in range(2))
        ans=[]
        for i in range(2):
            v=Jet()
            for j in range(2):
                if R[i][j] and h[j].q>=0:
                    v=v+Jet(h[j].q,R[i][j]*h[j].c,R[i][j]*h[j].d+RD[i][j]*h[j].c if h[j].q==0 else ZERO)
            ans.append(v)
        return tuple(ans)
    def whole(alpha):return roots(alpha)[0]+roots(alpha)[1]+leaf(alpha)
    def raw(r):return whole(tuple(r if j==P.root else 0 for j in range(m)))
    return raw,whole,roots


def validate(order=4):
    from mesh_dp import params
    classes=Counter();records=[]
    for mask in range(512):
        P=profile((0,1),mask);raw,_,_=singular_moments(P)
        aa,bb,C=params(mask,0)
        free=(aa==0)+(bb==0);additive=all(v for e in C for v in e[2])
        if free==0 and not additive:kind='tight';expected=lambda r:0
        elif free==0:kind='linear-deterministic';expected=lambda r:2*r-1
        elif free==1 and not additive:kind='linear-random';expected=lambda r:2*r-1
        elif free==1:kind='area';expected=lambda r:3*r-1
        elif not additive:kind='linear-heavy-tail';expected=lambda r:4*r-2
        else:kind='quadratic';expected=lambda r:4*r-1
        h=[raw(r) for r in range(1,order+1)]
        assert all(j.q==expected(r) for r,j in enumerate(h,1)),(mask,kind,h)
        if kind=='tight':
            assert bool(h[0].d)==(mask!=511),(mask,h[0])
        if kind=='linear-deterministic' and order>=2:assert h[1].c==h[0].c*h[0].c,(mask,h)
        if kind=='area':
            for r in range(2,order+1):
                from math import comb
                a=sum(comb(r,i)*h[i-1].c*h[r-i-1].c for i in range(1,r))/2+r*(3*r-4)*h[0].c*h[r-2].c
                assert h[r-1].c==a,(mask,r,a,h[r-1])
        classes[kind]+=1;records.append((mask,kind,h))
    assert classes=={'tight':427,'linear-deterministic':25,'linear-random':50,'area':6,'linear-heavy-tail':3,'quadratic':1},classes
    print(dict(classes));print(512*order,'exact singular-moment checks')
    return records

if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--check',type=int);p.add_argument('--order',type=int,default=3);p.add_argument('--pattern',default='12');p.add_argument('--mask',type=int,default=0);p.add_argument('--table',action='store_true');a=p.parse_args()
 if a.check is not None:
    v=validate(a.check)
    if a.table:
        print('mask,regime,'+','.join('moment_'+str(i) for i in range(1,a.check+1)))
        for mask,k,h in v:print(str(mask)+','+k+','+','.join(map(str,h)))
 else:
    raw,_,_=singular_moments(profile(tuple(int(v)-1 for v in a.pattern),a.mask))
    for r in range(a.order+1):print(r,raw(r))
