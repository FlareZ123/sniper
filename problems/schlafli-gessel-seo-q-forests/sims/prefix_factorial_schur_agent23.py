#!/usr/bin/env python3
"""Exact consecutive-deficit certificate: factorial Schur basis + staircase."""
from collections import defaultdict
from functools import lru_cache
from math import comb,factorial,prod,isqrt
from fractions import Fraction
import sys,time

from prefix_bottom_window_agent23 import add,mul,gauss_poly

@lru_cache(None)
def numerator(t,trim=0):
    z={}
    for k in range(t+1):
        a={(q+k,m,x):v for (q,m,x),v in gauss_poly(t,k,2).items()}
        for i in range(1,k+1):
            a=mul(a,{(0,1,0):1,(i,0,0):1})
            a=mul(a,{(0,1,0):1,(i-1,0,1):-1})
        for i in range(1,t-k+1):
            a=mul(a,{(0,0,0):1,(i,0,0):1})
            a=mul(a,{(i,2,0):1,(0,0,0):-1})
        z=add(z,a,(-1)**k)
    for i in range(1,t-trim+1): z=mul(z,{(i,1,0):1,(0,0,1):-1})
    return z

def packed_rows(ts,trim):
    m=len(ts);S=sum(ts);Ns=[numerator(t,trim) for t in ts]
    norm=factorial(m)*prod(sum(map(abs,N.values())) for N in Ns)*2**(5*S)
    w=norm.bit_length()+8
    rows=[]
    for t,N in zip(ts,Ns):
        maxx=max(x for q,a,x in N);maxm=max(a for q,a,x in N)
        coeff=defaultdict(int)
        for (q,a,x),v in N.items(): coeff[a,x]+=v<<(w*(q+(ts[0]-t)*a))
        row={}
        for a in range(maxm+1):
            p=[coeff[a,x] for x in range(maxx+1)]
            for k in range(maxx+1):
                knot=k+1
                for j in range(len(p)-2,-1,-1):p[j]+=p[j+1]<<(w*knot)
                if p[0]:row[a,k]=p[0]
                p=p[1:]
        rows.append(row)
    return w,rows

def coeff_minors(ts,trim):
    w,rows=packed_rows(ts,trim)
    dp={((),0):1}
    for row in rows:
        nxt=defaultdict(int)
        for (ds,e),a in dp.items():
            for (f,d),b in row.items():
                if d in ds:continue
                sign=(-1)**sum(x>d for x in ds)
                nxt[tuple(sorted(ds+(d,))),e+f]+=sign*a*b
        dp={k:v for k,v in nxt.items() if v}
    return w,dp

def digits(v,w):
    B=1<<w;mask=B-1;a=[]
    while v:
        x=v&mask
        if x>=B//2:x-=B
        a.append(x);v=(v-x)>>w
    return a

def symbolic(ts,trim,cap,hmin):
    w,dp=coeff_minors(ts,trim);m=len(ts);c=m*(m-1)//2
    groups=defaultdict(dict)
    for (ds,e),v in dp.items():groups[ds][e]=v<<(w*hmin*e)
    lo=10**9;hi=0;count=steps=0;fail=[]
    for ds,cs in sorted(groups.items()):
        deg=sum(ds)-c;v=[cs.get(i,0) for i in range(max(cs)+1)]
        for k in range(len(v)):
            knot=min(k,cap)
            for j in range(len(v)-2,-1,-1):v[j]+=v[j+1]<<(w*knot)
            a=digits(v[0],w);v=v[1:]
            if not a:continue
            count+=1;L=0
            while min(a)<0:
                y=sum(a);steps+=1
                if y<0:
                    fail.append((ds,k,L,y));break
                if y:lo=min(lo,deg+k+L);hi=max(hi,deg+k+L)
                for i in range(len(a)-2,-1,-1):a[i]+=a[i+1]
                a=a[1:];L+=1
            else:
                if max(a)>0:lo=min(lo,deg+k+L);hi=max(hi,deg+k+L)
    return dict(minors=len(groups),groups=count,steps=steps,lo=lo,hi=hi,K=hi-1,fail=fail)

def gauss_eval(n,q,mask):
    g=[[1]]; powers=[1]
    for i in range(1,n+1):
        powers.append(powers[-1]*q&mask)
        g.append([1]+[(g[i-1][j-1]+powers[j]*g[i-1][j])&mask for j in range(1,i)]+[1])
    return g

def cutoff(ts,K):
    assert all(t-u==1 for t,u in zip(ts,ts[1:]))
    S2=sum(t*t for t in ts); w=max(0,K-2)
    V=Fraction(sum((2*a)**2-1 for t in ts for a in range(1,t+1)),12)
    R=max(Fraction(1),Fraction(ts[0],3))
    z=max(1,isqrt((V*w).numerator//(V*w).denominator))
    while z*z<V*w:z+=1
    target=w*(1+R)+2*z
    N=2*ts[0]+1
    while sum(comb(N-t,2) for t in ts)-Fraction(S2,2)<target:N+=1
    return N,V,R,z,target

def finite(ts,K,N):
    m=len(ts); checked=0; byn={}
    for n in range(ts[0]+1,N):
        hs=[n-t for t in ts];cut=m*n*n if n<2*ts[0]+1 else K-1;D=m*n*n
        M=max(comb(h-1,j-1)*comb(n+j,h+j) for h in hs for j in range(1,h+1))
        w=(factorial(m)*M**m*comb(D,min(cut,D//2))).bit_length()+2
        mask=(1<<(w*(cut+1)))-1;q=1+(1<<w);high=((mask//((1<<w)-1))<<(w-1))
        g=gauss_eval(2*n,q,mask);g2=gauss_eval(2*n,q*q&mask,mask);rows=[]
        for h,t in zip(hs,ts):
            row={}
            for j in range(1,h+1):
                v=sum(g[j+e][e]*pow(q,(j+1)*(t-e),mask+1)*g[n-1-e][j-1]*g2[n-e-j][t-e] for e in range(t+1))&mask
                row[j]=v*pow(q,h*h-j*(h-j)-j*(j+1)//2,mask+1)&mask
            rows.append(row)
        dp={():1}
        for row in rows:
            nd={}
            for ds,v in dp.items():
                for j,u in row.items():
                    if j in ds:continue
                    ds2=tuple(sorted(ds+(j,)));nd[ds2]=(nd.get(ds2,0)+(-1)**sum(x>j for x in ds)*v*u)&mask
            dp=nd
        for ds,v in dp.items():
            assert not v&high,(ts,n,ds)
        byn[n]=len(dp);checked+=len(dp)
    return checked,byn

if __name__=='__main__':
    args=sys.argv[1:] or ["4,3,2,1","4,3,2,1,0","5,4,3,2,1,0","5,4,3,2,1","5,4,3,2","5,4,3"]
    for arg in args:
        ts=tuple(map(int,arg.split(',')))
        assert len(ts)>=2 and ts[-1]>=0 and all(t-u==1 for t,u in zip(ts,ts[1:]))
        st=time.monotonic();z=symbolic(ts,ts[-1],0,ts[0]+1)
        assert not z.pop('fail');assert z['lo']>=sum(ts)
        N,*params=cutoff(ts,z['K'])
        print(ts,z,'cutoff',N,params,'finite',finite(ts,z['K'],N),'seconds',time.monotonic()-st,flush=True)
