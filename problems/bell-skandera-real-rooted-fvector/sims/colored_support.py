"""Exact affine supports of the Frankl--Furedi--Kalai operator."""
from math import comb
from functools import lru_cache
from fractions import Fraction as F

@lru_cache(maxsize=500000)
def tur(n,j,r):
    if j<0 or j>r or j>n:return 0
    if j==0:return 1
    q,s=divmod(n,r)
    if q==0:return comb(s,j)
    if s==0:return comb(r,j)*q**j
    lo=max(0,j-r+s);hi=min(j,s)
    v=comb(s,lo)*comb(r-s,j-lo)*(q+1)**lo*q**(j-lo)
    ans=v
    for z in range(lo,hi):
        num=v*(s-z)*(j-z)*(q+1)
        den=(z+1)*(r-s-j+z+1)*q
        assert num%den==0
        v=num//den;ans+=v
    return ans

def ffk(a,i,d):
    b=0
    while a:
        lo=i;hi=max(i+1,2*i)
        while tur(hi,i,d)<=a:hi*=2
        while hi-lo>1:
            mid=(lo+hi)//2
            if tur(mid,i,d)<=a:lo=mid
            else:hi=mid
        a-=tur(lo,i,d);b+=tur(lo,i+1,d)
        i-=1;d-=1
    return b

@lru_cache(maxsize=500000)
def slope(v,j,r):
    n=v-v//r
    return F(tur(n,j,r-1),tur(n,j-1,r-1))

@lru_cache(maxsize=50000)
def caps(d,i,n):
    x=[0]*(i+1);x[i]=n;k=d-i
    for j in range(i,1,-1):x[j-1]=x[j]-x[j]//(k+j)-1
    return tuple(x)

def vertex(d,i,n,t):
    """Rightmost minimizer of K(a)-t*a, and the next possible slope."""
    assert 2<=i<d and n>=d and t>=0
    a=tur(n,i,d);b=tur(n,i+1,d);nxt=None;k=d-i;cap=caps(d,i,n)
    last=n
    digits=[0]*(i+1);digits[i]=n
    for j in range(1,i):
        r=k+j;l=j-1;u=cap[j]
        while l<u:
            mid=(l+u+1)//2
            if slope(mid-1,j,r)<=t:l=mid
            else:u=mid-1
        digits[j]=l
        a+=tur(l,j,r);b+=tur(l,j+1,r)
        if l<cap[j]:
            v=slope(l,j,r)
            if nxt is None or v<nxt:nxt=v
    for j in range(i,1,-1):
        assert digits[j-1]<digits[j]-digits[j]//(k+j)
    return a,b,nxt

def support(d,i,n,x):
    """Return (a0,b0,t): b0+t*(a-a0) is exact lower hull at x."""
    L=tur(n,i,d);K=tur(n,i+1,d)
    assert L<=x<tur(n+1,i,d)
    if x<=L+i-1:return L,K,F(0)
    low=F(0);high=F(n)
    al,bl,nxt=vertex(d,i,n,low)
    while True:
        assert nxt is not None
        an,bn,nn=vertex(d,i,n,nxt)
        if an>=x:return al,bl,nxt
        mid=(low+high)/2
        if mid<=nxt:low=nxt;al,bl,nxt=an,bn,nn
        else:
            am,bm,nm=vertex(d,i,n,mid)
            if am<x:low=mid;al,bl,nxt=am,bm,nm
            else:high=mid

def exhaustive_test():
    count=0;points=0
    for d in range(3,8):
        for i in range(2,d):
            for n in range(d,d+9):
                L=tur(n,i,d);H=tur(n+1,i,d)-1
                actual=[(a,ffk(a,i,d)) for a in range(L,H+1)]
                k=d-i;cp=caps(d,i,n)
                slopes={F(0)}|{slope(v,j,k+j) for j in range(1,i) for v in range(j-1,cp[j])}
                for t in slopes:
                    a,b,_=vertex(d,i,n,t)
                    assert (a,b) in actual
                    assert b-t*a==min(y-t*x for x,y in actual)
                    count+=1
                # The exact geometric lower hull from every actual point.
                hull=[]
                for a,b in actual:
                    while len(hull)>=2:
                        x,y=hull[-2];u,v=hull[-1]
                        if (v-y)*(a-u)<(b-v)*(u-x):break
                        hull.pop()
                    hull.append((a,b))
                h=0
                for a,b in actual:
                    while h+1<len(hull)-1 and hull[h+1][0]<a:h+=1
                    x,y=hull[h];u,v=hull[min(h+1,len(hull)-1)]
                    value=y if x==u else y+F(v-y,u-x)*(a-x)
                    a0,b0,t=support(d,i,n,a)
                    assert b0+t*(a-a0)==value
                    points+=1
    print('PASS supports',count,'hull points',points)

if __name__=='__main__':exhaustive_test()
