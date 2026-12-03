#!/usr/bin/env python3
"""Exact integer lower bound for signed tail transport with normalized O-sequence carry."""
from random import Random

def hull(lines,cap):
    z={}
    for m,b in lines:z[m]=max(z.get(m,b),b)
    H=[]
    for m,b in sorted(z.items()):
        while len(H)>=2:
            p,a=H[-2];q,c=H[-1]
            if (a-c)*(m-q)>=(c-b)*(q-p):H.pop()
            else:break
        H.append((m,b))
    while len(H)>1 and H[1][1]>=H[0][1]:H.pop(0)
    while len(H)>1 and H[-1][0]*cap+H[-1][1]<=H[-2][0]*cap+H[-2][1]:H.pop()
    return H

def bound(c,U,A,f,r=5):
    """D_j=c_j+A_(j-1)-A_j in [0,U_j], A_j<=A[j], A_j/B_j nonincreasing, terminal 0."""
    H=[(0,0)];prev=0;peak=1
    for j,(cj,uj,aj,fj) in enumerate(zip(c,U,A,f)):
        out=[];H2=H[:]
        for (m,b),(n,d) in zip(H,H[1:]):
            if m < -fj < n:
                H2.append((-fj, (b*(n+fj)+d*(-m-fj))//(n-m)));break
        for m,b in H2:
            s=m+fj;base=b+fj*cj
            if s>=0:
                out.append((-fj,base))
                out.append((m,base-s*cj))
                if j:out.append((s*j//(j+r-1)-fj,base))
            else:
                out.append((-fj,base+s*prev))
                out.append((m,base+s*(uj-cj)))
        H=hull(out,aj);prev=aj;peak=max(peak,len(H))
    return max(b for m,b in H),peak

def literal(c,U,A,f,r=5):
    dp={0:0}
    for j,(cj,uj,aj,fj) in enumerate(zip(c,U,A,f)):
        nd={}
        for old,v in dp.items():
            for x in range(min(old+cj,uj)+1):
                y=old+cj-x
                if y<=aj and (not j or j*y<=(j+r-1)*old):nd[y]=min(nd.get(y,float('inf')),v+fj*x)
        dp=nd
    return dp.get(0)

def slope_flow(c,U,A,f):
    """Exact minimum without normalized carry-ratio constraint."""
    assert len(c)==len(U)==len(A)==len(f) and A[-1]==0
    lo=hi=val=0;slopes=[]
    for cj,uj,aj,fj in zip(c,U,A,f):
        lo+=cj-uj;hi+=cj;val+=fj*uj
        if uj:slopes.append((-fj,uj));slopes.sort()
        if hi<0 or lo>aj:return None
        trim=max(0,-lo)
        while trim:
            s,k=slopes[0];v=min(k,trim);val+=v*s;trim-=v;k-=v
            if k:slopes[0]=(s,k)
            else:slopes.pop(0)
        lo=max(0,lo);trim=max(0,hi-aj)
        while trim:
            s,k=slopes[-1];v=min(k,trim);trim-=v;k-=v
            if k:slopes[-1]=(s,k)
            else:slopes.pop()
        hi=min(hi,aj);assert hi>=lo and sum(k for s,k in slopes)==hi-lo
    assert lo==hi==0 and not slopes
    return val

if __name__=='__main__':
    rng=Random(360126);nfeas=0;gap=0;maxpeak=0
    for i in range(100000):
        n=rng.randrange(1,10);c=[rng.randrange(10) for _ in range(n)];U=[rng.randrange(20) for _ in range(n)];A=[rng.randrange(20) for _ in range(n-1)]+[0];f=[rng.randrange(-100,101) for _ in range(n)]
        b,p=bound(c,U,A,f);l=literal(c,U,A,f)
        if l is not None:assert b<=l,(c,U,A,f,b,l);nfeas+=1;gap+=l-b
        maxpeak=max(maxpeak,p)
    print('100000 exact integer dual-chain tests: PASS;',nfeas,'feasible; mean integral gap',gap/nfeas,'max envelope lines',maxpeak)
