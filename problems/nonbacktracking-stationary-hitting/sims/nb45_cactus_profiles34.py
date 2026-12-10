"""Exact finite mixed 4/5 cactus profile certificate.
Python Fraction and downward-rounded int64 DP (NumPy); no floating point.
Depends on nb45_virtual_rank34.py, blob 3bd69d3552ef17541b083dda6c214ddce156f3ec.
"""
from nb45_virtual_rank34 import *
from math import ceil, floor
from functools import lru_cache
import numpy as np

SCALE=10**9
A=tuple(sum(w*chord(*sp[:2])[0][i] for w,sp in zip((THETA,1-THETA),SPECS)) for i in range(3))
CS=tuple(sum(w*(sp[1]-chord(*sp[:2])[0][i]*(ELL[i]+1)-2*R[i]/(9*sp[0])) for w,sp in zip((THETA,1-THETA),SPECS)) for i in range(3))
assert min(A)>0 and min(CS)>=0
assert ELL[1]<=(ELL[0]+ELL[2])/2
assert C==F(30170718182669,53878151250000) and K==-F(2668025199929,35918767500000)
assert ECROSS<=0 and EDIFF>=0
oldrank=rank

@lru_cache(None)
def rank2(j,u,b,s):
    d=b+2*s; M=(j*(j-1)-4*j-u+d)//2; B=b+s
    r=max(0,ceil(F(u,2)+1-B),ceil(F(u,2)+3-2*B))
    if j>=2:
        if all(max(a*(j-a)-M,a*(5-a)+max(0,u-(j-a))-d)>=4 for a in range(2,j//2+1)):
            r=max(r,j-1-b-s)
        if j-1-M>=4:r=j-1
    return max(r,ceil(oldrank(j,u,d)-b),0)

@lru_cache(None)
def leafrank(j,u,b,s):
    if j<2:return 0
    opts=[]
    for a in range(1,min(6,j-1)+1):
        for h in range(max(0,u-(j-a)),min(a,u)+1):
            for c in range(b+1):
                if (h-c)%2!=1:continue
                v=max(0,(a*(5-a)+h-c-3+1)//2)
                if v<=s:opts.append((a,h,c,v))
    # A leaf of size >=7 alone contributes >=6 to the rank reserve.
    best=6 if j>=8 else j-1
    for a,h,c,v in opts:
        for aa,hh,cc,vv in opts:
            if a+aa>j or h+hh>u or a+aa-h-hh>j-u or c+cc>b or v+vv>s:continue
            best=min(best,a+aa-2)
    return min(j-1,best)

@lru_cache(None)
def rank(j,u,b,s):
    r=rank2(j,u,b,s)
    return max(r,leafrank(j,u,b,s)) if s==1 else r

def chord_slack(j,u,b,s):
    if s!=1 or j<2:return F(0)
    m=(4*j+u-b-2)//2
    l=min(j-1,3*((j+b+4)//5)-1)
    if l<1:return F(0)
    h=F(6*l,6*l+5)
    rp=min(F(3*m,20),F(3,5)*l); vmax=rp/(1+rp)
    sell=F(4,5)*(j-u)+F(11,14)*u-F(11,70)*(b+2)
    return max(F(0),F(j-1)-vmax-sell)*min(a*(1-h)+c for a,c in zip(A,CS))

def raw_penalty(j,u,b,s):
    return -(AQ*j+AT*u+AN+AD*(b+2*s)+ALOW*int(j==1 and u==0)+AR*rank(j,u,b,s))+chord_slack(j,u,b,s)

def gen(Q,Kmax):
    p={}
    for j in range(1,Q+1):
        for b in range(Kmax+1):
            for s in range(1,min((5*j-b)//2,Q-j)+1):
                d=b+2*s;best=None
                for u in range(d%2,j+1,2):
                    if not max(2,j*(5-j)+u)<=d<=4*j+u:continue
                    x=floor(raw_penalty(j,u,b,s)*SCALE)
                    if best is None or x<best:best=x
                if best is not None:p[j,b,s]=best
    return p

def stage1(Q=104,Kmax=6):
    p={}
    for j in range(1,Q+1):
        for b in range(Kmax+1):
            for typ in (0,1):
                best=None
                for s in ([1] if typ else range(2,min((5*j-b)//2,Q-j)+1)):
                    d=b+2*s
                    for u in range(d%2,j+1,2):
                        if not max(2,j*(5-j)+u)<=d<=4*j+u:continue
                        v=raw_penalty(j,u,b,s)-AR*b-NU*(6-d-d*int(j==1))+MU*int(j==1 and u==1)
                        x=floor(v*SCALE)
                        if best is None or x<best:best=x
                if best is not None:p[j,b,typ]=best
    INF=10**20; dp=[[[INF]*3 for _ in range(Kmax+1)] for _ in range(Q+1)];dp[0][0][0]=0
    for q in range(1,Q+1):
        for j in range(1,q+1):
            for b in range(Kmax+1):
                for typ in (0,1):
                    x=p.get((j,b,typ))
                    if x is None:continue
                    for k in range(b,Kmax+1):
                        for n in range(3):
                            if dp[q-j][k-b][n]==INF:continue
                            nn=min(2,n+typ)
                            dp[q][k][nn]=min(dp[q][k][nn],dp[q-j][k-b][n]+x)
    residual=[]
    for k in range(1,Kmax+1):
        rem=[q for q in range(9,Q+1) if C+K*k-F(q,215)>=0 and C+K*k-F(dp[q][k][2],SCALE)>=0]
        print('stage 1 k',k,'count',len(rem),'max',max(rem,default=0),flush=True)
        residual.extend((q,k) for q in rem)
    return residual

def stage2(p,Q,Kmax,targets,lams=(0,5_000_000)):
    # g2=3-s-s*[j=1]; sum g2>=3. g1=2-s; sum g1>=2.
    # Smaller s dominates larger s at fixed j,b,leaf flag if its penalty is <=.
    opts=[]
    for j in range(1,Q+1):
        for b in range(Kmax+1):
            best=10**30
            for s in range(1,Q-j+1):
                if (j,b,s) not in p:continue
                x=p[j,b,s]
                if s==1 or x<best:
                    opts.append((j,b,s,x))
                    if s>1:best=x
    INF=np.int64(10**16);off=3*Q;mx=5*Q+1
    assert max(abs(x) for _,_,_,x in opts)*Q+max(lams)*3*Q<INF//2
    bestall={key:F(10) for key in targets}
    for lam in lams:
        dp=np.full((Q+1,Kmax+1,3,mx),INF,dtype=np.int64);dp[0,0,0,off]=0
        for q in range(1,Q+1):
            for j,b,s,x in opts:
                if j>q:continue
                shift=3-s-s*(j==1);g1=2-s;adj=x-lam*g1
                if shift>=0:src=slice(0,mx-shift);dst=slice(shift,mx)
                else:src=slice(-shift,mx);dst=slice(0,mx+shift)
                for n in range(3):
                    nn=min(2,n+(s==1));v=dp[q-j,:Kmax-b+1,n,src];old=dp[q,b:,nn,dst]
                    np.minimum(old,np.where(v<INF//2,v+adj,INF),out=old)
        for q,k in bestall:
            m=int(dp[q,k,2,off+3:].min())+2*lam
            upper=C0+(K0+AR)*k-F(m,SCALE)
            if upper<bestall[q,k]:bestall[q,k]=upper
    return bestall

if __name__=='__main__':
    rem1=stage1();assert len(rem1)==149
    assert max(q for q,k in rem1)==74 and max(k for q,k in rem1)==4
    p=gen(74,4);print('stage 2 profile count',len(p),flush=True)
    best=stage2(p,74,4,rem1)
    rem2=[(q,k) for q,k in rem1 if best[q,k]>=0]
    for k in range(1,5):
        print('stage 2 k',k,[q for q,kk in rem2 if kk==k],flush=True)
    assert len(rem2)==72
    assert set(rem2)=={(q,k) for k,lo,hi in [(1,10,48),(2,9,33),(3,9,16)] for q in range(lo,hi+1)}
    print('PASS: 336 -> 149 -> 72 residual order/port pairs',flush=True)
