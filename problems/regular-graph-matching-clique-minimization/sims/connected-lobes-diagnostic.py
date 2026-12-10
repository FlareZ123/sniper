#!/usr/bin/env python3
"""Independent truncated numerical diagnostic ONLY, not part of the proof."""
import numpy as np
import mpmath as mp
from math import comb,log,exp,fsum
mp.mp.dps=50
def ratios(d,z):
    q=[mp.mpf(0),mp.mpf(1)]
    for n in range(2,d+3):q.append(1/(1+(n-1)*z*q[-1]))
    return q
def croot(d):
    lo,hi=mp.mpf('.1'),mp.mpf(d)
    for i in range(90):
        mid=(lo+hi)/2;q=ratios(d,mid)
        if q[d-1]>q[d]:lo=mid
        else:hi=mid
    return (lo+hi)/2
def check(d,k,J=18):
    z=croot(d);q=ratios(d,z);r=q[d];N=d+2
    dp=np.zeros((4,J+1,J+1,J+1));dp[0,0,0,0]=1
    # Two forbidden matchings on the two paths and chosen interlobe edges.
    # Record their counts, normalized by d^(t+i+j).
    for v in range(k+2):
        nxt=np.zeros_like(dp)
        for mask in range(4):
            if mask==0 and 1<=v<=k:nxt[0,1:,:,:]+=dp[0,:-1,:,:]/d
            for out in range(4 if v<k+1 else 1):
                if out&mask:continue
                i=out&1;j=out>>1
                nxt[out,:,i:,j:]+=dp[mask,:,:J+1-i,:J+1-j]/d**(i+j)
        dp=nxt
    A=dp[0];m=(N-k-2)//2
    B=[comb(m,j)/d**j for j in range(min(m,J)+1)]
    for axis in (1,2):
        C=np.zeros_like(A)
        for j,b in enumerate(B):
            a=[slice(None)]*3;c=a.copy();a[axis]=slice(j,None);c[axis]=slice(0,J+1-j)
            C[tuple(a)]+=A[tuple(c)]*b
        A=C
    rr=[1.]
    for i in range(1,3*J+1):rr.append(rr[-1]*float(q[N-i+1]/r) if N-i+1>0 else 0)
    S=float(d*z*r*r);terms=[]
    for t in range(J+1):
        for i in range(J+1):
            for j in range(J+1):
                terms.append((-1)**(i+j)*A[t,i,j]*S**(t+i+j)*rr[t+2*i]*rr[t+2*j])
    ZZ=fsum(terms)
    diff=(mp.log(ZZ)/2-mp.log(q[N])+sum(mp.log(q[i])for i in range(1,N))/(N-1))/N
    a=k/d;lim=(log(2)-1)/2+a/4+(1-exp(-2*a))/8
    print(d,k,float(diff*d*d),lim,flush=True)
if __name__=='__main__':
    for d in [101,501,1001,5001,10001]:
        check(d,(d//3)|1)
