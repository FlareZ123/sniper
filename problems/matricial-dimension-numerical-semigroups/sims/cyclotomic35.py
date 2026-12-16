#!/usr/bin/env python3
"""Independent exact cyclotomic norm and squarefree certificate; SymPy required."""
from collections import Counter
from itertools import combinations
from math import gcd,isqrt
import sympy as sp
X=sp.Symbol('X')

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def census(m,u,v):
    phi=sp.Poly(sp.cyclotomic_poly(m,X),X,domain=sp.ZZ)
    def poly(i,j):
        return sp.Poly(X**((u*i+v*j)%m)-X**((u*j+v*i)%m)-X**((v*j)%m)+X**((v*i)%m)+X**((u*j)%m)-X**((u*i)%m),X,domain=sp.ZZ)
    def distinct(ids):return all(len({w*t%m for t in ids})==len(ids) for w in (u,v,u-v))
    norms={(i,j):abs(int(phi.resultant(poly(i,j)))) for i,j in combinations(range(1,m),2)}
    hist=Counter(); quads=[]
    for i,j,k in combinations(range(1,m),3):
        if not distinct((0,i,j,k)):continue
        g=gcd(gcd(norms[i,j],norms[i,k]),gcd(norms[j,k],norms[j-i,k-i]))
        assert g
        hist[g]+=1;quads.append((i,j,k))
    print(m,u,v,dict(sorted(hist.items())),flush=True)
    return quads,hist

def residual(m,u,v,quads,p,z,d=0):
    assert prime(p)
    if d:assert pow(d,(p-1)//2,p)==p-1
    def add(a,b):return ((a[0]+b[0])%p,(a[1]+b[1])%p)
    def neg(a):return (-a[0]%p,-a[1]%p)
    def mul(a,b):return ((a[0]*b[0]+d*a[1]*b[1])%p,(a[0]*b[1]+a[1]*b[0])%p)
    one=(1,0);zero=(0,0)
    powers=[one]
    for i in range(m):powers.append(mul(powers[-1],z))
    assert powers[m]==one and len(set(powers[:m]))==m
    def det(i,j):
        a=powers[u*i%m];b=powers[v*i%m];c=powers[u*j%m];e=powers[v*j%m]
        return add(mul(add(a,neg(one)),add(e,neg(one))),neg(mul(add(c,neg(one)),add(b,neg(one)))))
    out=[(i,j,k) for i,j,k in quads if det(i,j)==det(i,k)==det(j,k)==zero]
    print('residue',m,p,out,flush=True)
    return out

def squarefree():
    f=sp.Poly(1-40*X**39+39*X**40,X,domain=sp.ZZ)
    g=sp.Poly(32-39*X**7+7*X**39,X,domain=sp.ZZ)
    F=f.exquo(sp.Poly((X-1)**2,X));G=g.exquo(sp.Poly((X-1)**2,X))
    H=sp.Poly(sum((33+i)*X**i for i in range(7)),X,domain=sp.ZZ)
    assert 7*F+sp.Poly(40-39*X,X)*G==39*H
    # Pseudo-remainder relation: lc(H)^(deg G-deg H+1)*G = quotient*H + remainder.
    Q,R=G.pdiv(H);assert 39**(G.degree()-H.degree()+1)*G==Q*H+R
    content,M=R.primitive();print('prem content factors',sp.factorint(abs(int(content))), 'M degree',M.degree(),flush=True)
    # Derive a degree-one Bezout consequence over Q; clear denominators exactly.
    A,B,L=sp.gcdex(H,M);print('gcd degree',L.degree(),flush=True)
    # To avoid introducing unnecessary exceptional factors, search a Bezout
    # expression of degree <=1 using degree bounds from Euclidean elimination.
    # Columns H*x^i i=0..3, M*x^i i=0..4: 9 unknowns, cancel powers2..9.
    cols=[H*sp.Poly(X**i,X) for i in range(4)]+[M*sp.Poly(X**i,X) for i in range(5)]
    ns=sp.Matrix([[c.nth(j) for c in cols] for j in range(2,10)]).nullspace()
    print('nullity',len(ns),flush=True)
    for v in ns:
        l=sp.ilcm(*[x.q for x in v]);v=[int(x*l) for x in v]
        T=sum((a*c for a,c in zip(v,cols)),sp.Poly(0,X))
        h=gcd(abs(int(T.nth(0))),abs(int(T.nth(1))))
        print('degree-one certificate',T.as_expr(),'coefficient gcd factors',sp.factorint(h),flush=True)
        assert h and (7*39**32)%h==0
    assert ns

if __name__=='__main__':
    q,h=census(39,32,33);assert h=={169:5648,13351:48,4826809:220,74926657:24}
    for p,r in [(79,9),(443353,143387)]:assert not residual(39,32,33,q,p,(r,0))
    q,h=census(13,6,7);assert h=={2197:220}
    q,h=census(7,39,40);assert h=={343:20}
    q,h=census(40,7,39);assert h=={625:1864,15625:8,25625:144,2325625:8,8125625:16,9150625:4,244140625:4}
    for p,z,d in [(11,(1,4),2),(61,(0,2),2),(13001,(2332,0),0)]:assert not residual(40,7,39,q,p,z,d)
    r41=residual(40,7,39,q,41,(6,0));assert r41==[(1,14,37),(3,4,17),(13,36,39),(23,26,27)]
    for i,j,k in r41:
        U,V=pow(6,7*i,41),pow(6,39*i,41)
        B=(V-1)*pow(U-V,-1,41)%41;C=(-1-B)%41;alpha=pow(B,23,41)
        assert alpha!=0 and pow(alpha,7,41)==B and C*pow(pow(alpha,39,41),-1,41)%41==8
        assert {alpha*pow(6,t,41)%41 for t in (0,i,j,k)}=={15,17,23,32}
    assert [r for r in range(1,41) if (1+pow(r,7,41)+8*pow(r,39,41))%41==0]==[15,17,23,32]
    squarefree();print('ALL PASS')
