#!/usr/bin/env python3
"""Exact certificate for the b=5 cells at n=32,34; no numerical LP."""
from fractions import Fraction as Q
from b5_mixture_certificate import H,dense,star,joint,mixture

def excluded_reference(n):
    M=n-2;d=6;p=M-d-1;A=3*(n-1)//5
    if n==34:
        W=[(Q(768,1000),(1,5,7,0,0)),(Q(232,1000),(0,6,7,0,0))]
    elif n==32:
        W=[(Q(744,1000),(1,5,6,0,0)),(Q(256,1000),(0,6,7,0,1))]
    else: raise ValueError(n)
    assert sum(w for w,_ in W)==1
    def cost(g,h,j,v):
        r,s,x,y,u=v;k=r+s if g==0 else x+y;m=d if g==0 else p
        assert r+x+u>0 and s+y>0 and r+s<=d and x+y<=p
        if k==m:return Q(1)
        T=d-(g==0);X=p-(g==1)
        R=H(T,r,h)*H(X,x,j);B=H(T,s,h)*H(X,y,j)
        Z=H(T,r+s,h)*H(X,x+y,j)
        if g==0 and u:R=Z=0
        return Q(k,m)+Q(m-k,m)*(R+B-Z)
    maxima=[]
    for g in range(2):
        maxima.append(max(sum(w*cost(g,h,j,v) for w,v in W)
            for h in range(1,d-(g==0)+1)
            for j in range(max(0,d-h-(g==0)),p-(g==1)+1)))
    U=sum(w*(1 if u else int(not(r and s))) for w,(r,s,x,y,u) in W)
    val=2+d*maxima[0]+p*maxima[1]+U
    assert val<A+1,(n,val,A)
    return val

def verify(n):
    A=3*(n-1)//5
    for e,w in ((0,0),(2,3)):
        M=n-e
        for d in range(2,M):
            if dense(M,e,w,d,A) or star(M,e,d,A) or joint(M,e,w,d,A) or mixture(n,e,d,A,w):continue
            assert e==2 and d in (5,6),(n,e,d)
            if d==5:
                assert (M-d)%2==1 and e+M-(M-d+3)//2<=A
            else:
                print(n,e,d,excluded_reference(n))
    print("PASS b=5",n)
if __name__=="__main__":
    for n in (32,34):verify(n)
