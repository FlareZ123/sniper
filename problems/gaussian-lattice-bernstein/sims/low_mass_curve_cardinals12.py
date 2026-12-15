#!/usr/bin/env python3
"""Finite exact regressions for the line/conic/cubic local-cardinal lemma.

This tests the algebraic mechanism, not the arithmetic point-count theorem,
Fock localization, or its asymptotic estimate. Standard-library only.
"""
from fractions import Fraction as F
from itertools import combinations
import random

def clean(p):
    return {a:F(c) for a,c in p.items() if c}

def mul(p,q):
    out={}
    for (a,b),c in p.items():
        for (u,v),d in q.items():
            k=a+u,b+v
            out[k]=out.get(k,F(0))+c*d
    return clean(out)

def val(p,t):
    return sum(c*t[0]**a*t[1]**b for (a,b),c in p.items())

def degree(p):
    return max(a+b for a,b in p)

def scale(p,c):
    return clean({a:c*v for a,v in p.items()})

def pointfactor(p,q):
    a,b=q[0]-p[0],q[1]-p[1]
    h=F(a*a+b*b)
    assert h>0
    return clean({(0,0):1+(p[0]*a+p[1]*b)/h,(1,0):-a/h,(0,1):-b/h})

def rowmul(a,b):
    n=len(a)
    out=[[F(0)]*n for _ in range(n)]
    for i in range(n):
        for k in range(n):
            if a[i][k]:
                for j in range(n):
                    if b[k][j]: out[i][j]+=a[i][k]*b[k][j]
    return out

def identity(n):
    return [[F(i==j) for j in range(n)] for i in range(n)]

def check_cardinals(curves,points):
    points=sorted(set(points)); n=len(points)
    if n==0: return 0
    signatures=[frozenset(i for i,f in enumerate(curves) if val(f,p)==0) for p in points]
    assert all(signatures)
    for i,j in combinations(range(len(curves)),2):
        assert sum(i in s and j in s for s in signatures)<=degree(curves[i])*degree(curves[j])
    columns=[]
    for i,p in enumerate(points):
        P={(0,0):F(1)}
        for k,f in enumerate(curves):
            if k not in signatures[i]:
                P=mul(P,scale(f,1/val(f,p)))
        for j,q in enumerate(points):
            if j!=i and signatures[j]==signatures[i]:
                P=mul(P,pointfactor(p,q))
        assert val(P,p)==1
        for j,q in enumerate(points):
            if j!=i and not signatures[j]<signatures[i]: assert val(P,q)==0
        columns.append(P)
    N=[[val(P,q) for P in columns] for q in points]
    I=identity(n)
    K=[[N[i][j]-I[i][j] for j in range(n)] for i in range(n)]
    inv=identity(n); power=identity(n)
    for a in range(1,11):
        power=rowmul(power,K)
        if a<10:
            for i in range(n):
                for j in range(n): inv[i][j]+=(-1)**a*power[i][j]
    assert not any(v for row in power for v in row)
    assert rowmul(N,inv)==I and rowmul(inv,N)==I
    for j in range(n):
        assert [sum(val(columns[k],p)*inv[k][j] for k in range(n)) for p in points]==I[j]
    return n

def monomials(e):
    return [(a,b) for a in range(e+1) for b in range(e+1-a)]

def det(A):
    A=[list(map(F,row)) for row in A]; n=len(A); d=F(1)
    for j in range(n):
        i=next((i for i in range(j,n) if A[i][j]),None)
        if i is None:return F(0)
        if i!=j:A[i],A[j]=A[j],A[i]; d=-d
        x=A[j][j];d*=x
        for i in range(j+1,n):
            c=A[i][j]/x
            for k in range(j+1,n):A[i][k]-=c*A[j][k]
            A[i][j]=F(0)
    return d

def rank(A):
    if not A:return 0
    A=[list(map(F,row)) for row in A]; rows=len(A); cols=len(A[0]); r=0
    for j in range(cols):
        i=next((i for i in range(r,rows) if A[i][j]),None)
        if i is None:continue
        A[i],A[r]=A[r],A[i]; x=A[r][j]
        for i in range(r+1,rows):
            c=A[i][j]/x
            for k in range(j+1,cols):A[i][k]-=c*A[r][k]
            A[i][j]=F(0)
        r+=1
        if r==rows:break
    return r

def recover(e,points,f):
    mons=monomials(e); q=len(mons); rows=[]
    for x,y in points:
        row=[x**a*y**b for a,b in mons]
        if rank(rows+[row])>len(rows): rows.append(row)
    assert len(rows)==q-1
    minors=[(-1)**j*det([row[:j]+row[j+1:] for row in rows]) for j in range(q)]
    assert all(t.denominator==1 for t in minors)
    p=clean(dict(zip(mons,minors)))
    assert degree(p)==e
    assert all(val(p,t)==0 for t in points)
    a=next(iter(f)); assert p==scale(f,p[a]/f[a])
    Z=max(2,max(abs(v) for t in points for v in t))
    from math import factorial
    assert max(map(abs,minors))<=factorial(q-1)*Z**(e*(q-1))
    return 1

def graph_curve(coeffs):
    p={(0,1):F(1)}
    p.update({(a,0):-F(v) for a,v in enumerate(coeffs) if v})
    return p

def graph_nodes(cs,xs):
    return [(x,sum(c*x**a for a,c in enumerate(cs))) for x in xs]

def test_signature_chains():
    checks=0
    for k in range(1,13):
        for n in range(1,k+1):
            sigs=[set(range(i,k)) for i in range(n)]
            if n>1:
                common=sigs[-2]
                assert len(common)>=2
                a,b=sorted(common)[:2]
                assert sum(a in s and b in s for s in sigs)>=n-1
                if n>=11: assert n-1>9
            checks+=1
    return checks

def main():
    rng=random.Random(1205864)
    cases=pts=rec=0
    # y=f(x) is absolutely irreducible; many curves share points.
    families=[[(0,1),(0,0,1),(0,0,0,1),(0,-1,2),(0,2,-2,1)],
              [(0,0),(0,1),(0,0,1),(0,0,0,1),(-1,0,1),(1,-1,0,1)],
              [(1,-2),(0,0,1),(1,0,-1),(0,-2,0,1),(1,1,-1,1)]]
    for _ in range(18):
        cs=[]
        for d in (1,2,3,3):
            while True:
                z=tuple(rng.randint(-2,2) for _ in range(d))+ (rng.choice([-2,-1,1,2]),)
                if z not in cs:cs.append(z);break
        families.append(cs)
    for cs in families:
        curves=[graph_curve(z) for z in cs]
        nodes=set()
        for z,f in zip(cs,curves):
            rec+=recover(degree(f),graph_nodes(z,range(-5,6)),f)
            nodes.update(graph_nodes(z,range(-2,3)))
        curves.append({(1,0):F(1)})
        nodes.update((0,y) for y in range(-2,3))
        pts+=check_cardinals(curves,nodes);cases+=1
    chain=test_signature_chains()
    print(f'PASS: {cases} arrangements; {pts} exact cardinal vectors; {rec} recovered integer curve equations; {chain} chain budgets.')

if __name__=='__main__':main()
