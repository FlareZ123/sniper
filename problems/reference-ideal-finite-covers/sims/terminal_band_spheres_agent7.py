#!/usr/bin/env python3
"""Exact terminal sphere formulas; requires ordinary_band_balancing_agent7.py."""
from math import comb
from ordinary_band_balancing_agent7 import H, mul, prefix, add, S, base, sub, mon

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def F(M,l,s):
    if s<0:return 0
    return sum(c*C(s-l*j-i+M,M) for j in range(s//l+1) for i,c in enumerate((1,2,1)))

def Q(M,a,b,s):
    if s<0:return 0
    return 4*sum(c*C(s-a*i-b*j-r+M-1,M-1) for i in range(s//a+1) for j in range((s-a*i)//b+1) for r,c in enumerate((1,2,1)))

def main():
    tops=spheres=maxima=kernels=0
    for N in range(4,17):
        Hs=[H(N,m) for m in range(13)]
        for m in range(2,13):
            D=m*(N-1)+1
            for s in range(N-2):
                assert Hs[m][D-s]==-2*sum(C(s-j*(m-1)+m-2,m-2) for j in range(s//(m-1)+1))
                tops+=1
        for M in range(4,13):
            R0=M*(N-1)+2
            vals={}
            for m in range(M//2+1):
                n=M-m
                p=prefix(prefix(mul([1,2,1],mul(Hs[m],Hs[n]))))
                for s in range(N-2):
                    R=R0-s
                    actual=p[R] if R<len(p)else 4*N**M*R
                    if m==0:cor=-2*F(M,M-1,s-1)
                    elif m==1:cor=2*((N-1)*F(M,M-2,s)-(N+1)*F(M,M-2,s-1))
                    else:cor=Q(M,m-1,n-1,s)
                    assert actual==4*N**M*R+cor,(N,M,m,s,actual,cor)
                    vals.setdefault(s,[]).append((actual,m));spheres+=1
            for s,row in vals.items():
                best=max(v for v,m in row);winners={m for v,m in row if v==best}
                if M>=5:assert winners=={1}
                else:
                    sign=5*(s+2)*(N-s-3)-s*(s-1)
                    assert winners==({1} if sign>0 else {2} if sign<0 else {1,2})
                maxima+=1
        Ps=[base(N,i) for i in range(N)]
        for m in range(1,5):
            for n in range(1,5):
                lhs=sub(mul(Hs[m],Hs[n]),Hs[m+n])
                Lm=[S(m,Ps[a-1],Ps[a]) for a in range(1,N)]
                Ln=[S(n,Ps[a-1],Ps[a]) for a in range(1,N)]
                rhs=add(*(mul(mon(N+s-r),mul(add(*Lm[r-1:s]),add(*Ln[r-1:s]))) for r in range(1,N) for s in range(r,N)))
                assert lhs==mul([1,-2,1],rhs)
                kernels+=1
    print(f'PASS: {tops} reversed coefficients; {spheres} terminal sphere values; {maxima} maximizer classifications; {kernels} polynomial CP kernels')
if __name__=='__main__':main()
