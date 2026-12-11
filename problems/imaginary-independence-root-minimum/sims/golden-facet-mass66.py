"""Read exact signed-digit profiles from the C++ carry enumerator on stdin."""
from math import comb
from collections import Counter
import sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def shadow(x,k):
    if k==1:return int(x>0)
    y=0
    for j in range(k,0,-1):
        if not x:break
        a=j
        while C(a+1,j)<=x:a+=1
        x-=C(a,j);y+=C(a,j-1)
    assert x==0
    return y

def reason(n,A,B,r,c):
    if c[r]<1 or c[r-1]<-C(c[r],2):return 'top'
    a=[sum(c[j]*C(j,i) for j in range(i,r+1)) for i in range(r+1)]
    assert a[0]==1 and a[1]==n
    if any(not C(r,i)<=v<=C(n,i) for i,v in enumerate(a)):return 'coefficient'
    if any(a[i-1]<shadow(a[i],i) for i in range(2,r+1)):return 'shadow'
    m=n-r
    if m:
        cross=max(0,a[2]-C(r,2)-C(m,2));q,s=divmod(cross,m)
        if q>r or q==r and s:return 'core convexity'
        if any(a[i]-C(r,i)<(m-s)*C(q,i-1)+s*C(q+1,i-1) for i in range(3,r+1)):return 'core convexity'
    elif a!=[C(n,i) for i in range(r+1)]:return 'complete'
    return 'survive'

if __name__=='__main__':
    K,L=map(int,sys.argv[1:]);stats=Counter(); survivors=[]
    for line in sys.stdin:
        n,A,B,r,*c=map(int,line.split())
        assert len(c)==r+1 and A-B==n and 1<=n<=L and r<=L
        assert A==sum(j*max(c[j],0) for j in range(1,r+1)) and A<=K*n
        assert B==sum(j*max(-c[j],0) for j in range(1,r+1))
        x=reason(n,A,B,r,c);stats[x]+=1
        if x=='survive':survivors.append((n,A,B,r,c))
    print(dict(stats));print('survivors:',len(survivors)); print(*sorted(survivors),sep='\n')
    expected={(5,35):{'top':1968,'coefficient':71,'shadow':6},
              (7,28):{'top':7520,'coefficient':303,'shadow':1,'core convexity':6}}
    if (K,L) in expected:assert stats==expected[K,L]
