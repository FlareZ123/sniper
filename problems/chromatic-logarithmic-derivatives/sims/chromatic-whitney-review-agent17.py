#!/usr/bin/env python3
"""Independent Whitney edge-subset proof certificates for subdivision witnesses.
All reported signs and rational margins are exact. No graph library required.
"""
from fractions import Fraction
from math import comb

def mul(a,b,k):
    return tuple(sum(a[i]*b[j-i] for i in range(j+1)) for j in range(k+1))

def scaled_jets(v, edges, lens, p, q, k=3):
    """Return [z^j] q^N (-1)^N P_G(-(p+z)/q), j=0,...,k."""
    m=len(edges); assert len(lens)==m
    N=v+sum(l-1 for l in lens)
    jets={}
    for l in set(lens):
        jets[l]=tuple(sum(comb(l,r+1)*comb(r,j)*p**(r-j)*q**(l-1-r)
                          for r in range(j,l)) for j in range(k+1))
    prod=[(1,)+(0,)*k]; deg=[0]
    for l in lens:
        prod += [mul(a,jets[l],k) for a in prod]
        deg += [d+l-1 for d in deg]
    allm=(1<<m)-1
    yp=[tuple(comb(c,j)*p**(c-j) if j<=c else 0 for j in range(k+1))
        for c in range(v+1)]
    out=[0]*(k+1)
    for F in range(1<<m):
        par=list(range(v)); c=v
        def find(a):
            while par[a]!=a:a=par[a]
            return a
        for i,(a,b) in enumerate(edges):
            if F>>i&1:
                a,b=find(a),find(b)
                if a!=b: par[a]=b;c-=1
        rank=F.bit_count()-v+c
        S=allm^F
        sign=(-1)**rank
        weight=sign*q**(N-c-deg[S])
        z=mul(yp[c],prod[S],k)
        for j in range(k+1):out[j]+=weight*z[j]
    assert out[0]>0
    return N,out

def curvature(jet,q):
    a,b,c=jet[:3]
    return Fraction(q*q*(2*c*a-b*b),a*a)

def third_log_x(jet,q):
    a,b,c,d=jet[:4]
    return -q**3*(6*Fraction(d,a)-6*Fraction(c*b,a*a)+2*Fraction(b**3,a**3))

def main():
    theta=[(0,1)]*3
    N,J=scaled_jets(2,theta,[32]*3,1,11)
    z=curvature(J,11)
    assert N==95 and z>1
    print('author T32 L2 >1:',float(z))
    N,J=scaled_jets(2,theta,[20]*3,1,500)
    y=Fraction(1,500)
    gap=third_log_x(J,500)+2*(1/y**3+(N-1)/(1+y)**3)
    assert N==59 and gap < -1
    print('author T20 lower comparison L3 gap <-1:',float(gap))
    prism=[(0,1),(0,4),(0,5),(1,2),(1,6),(2,3),(2,7),(3,4),(3,8),(4,9),
           (5,6),(5,9),(6,7),(7,8),(8,9)]
    N,J=scaled_jets(10,prism,[4]*14+[2],4,15,2)
    z=curvature(J,15)
    assert N==53 and z>Fraction(1,5)
    print('pentagonal prism subdivision N=53 L2 >1/5:',float(z))
    pet=[(0,1),(0,4),(0,5),(1,2),(1,6),(2,3),(2,7),(3,4),(3,8),(4,9),
         (5,7),(5,8),(6,8),(6,9),(7,9)]
    N,J=scaled_jets(10,pet,[2,4,4,4,4,4,4,4,2,4,4,4,4,4,4],9,32,2)
    z=curvature(J,32)
    assert N==51 and z>Fraction(1,10)
    print('Petersen subdivision N=51 L2 >1/10:',float(z))

if __name__=='__main__':main()
