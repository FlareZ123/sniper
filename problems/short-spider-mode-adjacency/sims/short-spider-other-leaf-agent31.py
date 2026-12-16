#!/usr/bin/env python3
"""Exact finite certificate for positive-a length-two/three LR comparisons."""
from math import comb

def mul(A,B):
    p=[0]*(len(A)+len(B)-1)
    for i,a in enumerate(A):
        for j,b in enumerate(B): p[i+j]+=a*b
    return p

def at(p,i):return p[i] if 0<=i<len(p) else 0

def check():
    A=B=[1]; small=mid=0
    for c in range(1,576):
        A=mul(A,[1,3,2]);B=mul(B,[1,3,1])
        if c<12:
            V=[0]+B
            for i in range(2*c+3):
                for t in range(i+2):
                    n=i-t
                    ft=sum(comb(t,r)*comb(t-r,s)*(
                        at(A,n+s)*at(A,n+r)-at(A,n+s+1)*at(A,n+r-1))
                        for r in range(t+1) for s in range(t-r+1))
                    lt=(3*at(A,n)*at(V,i)-2*at(A,n+1)*at(V,i-1)
                        -at(A,n-1)*at(V,i+1)+2*at(A,n-1)*at(V,i)
                        -2*at(A,n)*at(V,i-1))
                    dv=2*(at(V,i)**2-at(V,i-1)*at(V,i+1)) if t==0 else 0
                    assert ft+lt+dv>=0,(c,i,t)
                    small+=1
        else:
            for i in range(2,2*c+1):
                a0,a1,a2,a3=(at(A,j) for j in range(i-2,i+2))
                b0,b1,b2=(B[j] for j in range(i-2,i+1))
                d=b0*a1-b1*a0
                L0=a1*(a2+3*b1)-2*(a2+a1)*b0
                assert 2*b0<=a1 and d>=0,(c,i,'q')
                assert (a2*a2-a1*a3)*a1>=2*d*(a3+a2),(c,i,'curvature')
                assert L0>=0 and L0+a0*(2*b1-b2-a3)>=0,(c,i,'boundary')
                mid+=1
    print('binomial determinant coefficients (c=1..11):',small)
    print('integer sufficient-condition rows (c=12..575):',mid)
if __name__=='__main__':check()
