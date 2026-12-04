#!/usr/bin/env python3
"""Exact independent diagnostics for global high-design trace channels."""
from fractions import Fraction as F
from math import factorial, prod, comb
from functools import lru_cache

@lru_cache(None)
def ev(d,r,h):
    if r<h or (r-h)%2: return F(0)
    k=(r-h)//2
    return F(factorial(r),2**k*factorial(k)*prod(d+2*i for i in range((r+h)//2)))

@lru_cache(None)
def zonal(d,j):
    p={j:F(1)}
    for k in range(1,j//2+1):
        p[j-2*k]=-p[j-2*k+2]*F((j-2*k+2)*(j-2*k+1),2*k*(2*j-2*k+d-2))
    return p

@lru_cache(None)
def kernel(d,r,kind):
    if not r: return {0:F(1)}
    R={r:F(1)}; K={}; l={}
    for j in range(r,-1,-2):
        K[j]={k:a*R[j] for k,a in zonal(d,j).items()}
        l[j]=ev(d,r,j)
        for k,a in K[j].items(): R[k]=R.get(k,0)-a
    assert all(x==0 for x in R.values())
    P={}
    for i in K:
        for j in K:
            coef=(F(2,l[i]+l[j]) if kind=="L" else (1/l[i] if i==j else l[r]/(l[i]*l[j])))
            for a,x in K[i].items():
                for b,y in K[j].items():
                    P[a+b]=P.get(a+b,0)+coef*x*y
    assert sum(a*ev(d,k,0) for k,a in P.items())==1
    return P

def weights(d,m,kind,n):
    a=ev(d,m,m)/ev(d,2*m,0); z=d+2*m-2
    W={m:a,m-1:(m-1)*a*(F(z,z+2) if kind=="L" else 1)}
    if n==3:
        if kind=="L":
            W[m-2]=a*F((z-2)*((m*m-3*m+1)*(z*z-2*z)+4*(m-1)*(3*m-8)),2*(z+2)*(z*z-2*z+8))
        else:
            W[m-2]=a*F(m*m-3*m+1,2)
    W[0]=1-sum(W.values())
    return W

def check(d,m,kind,n):
    W=weights(d,m,kind,n)
    P={2*m:1/ev(d,2*m,0)}
    for r,w in W.items():
        for k,a in kernel(d,r,kind).items():
            P[k]=P.get(k,0)-w*a
    assert all(a==0 for k,a in P.items() if k>2*m-2*n),(d,m,kind,n,P)
    assert sum(a*ev(d,k,0) for k,a in P.items())==0
    return W

def main():
    count=0
    for d in [2,3,4,5,6,7,10,31,32,33,50,100,1000]:
        for m in range(4,17):
            for kind in ["L","W"]:
                for n in [2,3]:
                    w=check(d,m,kind,n)
                    if n==2 or m>=7 or (m==6 and kind=="L" and d<=32):
                        assert all(a>0 for a in w.values())
                    count+=1
    for d in range(2,33):
        w=check(d,6,"L",3)
        z=d+10
        assert w[0]==F(-17*z**3+768*z*z-1988*z+6640,231*(z+2)*(z*z-2*z+8))
        assert w[0]>0
        count+=1
    assert weights(100,4,"W",2)=={4:F(8,35),3:F(24,35),0:F(3,35)}
    power=[64000,273000,140400,-459000]
    bern=[sum(F(power[j]*comb(i,j),comb(3,j)) for j in range(i+1)) for i in range(4)]
    assert bern==[64000,155000,292800,18400]
    print(f"PASS {count} exact kernel/weight residual identities; Bernstein positivity certified.")
if __name__=="__main__": main()
