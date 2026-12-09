#!/usr/bin/env python3
"""Exact replay of two common-center cliques meeting in an edge."""
from collections import Counter
from fractions import Fraction
from itertools import product, combinations
from math import comb


def addprod(out, a, b):
    for i, x in a.items():
        for j, y in b.items():
            out[i+j] += x*y


def local(alpha, beta, weights):
    b = len(weights)
    same, balanced, unbalanced = Counter(), Counter(), Counter()
    neg, pos, one = Counter(), Counter(), Counter({1+comb(b,2):1})
    same[comb(b+2,2)-1] += 1
    for z in product(range(2),repeat=b):
        i=z.count(0); j=b-i
        x=sum(w for w,k in zip(weights,z) if k==0)
        y=sum(weights)-x
        if 0<i<b:
            same[comb(i+2,2)+comb(j,2)] += 1
        m=comb(i+1,2)+comb(j+1,2)
        bal=(beta*x==alpha*y)
        (balanced if bal else unbalanced)[1+m] += 1
        neg[m+int(bal)] += 1
        pos[m] += 1
    for z in product(range(3),repeat=b):
        k=z.count(2)
        if not k: continue
        i=z.count(0); j=z.count(1)
        x,y,v=(sum(w for w,l in zip(weights,z) if l==h) for h in range(3))
        m=1+comb(i+1,2)+comb(j+1,2)+comb(k,2)
        pos[m] += 1
        d=alpha*y-beta*x
        if d not in (0,beta*v,-alpha*v):
            neg[m] += 1
    return same,balanced,unbalanced,neg,pos,one


def predicted(a,b,P,Q):
    s,pb,pu,pn,pp,po=local(a*a,b*b,[w*w for w in P])
    t,qb,qu,qn,qp,qo=local(b*b,a*a,[w*w for w in Q])
    out=Counter()
    for A,B in [(s,qn),(t,pn),(pb,qo),(qb,po),(pu,qp),(qu,pp)]:
        addprod(out,A,B)
    return out


def null_ray(rows,t):
    """Integer elimination and exact back substitution; rank t-1 only."""
    from math import gcd
    a=[list(r) for r in rows]; piv=[]; i=0
    for j in range(t):
        k=next((k for k in range(i,len(a)) if a[k][j]),None)
        if k is None: continue
        a[i],a[k]=a[k],a[i]
        v=a[i][j]
        for k in range(i+1,len(a)):
            w=a[k][j]
            if w:
                g=gcd(v,w); u=v//g; w//=g
                a[k]=[u*x-w*y for x,y in zip(a[k],a[i])]
                g=0
                for x in a[k]:g=gcd(g,x)
                if g>1:a[k]=[x//g for x in a[k]]
        piv.append(j); i+=1
        if i==len(a):break
    if i!=t-1:return None
    free=next(j for j in range(t) if j not in piv)
    x=[Fraction(0)]*t;x[free]=Fraction(1)
    for k,j in reversed(list(enumerate(piv))):
        x[j]=-sum(a[k][l]*x[l] for l in range(j+1,t))/a[k][j]
    if not all(x):return None
    return x


def actual(a,b,P,Q):
    weights=[a,b]+P+Q; n=len(weights)
    E=[0,3]+[1|(1<<i) for i in range(2,2+len(P))]+[2|(1<<i) for i in range(2+len(P),n)]
    rows={}
    for k,x in enumerate(E):
        for i,w in enumerate(weights):
            z=x^(1<<i)
            row=rows.setdefault(z,[0]*len(E))
            row[k]=(-1)**((x&((1<<i)-1)).bit_count())*w
    rs=[tuple(r) for r in rows.values() if sum(x!=0 for x in r)>1]
    found=set(); out=Counter()
    for inds in combinations(range(len(rs)),len(E)-1):
        v=null_ray([rs[i] for i in inds],len(E))
        if v is None:continue
        miss=tuple(i for i,r in enumerate(rs) if sum(x*y for x,y in zip(v,r))==0)
        if miss not in found:
            found.add(miss);out[len(miss)]+=1
    return out


if __name__=='__main__':
    for p,q in [(1,1),(1,2),(2,2),(1,3),(2,3)]:
        for a,b,P,Q in [(1,1,[1]*p,[1]*q),(1,2,list(range(2,2+p)),list(range(3,3+q))),(2,3,[2,3,1][:p],[3,2,4][:q])]:
            X=predicted(a,b,P,Q);Y=actual(a,b,P,Q)
            assert X==Y,(a,b,P,Q,X,Y)
            print((a,b,P,Q),sum(X.values()),dict(sorted(X.items())),flush=True)
