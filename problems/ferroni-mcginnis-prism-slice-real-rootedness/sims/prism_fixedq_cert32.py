"""Exact fixed-residual-degree infinite-tail and group certificates.
No floating point is used in acceptance. All intervals are closed.
"""
from fractions import Fraction as F
from math import isqrt, prod
from functools import lru_cache
import sys
PI=F(157,50); SCALE=10**9
THRESHOLDS=[(10,28),(11,31),(12,34),(13,36),(14,39),(15,42),(16,44),(17,47)]

def slo(x):
    assert x>=0
    return F(isqrt(x.numerator*SCALE*SCALE//x.denominator),SCALE)
def shi(x):return slo(x)+F(1,SCALE)

@lru_cache(None)
def ratios(q):
    p=q-1
    return [F(1)]+[F(2*prod(range(p-2*j+2,p+1)),3*p**(2*j-1)) for j in range(2,q//2+1)]

def factors(q,W,l,h):
    Z=(2*W/PI)**2; c=h*h; M=max(c,1-l*l)
    E1=F(0);E2=F(0)
    for i,ratio in enumerate(ratios(q)):
        k=ratio*Z**i
        E1+=k*c**i;E2+=k*sum(M**j*c**(i-j) for j in range(i+1))
    return E1,E2

def fcap(U,l,h,a):return (shi(a*a-4*a*l*U+4*U*U)+2*h*U-a)/2

def bound(q,T,N,a,rho,chi,kind,l,h):
    b=F(q+1,q-1)
    if kind=='u1+':U=2*(shi(1+F(1,N))-l)
    elif kind=='u2+':
        U=2*h/(1+F(2,N))
        if l*l>F(1,N):U=min(U,1/(l+slo(l*l-F(1,N))))
    elif kind=='n+':U=2/(l+slo(l*l+1-F(1,N)))
    elif kind=='u-':U=2*(shi(1+F(1,N))+h)
    elif kind=='n-':
        d=1-F(1,N);U=2*(shi(h*h+d)+h)/d
    else:raise ValueError(kind)
    if kind.endswith('+'):
        d=1-b*h*T*U
        if d<=0:return None
        W=T*U/d;E1,E2=factors(q,W,l,h)
        cap=min(chi*fcap(U,l,h,a),rho*U*U)
        return b*h*h*W*W*E1+T*cap/(d*d)*E2
    W=T*U/(1+b*l*T*U);E1,E2=factors(q,W,l,h)
    Wstar=min(W,1/(2*b*l)) if l>0 else W
    cap=min(chi*fcap(U,-h,-l,a)/U,rho*U)
    return b*h*h*W*W*E1+cap*Wstar*(1-b*l*Wstar)*E2

@lru_cache(None)
def group(q,T,N,a,rho,chi,depth=12):
    cells=0;worst=F(0)
    kinds=['u1+','u2+','u-'] if a==1 else ['n+','n-']
    for kind in kinds:
        stack=[(F(0),F(1),0)]
        while stack:
            l,h,d=stack.pop();v=bound(q,T,N,a,rho,chi,kind,l,h)
            if v is not None and v<F(3,4):
                cells+=1;worst=max(worst,v);continue
            if d==depth:return False,cells,worst
            mid=(l+h)/2;stack.append((mid,h,d+1));stack.append((l,mid,d+1))
    return True,cells,worst

def tail(q,k0):
    assert k0>2*q
    T=F(q-1,k0);total=0;worst=F(0)
    for r in range(1,k0+1):
        for a in (1,2):
            rho=min(F(r,k0),F(1,a)) if r<k0 else F(1,a)
            ok,c,w=group(q,T,r+1,a,rho,F(1))
            if not ok:print('TAIL FAIL',q,k0,r,a,c,float(w),flush=True);return False
            total+=c;worst=max(worst,w)
    print('TAIL PASS',q,k0,'groups',2*k0,'cells',total,'max ceil/1000000',(worst.numerator*1000000+worst.denominator-1)//worst.denominator,flush=True)
    return True

def finite_group(q,k,C,r,a):
    D=2*k-C
    if D<=2*q:return False,0,F(0)
    return group(q,F(q-1,D),r+1,a,F(r,D),F(C,D),10)

if __name__=='__main__':
    for q,k0 in THRESHOLDS:
        if len(sys.argv)>1 and q not in list(map(int,sys.argv[1:])):continue
        assert tail(q,k0)
