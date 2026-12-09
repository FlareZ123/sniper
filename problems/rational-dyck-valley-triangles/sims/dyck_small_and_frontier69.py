#!/usr/bin/env python3
"""Independent exact finite-slope + low-gcd verification.
Floating-point action coordinates choose rational witnesses only; signs are exact.
"""
from fractions import Fraction as F
from math import gcd, comb, pi, sin, tan, atan

def sonin_old(a,c):
    M=a*c*(a*a-c*c); B=F(2,a+c)
    T=F(2,11) if c==1 else F(19,100)
    if c>=2 and F(1024,M)<=T**3: return True
    H=F(0)
    for R in range(1,10):
        H+=F(1,R); d=T-B*(H-(F(2,5) if c==1 else 0))
        if d>0 and F(432,M*R)<=d**3:return True
    return False

def exceptional():
    assert all(sonin_old(45,c) for c in range(1,30))
    assert sonin_old(31,30)
    p=[(a,c) for c in range(1,30) for a in range(c+1,45) if gcd(a,c)==1 and not sonin_old(a,c)]
    assert len(p)==248
    return p

def conv(x,y):
    z=[0]*(len(x)+len(y)-1)
    for i,a in enumerate(x):
        for j,b in enumerate(y):z[i+j]+=a*b
    return z

def Hs(a,c,nmax):
    P=[None]+[[0]+[F(comb(r*a-1,j)*comb(r*c-1,j),j+1) for j in range(r*c)] for r in range(1,nmax+1)]
    E=[[F(1)]]; H=[]
    for n in range(1,nmax+1):
        v=[F(0)]*(n*c+1)
        for r in range(1,n+1):
            for i,h in enumerate(conv(P[r],E[n-r])):v[i]+=r*h
        v=[x/n for x in v]
        assert v[0]==0 and v[1]==1 and all(x.denominator==1 for x in v)
        E.append(v); H.append([int(x) for x in v[1:]])
    return H

def exact_K(H,p,q):
    d=len(H)-1
    return sum(h*(-p)**j*(q-p)**(d-j) for j,h in enumerate(H))

def sample_theta(a,c,n,j,offset):
    k=(a-c)/(a+c); eta=4*a*c/(a+c)**2
    target=(j+offset)*pi/(n*(a+c)); lo,hi=0.0,pi/2
    for _ in range(55):
        m=(lo+hi)/2
        if m-k*atan(k*tan(m))<target:lo=m
        else:hi=m
    return eta*sin((lo+hi)/2)**2

def verify_small():
    ncases=npoints=0;bad=[]; Q=10**12
    for a,c in exceptional():
        if c==1:continue
        for n,H in enumerate(Hs(a,c,4),1):
            last=0; d=n*c-1
            for j in range(1,d+1):
                found=False
                for off in (2/3,1/2,3/4,5/8,7/8,3/8,1/4):
                    p=round(Q*sample_theta(a,c,n,j,off))
                    if p>last and p*(a+c)**2<Q*4*a*c and (-1)**j*exact_K(H,p,Q)>0:
                        last=p; found=True;break
                if not found:bad.append((a,c,n,j));break
                npoints+=1
            else:ncases+=1
    print('small-gcd exact sign cases:',ncases,'sign witnesses:',npoints,'failures:',bad)
    assert not bad
if __name__=='__main__':verify_small()
