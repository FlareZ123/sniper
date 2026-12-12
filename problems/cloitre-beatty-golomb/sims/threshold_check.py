#!/usr/bin/env python3
"""Exact rational-quadratic replay for the inverse-threshold theorem.
A triple (p,q,h) represents (p+q*sqrt(r))/h, h>0.
No floating point. The theorem is proved separately, not by these samples.
"""
from math import gcd,isqrt
from functools import cmp_to_key


def fl(p,q,h,r):
    z=isqrt(q*q*r)
    if q<0:
        z=-z-(z*z!=q*q*r)
    return (p+z)//h


def sign(p,q,r):
    if p==0:return (q>0)-(q<0)
    if q==0:return (p>0)-(p<0)
    if p>0 and q>0:return 1
    if p<0 and q<0:return -1
    v=p*p-q*q*r
    return ((v>0)-(v<0))*(1 if p>0 else -1)


def cmp(x,y,r):
    p,q,h=x;P,Q,H=y
    return sign(p*H-P*h,q*H-Q*h,r)


def norm(p,q,h):
    g=gcd(gcd(abs(p),abs(q)),h)
    return p//g,q//g,h//g


def add(x,y):
    p,q,h=x;P,Q,H=y
    return norm(p*H+P*h,q*H+Q*h,h*H)


def shift(j,k,r):
    # (j+k*c)/(sqrt(r)+1)
    return norm(r*(k-j),r*j-k,r*(r-1))


def extrema(r):
    # values Phi({j*c})=((2j-r+1)*sqrt(r)-2K_j)/2
    K=sum(fl(0,i,r,r) for i in range(-r,-0))
    vals={-1:(-2*K,-r-1,2)}
    Ks={-1:K}
    for j in range(r):
        K+=fl(0,j,r,r)-fl(0,j-r,r,r)
        vals[j]=(-2*K,2*j-r+1,2);Ks[j]=K
    low=[];high=[]
    for j in range(-1,r):
        t=(-r*fl(0,j,r,r),j,r)
        if j>=0 and cmp(t,(0,0,1),r)>0 and cmp(t,(0,1,r),r)<=0:low.append(j)
        if cmp(t,(r,-1,r),r)>=0:high.append(j)
    key=cmp_to_key(lambda j,k:cmp(vals[j],vals[k],r))
    h=max(low,key=key);k=min(high,key=key)
    h0=max(range(r),key=key);k0=min(range(r),key=key)
    L=shift(h,1-Ks[h],r);U=shift(k+1,-Ks[k],r)
    L0=shift(h0,1-Ks[h0],r);U0=shift(k0+1,-Ks[k0],r)
    pos=(r,-1,r)
    if cmp(L,pos,r)<0:L=pos
    if cmp(L0,pos,r)<0:L0=pos
    assert cmp(L,U,r)<=0 and cmp(L0,U0,r)<=0
    assert cmp(L,L0,r)<=0 and cmp(U0,U,r)<0
    if r>=3:assert cmp(L,L0,r)<0
    return L,U,L0,U0


def a(n,d,r):
    p,q,h=d
    return fl(p*r,q*r+n*h,h*r,r)


def b(m,d,r):
    p,q,h=d
    return -fl(q*r,p-m*h,h,r)


def T(n,d,r):
    return a(sum(a(n-j,d,r) for j in range(r)),d,r)


def threshold(n,j,d,r):
    B=n
    for _ in range(j):B=b(B,d,r)
    if B<r:return T(r,d,r)>=B
    return T(B,d,r)>=B and (B==r or T(B-1,d,r)<B)


def main():
    accepted=excluded=square=0
    for r in range(2,81):
        s=isqrt(r)
        if s*s==r:
            C=(s-1)*(s+2)//2
            good=[h for h in range(s-1,s*s+2*s) if h+h//s==C]
            assert good==([] if s%2==0 else [(s*s-1)//2])
            for h in range(s-1,s*s+2*s):
                d=(h,0,s);mu=h-C+h//s
                for n in range(r,r+3*s):assert T(n,d,r)==n+mu;square+=1
            continue
        L,U,L0,U0=extrema(r)
        for d in (L,U,L0,U0):
            for j in (1,2,4):
                for m in range(1,151):
                    assert threshold(m,j,d,r),(r,d,j,m)
                    accepted+=1
        for d in (add(L,(-1,0,10)),add(U,(1,0,10))):
            # Lower shifts below the positivity cutoff are outside the source domain.
            if cmp(d,(r,-1,r),r)<0:continue
            for j in (1,2,4):
                assert any(not threshold(m,j,d,r) for m in range(1,5001)),(r,d,j)
                excluded+=1
    print('accepted endpoint threshold checks:',accepted)
    print('outside shift/iterate witnesses:',excluded)
    print('square constant-defect checks:',square)

if __name__=='__main__':main()
