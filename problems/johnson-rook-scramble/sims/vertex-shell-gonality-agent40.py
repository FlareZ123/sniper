#!/usr/bin/env python3
"""Exact arithmetic certificate for all ordinary nearest-neighbor Johnson graphs.
No external packing tables or numerical solver are required.
"""
from fractions import Fraction as F
from math import comb

def W(k,h):
    return max((k+1)*x+(h+1)*y+3*min(k-x-2*y,h-2*x-y)
               for y in range(k//2+1)
               for x in range(min(k-2*y,(h-y)//2)+1))

def coeff(k,h,s):
    t=F(W(k,h),2*k*h)
    best=None
    for j in range(2,k+1):
        c=j*j
        t=(c*t+F(j,h-j+1))/(c-1)
        M=comb(k,j)*comb(h,j)
        if M>s:
            q=t/(1-F(s,M))
            if best is None or q<best[0]: best=q,j
    return best

def small_bound(k,h):
    n=k+h;N=comb(n,k);d=k*h
    A=(N+n-1)//n;m=N-A
    return max(a for a in range(1,(m-1)//(n-2)+1)
               if n*a*(N-a)<=N*m and a*(d-a+1)<=m)

def main():
    H63=sum((F(1,i) for i in range(1,64)),F(0))
    assert 14**2>3*64+1
    assert F(3,64)+2*H63/65+F(14,126)<F(1,3)
    assert F(1,2)+F(1,24)+F(1,5)<F(3,4)
    for k,h in [(2,2),(2,3),(2,4)]: assert small_bound(k,h)==1
    assert small_bound(3,3)==2
    assert min(3,3,6//3)<6-2
    direct={(2,2),(2,3),(2,4),(3,3)}
    special={(3,4),(4,4),(4,5),(6,6)}
    cnt=0;worst=(F(0),0,0,0)
    for k in range(2,64):
        for h in range(k,6*k):
            if (k,h) in direct:continue
            s=F(small_bound(k,h)) if (k,h) in special else F(comb(k+h,k),k+h-2)
            result=coeff(k,h,s)
            assert result is not None and result[0]<1,(k,h,s,result)
            q,j=result;cnt+=1;worst=max(worst,(q,k,h,j))
            if (k,h) in special:print('small exception',k,h,'s',s,'coefficient',q,'shell',j)
    assert cnt==10071
    print('finite strip:',cnt,'strict rational shell checks plus',len(direct),'direct cases')
    print('maximum coefficient',worst[0],'at (k,h,j)',worst[1:])

if __name__=='__main__':main()
