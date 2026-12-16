#!/usr/bin/env python3
"""Exact replay of determinant-pencil identities and small-field classifications."""
from itertools import product
import sympy as sp

x0,x1,x2,v=sp.symbols('x0 x1 x2 v')
x=(x0,x1,x2)
y=tuple(v/z for z in x)
F=sp.prod(x)+sp.prod(y)+v*sum(x+y)
assert sp.cancel(F-sp.prod(x[i]*x[(i+1)%3]+v for i in range(3))/sp.prod(x))==0

X,Y,U=sp.symbols('X Y U')
c=sp.Matrix(3,3,sp.symbols('c0:9'))
N=sp.Matrix([[0,1,0],[0,0,1],[0,0,0]])
f=sp.Poly((X*sp.eye(3)+Y*N+U*c).det(),Y)
assert sp.expand(f.coeff_monomial(Y**2)-U*c[2,0])==0
assert sp.expand(f.coeff_monomial(Y).coeff(U,1)+X*(c[1,0]+c[2,1]))==0
C=c.subs({c[2,0]:0,c[2,1]:-c[1,0]})
assert sp.expand((X*sp.eye(3)+Y*N+U*C).det()-(X*sp.eye(3)+U*C).det()-Y*U**2*c[1,0]*(c[0,0]-c[2,2]))==0
assert sp.expand((C-c[0,0]*sp.eye(3)).det().subs({c[2,2]:c[0,0],c[0,2]:0}))==0
print('PASS: exact rational determinant identities',flush=True)

def field(q):
    p=next(p for p in product(range(q),repeat=3)
           if all((t**3+p[2]*t*t+p[1]*t+p[0])%q for t in range(q)))
    elems=list(product(range(q),repeat=3))
    def add(a,b):return tuple((a[i]+b[i])%q for i in range(3))
    def mul(a,b):
        c=[0]*5
        for i,j in product(range(3),repeat=2):c[i+j]+=a[i]*b[j]
        for k in (4,3):
            for i in range(3):c[k-3+i]-=c[k]*p[i]
        return tuple(z%q for z in c[:3])
    def power(a,n):
        b=(1,0,0)
        while n:
            if n&1:b=mul(a,b)
            n//=2
            if n:a=mul(a,a)
        return b
    norm={a:power(a,q*q+q+1) for a in elems}
    tr={a:add(add(a,power(a,q)),power(a,q*q)) for a in elems}
    assert all(n[1:]==(0,0) for n in norm.values())
    assert all(t[1:]==(0,0) for t in tr.values())
    tested=accepted=0
    for a,b in product(elems,repeat=2):
        w=mul(a,b)
        if w[1:]!=(0,0):continue
        tested+=1
        lhs=(norm[a][0]+norm[b][0]+w[0]*(tr[a][0]+tr[b][0]))%q
        ok=lhs==0
        expected=a[1:]==(0,0) and b==((-a[0])%q,0,0)
        assert ok==expected,(q,a,b,w,lhs)
        accepted+=ok
    assert accepted==q
    print(f'PASS: F_{q}^3 cyclic flows, {tested} base-product pairs, {accepted} solutions',flush=True)

def jordan(q):
    forms=((2,0),(1,2),(0,1));groups=[{} for _ in forms]
    tested=0
    for a,b0,b1,b2,u,v,w in product(range(q),repeat=7):
        if a*(b0-b2)%q:continue
        rows=((b0,u,v),(a,b1,w),(0,(-a)%q,b2))
        tr=(b0+b1+b2)%q
        e2=(b0*b1+b0*b2+b1*b2-u*a+w*a)%q
        det=(b0*(b1*b2+w*a)-u*a*b2-v*a*a)%q
        roots=[r for r in range(q) if (r**3-tr*r*r+e2*r-det)%q==0]
        if roots and not any((tr-3*r)%q==0 and (e2-3*r*r)%q==0 and (det-r**3)%q==0 for r in roots):continue
        tested+=1
        for k,(p,t) in enumerate(forms):
            if rows[t][p]!=0:continue
            col=tuple(row[p] for row in rows)
            key=col+rows[t]
            groups[k].setdefault(key,[]).append(rows)
    assert max(map(len,groups[0].values()))<=q
    for g in groups[1].values():assert len({tuple(row[0] for row in C) for C in g})==1
    for g in groups[2].values():assert len({tuple(C[i][1] for i in (1,2)) for C in g})==1
    print(f'PASS: Jordan F_{q}, {tested} admissible matrices, group maxima '+str([max(map(len,g.values())) for g in groups]),flush=True)

if __name__=='__main__':
    for q in (5,7):field(q)
    for q in (3,5):jordan(q)
