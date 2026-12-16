#!/usr/bin/env python3
"""Exact coupled-power certificate and 557r/8 finite complement."""
from fractions import Fraction as Q
from math import comb, ceil
from collections import defaultdict

def log_unit(x,n=16):
    assert 1<=x<=2
    z=(x-1)/(x+1); t=z; S=Q(0)
    for j in range(n):
        S+=2*t/(2*j+1); t*=z*z
    return S,S+2*t/((2*n+1)*(1-z*z))
L2,H2=log_unit(Q(2))

def log_interval(x):
    x=Q(x)
    assert x>0
    if x<1:
        lo,hi=log_interval(1/x)
        return -hi,-lo
    k=0
    while x>2: x/=2;k+=1
    lo,hi=log_unit(x)
    return lo+k*L2,hi+k*H2

def log_int_lower(n,bits=30):
    k=n.bit_length()-1
    y=Q(n,2**k) if k<=bits else Q(n>>(k-bits),2**bits)
    return log_unit(y)[0]+k*L2

def coupled():
    t=[Q(37,125),Q(63,200),Q(31,100),Q(3,10)]
    eps=[1,1,-1,1]
    w=[Q(1),t[0]**2/(2*t[1]),t[0]**3/(3*t[2])]
    w.append((t[0]**4/4+w[1]*t[1]**2/2)/t[3])
    total=sum(w);w=[v/total for v in w]
    C=defaultdict(Q);P=E=Q(0)
    for k in range(1,5):
        u,v,e=t[k-1],w[k-1],eps[k-1]
        for j in range(1,9):
            C[k*j]+=v*(-1)**(j-1)*e**j*u**j/j
        P+=v*(sum(Q(j-1,j)*u**j for j in range(2,9))+u**9/(1-u))
        E+=v*sum(u**j/j for j in range(2,9,2))
    assert C[2]==C[3]==C[4]==0
    A=C[1]-sum(abs(v) for i,v in C.items() if i!=1)-P
    assert A==Q(140855719045328088930817,809848286055362470400000)>Q(4,23)
    assert 2*(1+Q(23,4)*(P+E))<Q(7,2)
    print("coupled power A",A,"correction bound 7/2")

def positive(R,r,a):
    if R<=0:return False
    x,y=1,R
    for n in range(2,r+1):
        x,y=y,(R+n-1)*y-(2*R+2*a)*(n-1)*x
        if y<=0:return False
    return True

def upper(r,a):
    lo,hi=0,6*r
    assert positive(hi,r,a)
    while hi-lo>1:
        mid=(lo+hi)//2
        if positive(mid,r,a):hi=mid
        else:lo=mid
    assert positive(hi,r,a)
    return hi

def entropy_lower(c):
    return c*log_interval(c)[0]-(c-1)*log_interval(c-1)[1]

def main():
    coupled()
    assert 1-(Q(4,69)+(1-Q(4,69))*Q(68,134))>Q(23,50)
    # e upper by its factorial series with a geometric remainder
    term=ep=Q(1)
    for j in range(1,11):
        term/=j;ep+=term
    ep+=(term/11)*Q(12,11)
    eup=Q(2718282,1000000)
    assert ep<eup
    B=Q(924216,100000); U=Q(1070751,1000000); V=Q(11,10)
    assert Q(17,5)*eup<B
    assert eup**5*Q(12,17)**12<U**12
    assert 1+Q(5,17)**2<V<Q(9,8)
    Dhi=Q(5,12)+log_interval(Q(12,17))[1]
    assert Q(7,2)*Dhi<log_interval(Q(4,3))[0]
    Fhi=log_interval(Q(17,5))[1]+1+Q(23,4)*Dhi
    assert entropy_lower(Q(557,8))-2*Fhi>Q(11,5000)
    assert entropy_lower(Q(139,2))-2*Fhi>0
    assert Q(2,15)*Q(8,3)**6*Q(8,5)>55 and 55**2>3000
    # Finite comparisons
    Lmass=log_interval(Q(23,50))[0]
    logB=log_interval(B)[1];logU=log_interval(U)[1];logV=log_interval(V)[1]
    methods=[[0]*4,[0]*4]
    for r in range(2,3001):
        u=r-1; M=(557*r+7)//8; C=comb(M,u)
        lhs=Lmass+log_int_lower(C)
        for a in (0,1):
            Sc=ceil(Q(23,4)*u+Q(7,2)*a)
            if r>=8 and lhs>2*(u*logB+Sc*logU+a*logV):
                methods[a][0]+=1;continue
            cap=(lhs/2-u*logB-a*logV)/logU
            S0=cap.numerator//cap.denominator;R0=S0-2*a
            if R0>0 and lhs>2*(u*logB+S0*logU+a*logV) and positive(R0,r,a):
                methods[a][1]+=1;continue
            R0=upper(r,a)
            if M>=R0**2+3:
                methods[a][2]+=1;continue
            assert 23*C>50*comb(R0+u-1,u)**2,(r,a,R0,S0)
            methods[a][3]+=1
    assert methods==[[948,2049,2,0],[612,2379,6,2]]
    print("PASS 5998 finite radii/settings",methods,"and all rational tail inequalities")
if __name__=="__main__":
    main()
