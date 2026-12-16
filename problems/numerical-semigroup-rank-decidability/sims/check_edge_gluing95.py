#!/usr/bin/env python3
"""Finite diagnostics of the GL2 edge gluing normal forms; not a rank decision solver."""
from itertools import product
from math import gcd

def mul(A,B):
    a,b,c,d=A;e,f,g,h=B
    return (a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h)
def det(A): a,b,c,d=A; return a*d-b*c
def inv(A):
    a,b,c,d=A;u=det(A);assert abs(u)==1
    return (u*d,-u*b,-u*c,u*a)
def S(k):return (1,0,k,1)
def act(A,v):a,b,c,d=A;x,y=v;return a*x+b*y,c*x+d*y
def primbasis(v):
    a,b=v;assert gcd(a,b)==1
    # Bezout by a finite search; test vectors are small.
    for r in range(-max(abs(a),abs(b))-1,max(abs(a),abs(b))+2):
        if b and (1-a*r)%b==0:
            q=(1-a*r)//b;return (a,-q,b,r)
        if not b and a*r==1:return (a,0,b,r)
    raise AssertionError(v)
def corevec(v):
    x,y=v
    if x==0:return v,0
    r=y%abs(x);k=(y-r)//x
    assert act(S(k),(x,r))==v
    return (x,r),k

def classify(A,vs):
    ws=[act(A,v) for v in vs]
    a,b,c,d=A
    X=[v[0] for v in vs];Xp=[v[0] for v in ws]
    Y=[v[1] for v in vs];Yp=[v[1] for v in ws]
    if all(v==(0,0) for v in vs):return 0
    if b==0:
        assert abs(a)==abs(d)==1
        k=c//a
        assert mul(S(k),(a,0,0,d))==A
        assert Xp==[a*x for x in X]
        assert Yp==[k*a*x+d*y for x,y in vs]
        return 1
    minors=[x*u-z*w for x,w in zip(X,Xp) for z,u in zip(X,Xp)]
    for i,j in product(range(len(vs)),repeat=2):
        assert X[i]*Xp[j]-X[j]*Xp[i]==b*(vs[i][0]*vs[j][1]-vs[j][0]*vs[i][1])
    if any(minors):
        assert abs(b)<=min(abs(m) for m in minors if m)
        a0=a%abs(b);d0=d%abs(b)
        assert (a0*d0-det(A))%b==0
        C=(a0,b,(a0*d0-det(A))//b,d0)
        k=(a-a0)//b;l=(d-d0)//b
        assert mul(mul(S(l),C),S(k))==A
        for v,w in zip(vs,ws):
            assert act(S(-l),w)==act(C,act(S(k),v))
        return 2
    row=X if any(X) else Xp
    assert any(row)
    g=gcd(*row);h=[x//g for x in row]
    if next(x for x in h if x)!=abs(next(x for x in h if x)):h=[-x for x in h]
    j=next(i for i,x in enumerate(h) if x)
    assert all(vs[j][t]%h[j]==0 and ws[j][t]%h[j]==0 for t in (0,1))
    v=tuple(x//h[j] for x in vs[j]);w=tuple(x//h[j] for x in ws[j])
    assert all(z==tuple(x*t for x in v) for z,t in zip(vs,h))
    assert all(z==tuple(x*t for x in w) for z,t in zip(ws,h))
    g=gcd(*v);assert g==gcd(*w)>0
    assert g<=max(abs(v[0]),abs(w[0]))
    v0,k=corevec(v);w0,l=corevec(w)
    C=mul(mul(S(-l),A),S(k))
    assert act(C,v0)==w0
    U=primbasis(tuple(x//g for x in v0));Up=primbasis(tuple(x//g for x in w0))
    H=mul(mul(inv(Up),C),U)
    assert H[0]==1 and H[2]==0 and abs(H[3])==1
    assert mul(mul(S(l),mul(mul(Up,H),inv(U))),S(-k))==A
    return 3

if __name__=='__main__':
    mats=[A for A in product(range(-6,7),repeat=4) if abs(det(A))==1]
    vecs=list(product(range(-2,3),repeat=2))
    counts=[0]*4
    for A in mats:
        for v,w in product(vecs,repeat=2):
            counts[classify(A,[v,w])]+=1
    print('matrices:',len(mats),'ordered difference pairs:',len(vecs)**2)
    print('zero, parallel, bounded-core, rank-one:',counts,'total:',sum(counts))
