#!/usr/bin/env python3
"""Independent exact regression for EnCol minimum denominator theorem."""
from collections import defaultdict
from itertools import product
import sympy as sp
z=sp.Symbol('z')

def legal_profile(k,n,x,y):
    out=0
    for w in product(range(3),repeat=n):
        if any(w[i] and w[i]==w[j] for i in range(n) for j in range(i+1,min(n,i+k+1))):
            continue
        out += x**w.count(1)*y**w.count(2)
    return out

def cooldown(k,n,x,y):
    states={(0,0):1}
    for _ in range(n):
        nxt=defaultdict(lambda:0)
        for (r,t),w in states.items():
            a,b=max(0,r-1),max(0,t-1)
            nxt[a,b]+=w
            if not r: nxt[k,b]+=x*w
            if not t: nxt[a,k]+=y*w
        states=nxt
    return sum(states.values())

def continuant(k,t):
    p=sp.Symbol('p')
    diag=[-t*p**(k+1)]*k
    diag[-1]+=1 if k%2 else -p
    def det(start):
        a,b=1,0
        for i in range(k-1,start-1,-1):
            a,b=sp.expand(diag[i]*a-(1 if i%2==0 else p*p)*b),a
        return a
    return p,det(0),det(1)

def D_E(k,t):
    p,A,U=continuant(k,t)
    _,A0,_=continuant(k,0)
    D=sp.cancel(A/A0)
    E=sp.cancel(p**(1-k)*U/A0)
    assert sp.denom(D)==1 and sp.denom(E)==1
    def convert(f):
        poly=sp.Poly(f,p)
        assert all(m[0]%2==0 for m,c in poly.terms())
        return sp.expand(sum(c*z**(m[0]//2) for m,c in poly.terms()))
    return convert(D),convert(E)

def rational(k,x,y,t):
    s=x+y
    if x==0 or y==0:
        return 1+s*sum(z**i for i in range(1,k+1)),1-z-s*z**(k+1)
    Dp,Ep=D_E(k,t)
    if x==y:
        assert t==x
        D=Dp
        B=2*t*z*Ep
    else:
        Dm,Em=D_E(k,-t)
        D=sp.expand(Dp*Dm)
        B=sp.expand(z*((s/2+t)*Ep*Dm+(s/2-t)*Em*Dp))
    N=sp.expand(D+B*sum(z**i for i in range(k)))
    Q=sp.expand((1-z)*D-z**k*B)
    return N,Q

def coeffs(N,Q,n):
    pn,pq=sp.Poly(N,z),sp.Poly(Q,z)
    values=[]
    for i in range(n+1):
        values.append(sp.expand(pn.nth(i)-sum(pq.nth(j)*values[i-j] for j in range(1,min(i,pq.degree())+1))))
    return values

if __name__=='__main__':
    I=sp.I
    weights=[(1,1,1),(2,2,2),(-1,-1,-1),(I,I,I),(1,4,2),(4,1,2),(1,-1,I),(I,4*I,2*I),(2,-8,4*I),(-2,-8,4),(1,0,0),(0,-1,0),(0,0,0)]
    ncases=ncoeff=nbrute=0
    for k in range(1,9):
        for X,Y,T in weights:
            x,y,t=map(sp.sympify,(X,Y,T)); N,Q=rational(k,x,y,t)
            expected=1 if x==y==0 else k+1 if x*y==0 else k*(k+1)//2+1 if x==y else k*(k+1)+1
            assert sp.Poly(Q,z).degree()==expected,(k,x,y,Q)
            assert sp.Poly(Q,z).nth(0)==1
            assert sp.gcd(sp.Poly(N,z,extension=I),sp.Poly(Q,z,extension=I)).degree()==0,(k,x,y)
            vs=coeffs(N,Q,14)
            for n,v in enumerate(vs):
                assert sp.expand(v-cooldown(k,n,x,y))==0,(k,x,y,n)
                ncoeff+=1
            if k<=4:
                for n in range(7):
                    assert sp.expand(vs[n]-legal_profile(k,n,x,y))==0
                    nbrute+=1
            ncases+=1
        print('k',k,'PASS',flush=True)
    print(ncases,'degree+gcd tests,',ncoeff,'cooldown comparisons,',nbrute,'literal word comparisons PASS')
