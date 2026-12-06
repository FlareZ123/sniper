#!/usr/bin/env python3
"""Exact rational Taylor-remainder certificate for finite L=2 cutoff.
No sampling. All bounds apply simultaneously to every M >= cutoff.
"""
from fractions import Fraction as F
from math import factorial
from functools import lru_cache

H=20

def mul(a,b,cap=None):
    n=len(a)+len(b)-1
    if cap is not None: n=min(n,cap+1)
    c=[F(0)]*n
    for i,x in enumerate(a):
        for j,y in enumerate(b[:max(0,n-i)]): c[i+j]+=x*y
    return c

def val(a,z):
    v=F(0)
    for x in reversed(a):v=v*z+x
    return v

@lru_cache(None)
def partitions(n,d):
    if n==0:return ((),)
    if n<d:return ()
    return tuple((l,)+p for l in range(d,n+1) for p in partitions(n-l,l))

@lru_cache(None)
def den_series(h,K):
    a=[F(1)]+[F(0)]*K
    for i in range(1,h):
        for j in range(1,K+1):a[j]+=i*a[j-1]
    return a

def den(h,z):
    v=F(1)
    for i in range(1,h): v*=1-i*z
    return v

@lru_cache(None)
def subset_sums(fixed):
    # only multiplicity counts, not signs: bounds use the absolute majorant
    a={0:1}
    for l in fixed:
        b=a.copy()
        for h,c in a.items():b[h+l]=b.get(h+l,0)+c
        a=b
    return tuple(sorted(a.items()))

def group(p):
    a=[]
    for l in p:
        if a and a[-1][0]==l:a[-1]=(l,a[-1][1]+1)
        else:a.append((l,1))
    return a

def remainder_term(h,q,poly,K,z):
    p=h-q
    major=val(poly,z)/den(h,z)
    n=K-p
    if n<0:return major*z**(-n-1)
    first=mul(poly,den_series(h,n),n)
    v=(major-val(first,z))/z**(n+1)
    assert v>=0
    return v

def large_h_bound(M0,K,d,f,Q):
    """Sum absolute terms with h>=H and h<M/2, divided by z^(K+1)."""
    assert H<=M0//2 and M0>d*Q and K+Q<=H and K+2<=(d-1)*Q
    low=F(2**f*factorial(H))/(1-F(H-1,M0))**H*sum(
        F(M0)**(K+1+q-H)/ (d**q*factorial(q)) for q in range(Q))
    high=F(2**f,2*d)*(F(factorial(Q)*d**Q)/(1-F(d*Q,M0))**Q)**(d-1)*F(M0)**(K+2-(d-1)*Q)
    return low+high

def subset_bound(M0,K,fixed,d,limits,only_l=None):
    """Variable multiplicities c_l=a_l M + b_l; limits(l,i) bounds |a_l|, |b_l-i|.
    Fixed indexed parts are treated separately; only_l restricts available variable lengths.
    """
    z=F(1,M0); total=F(0)
    for a,c in subset_sums(tuple(fixed)):
        for h in range(a,H):
            for p in partitions(h-a,d):
                if only_l is not None and any(l!=only_l for l in p):continue
                if not p and a==0:continue
                num=[F(c*factorial(h)),F(2*h*c*factorial(h))]
                for l,m in group(p):
                    for i in range(m):num=mul(num,list(limits(l,i)))
                    num=[v/factorial(m) for v in num]
                total+=remainder_term(h,len(p),num,K,z)
    return total+large_h_bound(M0,K,d,len(fixed),7 if d==3 else 5)

def signed_subsets(fixed):
    a={0:1}
    for l in fixed:
        b=a.copy();sgn=(-1)**(l+1)
        for h,c in a.items():b[h+l]=b.get(h+l,0)+sgn*c
        a=b
    return a.items()

def exact_coeffs(K,fixed,d,affine):
    """Exact coefficients through z^K with c_l=a_l/z+b_l.
    Omitted variable lengths have count zero for this coefficient calculation.
    """
    out=[F(0)]*(K+1)
    for a,c in signed_subsets(fixed):
        for h in range(a,H):
            for p in partitions(h-a,d):
                order=h-len(p)
                if order>K or any(l not in affine for l in p):continue
                sign=(-1)**(sum(p)+len(p))
                num=[F(sign*c*factorial(h)),F(-2*h*sign*c*factorial(h))]
                for l,m in group(p):
                    al,bl=affine[l]
                    for i in range(m):num=mul(num,[al,bl-i])
                    num=[v/factorial(m) for v in num]
                series=mul(num,den_series(h,K-order),K-order)
                for i,x in enumerate(series):out[order+i]+=x
    return out

def coeff_difference(K,rho,beta):
    C=sum(rho)
    a=exact_coeffs(K,rho+(2,),3,{3:(F(1,3),-F(C+2,3))})
    b=exact_coeffs(K,rho,4,beta)
    return [x-y for x,y in zip(a,b)]

def verify_coeffs():
    for rho in ((),(3,),(2,2),(5,)):
        for x in (F(0),F(1)):
            assert coeff_difference(3,rho,{4:(x,F(0))})==[0,0,0,24*x-2*(sum(rho)+2)]
    known={}
    for j,a,offset,constant in [(4,F(1,6),F(2,3),-12),(5,F(1,30),-F(5,3),-208),(6,F(1,90),None,-1848)]:
        for b,x in ((F(0),F(0)),(F(1),F(0)),(F(0),F(1))):
            beta=dict(known);beta[j]=(a,b);beta[j+1]=(x,F(0))
            assert coeff_difference(j,(),beta)==[0]*j+[(-1)**j*factorial(j)*b-(-1)**j*factorial(j+1)*x+constant]
        if offset is not None:known[j]=(a,offset)

def E(M0,K,rho=(),known=None):
    known=known or {}
    C=sum(rho)
    def al(l,i):return F(1,3),F(C+2,3)+i
    def bl(l,i):
        if l not in known:return F(1,l),F(i)
        a,lo,hi=known[l]
        return abs(a),max(abs(lo-i),abs(hi-i))
    return subset_bound(M0,K,tuple(rho)+(2,),3,al,3)+subset_bound(M0,K,tuple(rho),4,bl)

def check(M0,verbose=True):
    def show(*s):
        if verbose:print(*s)
    # First use M>=M0, N>M/7 to guarantee R>=1024.
    assert M0>=14336
    for rho in ((3,),(2,2),(5,)):
        err=E(M0,3,rho)
        show('C',sum(rho),'scaled E3',float(err/M0),'gap',2*(sum(rho)+2)-6)
        if not err/M0<2*(sum(rho)+2)-6:return False
    B4=E(M0,3)/24
    err=E(M0,4,known={4:(F(1,6),-B4,B4)})
    delta=err/(24*M0)
    lo=F(1,2)-delta; hi=F(5,6)+delta+4*B4/M0
    show('b4 bound',float(B4),'interval',float(lo),float(hi))
    if not (lo>F(1,6) and hi<F(7,6)):return False
    known={4:(F(1,6),F(2,3),F(2,3))}
    B5=E(M0,4,known=known)/120
    known[5]=(F(1,30),-B5,B5)
    err=E(M0,5,known=known);delta=err/(120*M0)
    lo=-F(26,15)-delta;hi=-F(47,30)+delta+(F(8,3)+5*B5)/M0
    show('b5 bound',float(B5),'interval',float(lo),float(hi))
    if not (lo>-F(56,30) and hi<-F(44,30)):return False
    known[5]=(F(1,30),-F(5,3),-F(5,3))
    B6=E(M0,5,known=known)/720
    known[6]=(F(1,90),-B6,B6)
    err=E(M0,6,known=known);delta=err/(720*M0)
    lo=F(77,30)-delta;hi=F(8,3)+delta+(F(8,3)+F(25,3)+6*B6)/M0
    show('b6 bound',float(B6),'interval',float(lo),float(hi))
    # Bootstrap the coarse interval: its own endpoints are proved enclosures.
    known[6]=(F(1,90),lo,hi)
    err=E(M0,6,known=known);delta=err/(720*M0)
    B6b=max(abs(lo),abs(hi))
    lo=F(77,30)-delta;hi=F(8,3)+delta+(F(8,3)+F(25,3)+6*B6b)/M0
    show('b6 refined',float(lo),float(hi))
    if not (lo>F(220,90) and hi<F(250,90)):return False
    show('PASS effective cutoff M >=',M0)
    return True

if __name__=='__main__':
    import sys
    M0=int(sys.argv[1]) if len(sys.argv)>1 else 14336
    verify_coeffs()
    assert check(M0)
