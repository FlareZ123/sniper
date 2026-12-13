#!/usr/bin/env python3
"""Independent exact binomial-product enumeration, no logarithmic derivatives."""
from math import comb

def counts(N,m):
    f=[1]+[0]*N; t=[0]*(N+1)
    p=[[0]*(min(m,n)+1) for n in range(N+1)]; p[0][0]=1
    for k in range(1,N+1):
        t[k]=sum(p[k-1])
        c=[0]+[comb(t[k]+j-1,j) for j in range(1,N//k+1)]
        for n in range(N,k-1,-1):
            f[n]+=sum(c[j]*f[n-j*k] for j in range(1,n//k+1))
        c=[0]+[comb(f[k]+j-1,j) for j in range(1,min(m,N//k)+1)]
        for n in range(N,k-1,-1):
            row=p[n]
            for j in range(1,min(m,n//k)+1):
                prev=p[n-j*k]; cj=c[j]
                for r in range(min(len(prev),len(row)-j)):
                    row[r+j]+=cj*prev[r]
    return f,t

def main(N=128,lo=3,hi=None):
    checks=0;worst=None;minrat=None;equal=[]
    # At size N the cap >= N-1 stabilizes.
    for m in range(lo,N if hi is None else hi):
        f,t=counts(N,m)
        assert f[:4]==[1,1,2,5]
        if m==3: assert t[11]-2*f[10]==-5
        for n in range(1,N+1):
            assert t[n]<3*f[n-1]
        for n in range(12,N+1):
            gap=t[n]-2*f[n-1]
            assert gap>0,(m,n,gap)
            assert 61403*gap>=1192*f[n-1],(m,n,gap,f[n-1])
            if 61403*gap==1192*f[n-1]:equal.append((m,n))
            if worst is None or gap<worst[0]:worst=gap,m,n
            if minrat is None or gap*minrat[1]<minrat[0]*f[n-1]:minrat=gap,f[n-1],m,n
            checks+=1
    if (N,lo,hi)==(128,3,None):
        assert checks==14625 and worst==(1192,3,12) and minrat==(1192,61403,3,12) and equal==[(3,12)]
    print('PASS',checks,'minimum gap',worst,'minimum relative gap',minrat,'equalities',equal)
if __name__=='__main__':
    import sys
    main(*map(int,sys.argv[1:]))
