#!/usr/bin/env python3
"""Exact polynomial signs for the sharp exponent of Sokal RR, -1/2<=q<=0.
All operations use Python integers. The variable is a=-q.
"""
from math import comb, factorial, isqrt
from functools import lru_cache


def trim(p):
    while len(p)>1 and not p[-1]:p.pop()
    return p

def add(a,b):
    r=a.copy()+[0]*max(0,len(b)-len(a))
    for i,c in enumerate(b):r[i]+=c
    return trim(r)

def scale(a,c):return [v*c for v in a] if c else [0]

def sub(a,b):return add(a,scale(b,-1))

def pack(a,nb):
    mask=(1<<(8*nb))-1;carry=0;out=bytearray()
    for x in a:
        x+=carry;out+=(x&mask).to_bytes(nb,'little');carry=x>>(8*nb)
    return int.from_bytes(out,'little')+(carry<<(8*nb*len(a)))

def mul(a,b):
    if len(a)==1:return scale(b,a[0])
    if len(b)==1:return scale(a,b[0])
    if min(len(a),len(b))<=5:
        out=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):out[i+j]+=x*y
        return trim(out)
    # Balanced Kronecker substitution. Every coefficient has magnitude < B/4.
    bits=max(abs(x).bit_length() for x in a)+max(abs(x).bit_length() for x in b)+min(len(a),len(b)).bit_length()+2
    nb=(bits+7)//8;B=1<<(8*nb);h=B>>1
    p=pack(a,nb)*pack(b,nb);n=len(a)+len(b)-1
    raw=p.to_bytes(nb*n,'little',signed=True);out=[];carry=0
    for i in range(0,len(raw),nb):
        x=int.from_bytes(raw[i:i+nb],'little')+carry
        if x>=h:x-=B;carry=1
        else:carry=0
        out.append(x)
    return trim(out)

def powers(p,n):
    r=[[1]]
    for _ in range(n):r.append(mul(r[-1],p))
    return r

def tri(j):return j*(j-1)//2

@lru_cache(None)
def prod_h(M,L):
    # b=p-2, b^2=5b-h, h=6a/(1-a+a^2).
    # product_{i=0}^{M-2}(L-1-b+i)=u(h)+b*v(h).
    u,v=[1],[0]
    for i in range(M-1):
        C=L-1+i
        u,v=add(scale(u,C),[0]+v),sub(scale(v,C-5),u)
    return u,v

def numerator(n):
    k=(1+isqrt(1+8*n))//2
    E=[0]*(k+1)
    for j in range(3,k+1):E[j]=n//tri(j)
    H=(n-1)//2
    P3=[1,-1,1]
    hs=[[0]*i+scale(p,6**i) for i,p in enumerate(reversed(powers(P3,H)))]
    P=[None]*3+[powers([(-1)**i for i in range(j)],E[j]) for j in range(3,k+1)]
    fac=[factorial(i) for i in range(n+1)]
    TP=powers([1,-1],n)
    @lru_cache(None)
    def prod_a(M,L):
        u,v=prod_h(M,L)
        def ev(p):
            r=[0]
            for i,c in enumerate(p):
                assert i<=H or c==0
                if c:r=add(r,scale(hs[i],c))
            return r
        return ev(u),ev(v)
    U,V=[0],[0];terms=0
    def rec(j,rem,m,l,den,sign,acc,factor):
        nonlocal U,V,terms
        if j==2:
            M=m+rem;L=l+rem;den*=fac[rem]
            assert fac[n]%den==0
            u,v=prod_a(M,L);w=sign*(fac[n]//den)
            factor=mul(factor,TP[n-M])
            U=add(U,scale(mul(factor,u),w));V=add(V,scale(mul(factor,v),w));terms+=1
            return
        for x in range(rem//tri(j)+1):
            d=E[j]-acc-x;assert d>=0
            rec(j-1,rem-tri(j)*x,m+x,l+(j-1)*x,den*fac[x],sign*(-1)**(j*x),acc+x,mul(factor,P[j][d]))
    rec(k,n,0,0,1,1,0,[1])
    # The sign of U+bV equals sign of [z^n](1-r^p)/p.
    return U,V,terms

# Exact Bernstein coefficients, scaled by a positive common factor.
def bern_half(p):
    # Substitute a=x/2. For degree d, B_i=sum_{k<=i} c_k 2^-k C(i,k)/C(d,k).
    # Multiply all by 2^d d!, so B_i = sum c_k*2^(d-k)*k!*(d-k)!*C(i,k).
    d=len(p)-1
    f=[factorial(i) for i in range(d+1)]
    row=[c*(1<<(d-k))*f[k]*f[d-k] for k,c in enumerate(p)]
    # Pascal transform via repeated prefix summation, O(d^2).
    return [sum(row[k]*comb(i,k) for k in range(i+1) if row[k]) for i in range(d+1)]

def certificate(U,V):
    # The numerator is affine in b and 0<=b<=1. Both endpoint polynomials
    # have all positive Bernstein coefficients on 0<=a<=1/2.
    B,C=bern_half(U),bern_half(add(U,V))
    assert min(B)>0 and min(C)>0
    return len(B)+len(C)

if __name__=='__main__':
    import sys,time
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 4;hi=int(sys.argv[2]) if len(sys.argv)>2 else 59
    for n in range(lo,hi+1):
        t=time.monotonic();U,V,m=numerator(n)
        count=certificate(U,V)
        print(n,'degrees',len(U)-1,len(V)-1,'partitions',m,'positive Bernstein coefficients',count,'seconds',round(time.monotonic()-t,3),flush=True)
