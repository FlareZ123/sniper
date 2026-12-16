#!/usr/bin/env python3
"""Integer upper count for sharp or strict dijoin directional asymmetry."""
from functools import lru_cache
from math import comb,factorial,prod
import sys,time

@lru_cache(None)
def ordered(m,k):
    if not 0<=k<=m:return 0
    return prod((1<<m)-(1<<i) for i in range(k))
@lru_cache(None)
def gauss(m,k):
    return ordered(m,k)//ordered(k,k) if 0<=k<=m else 0
@lru_cache(None)
def isotropic(m,k):
    if not 0<=k<=m:return 0
    return prod((1<<(2*m-i))-(1<<i) for i in range(k))//ordered(k,k)
@lru_cache(None)
def iso_deg(d,r,k):
    if not 0<=r<=d or (d-r)%2 or not 0<=k<=d:return 0
    m=(d-r)//2
    return sum((gauss(r,a)*isotropic(m,k-a))<<((k-a)*(r-a))
               for a in range(max(0,k-m),min(k,r)+1))
def iso_cap(d,r,k):
    if not 0<=k<=d or r<0:return 0
    r=min(d,r);r-=(d-r)&1
    return iso_deg(d,r,k) if r>=0 else 0

def graphs(n):
    return [1<<(i*(i+1)//2) for i in range(n+1)]

def all_lagrange(n):
    L=[1]
    for i in range(1,n+1):L.append(L[-1]*((1<<i)+1))
    return L

def high_table(n,L):
    C={0:1}; T=[L[n]]
    for i in range(n):
        E={}
        for w,c in C.items():
            cap=(1<<(2*n-w-1))+(1<<(n-1))-(1<<i)
            b0=(1<<w)-(1<<i)
            b1=min(cap,(1<<(n+1))-(1<<(w+1))) if w<n else 0
            for g,b in enumerate((b0,b1,cap)):
                if b and i+1<=w+g<=min(n,2*(i+1)):
                    E[w+g]=E.get(w+g,0)+c*b
        C=E;T.append(sum(c*L[n-w] for w,c in C.items()))
    return T

def good_count(n):
    a=[1]
    for m in range(n):
        b=[0]*(m+2)
        for k,c in enumerate(a):
            v=1<<(m-k)
            if k:b[k-1]+=2*c*((1<<m)-v)
            b[k]+=c*v;b[k+1]+=c*v
        a=b
    return a[0]-(1<<(n*(n-1)//2))

@lru_cache(None)
def high_bound(n,r):
    L=graphs(n);T=high_table(n,L)
    return min((T[j]//ordered(n-r,j) for j in range(1,n-r+1)),default=L[n])

@lru_cache(None)
def intersection_tail(n,d,R,t0):
    L=all_lagrange(n);E={}
    for t in range(min(n,(d+R)//2),t0-1,-1):
        E[t]=iso_deg(d,R,t)*L[n-t]-sum(gauss(j,t)*v for j,v in E.items())
        assert E[t]>=0
    return sum(E.values())

def cycles_even(N):
    a={(0,0):1};b={(1,0):1}
    if N==0:return a
    for n in range(1,N):
        c={}
        for (k,e),v in b.items():c[k+1,e]=c.get((k+1,e),0)+v
        for (k,e),v in a.items():
            c[k+1,e+1]=c.get((k+1,e+1),0)+2*n*v
            if n>1:c[k,e]=c.get((k,e),0)+4*n*(n-1)*v
        a,b=b,c
    assert sum(b.values())==prod(range(1,2*N,2))
    return b

def count_by_rank(N,d,total):
    count=2*N
    for b in range(1,min(2*d,N)+1):count+=N*comb(N,b)*factorial(b-1)*(1<<b)
    return min(total,count*comb(N,d)*(1<<d))

def form_dp(d,R,Hrank=0):
    M=(d+R)//2; C=[{0:1}]
    for i in range(M):
        E={}
        for f,c in C[-1].items():
            z=d-f
            cap=min(1<<z,((1<<z)+(1<<M))//2)-(1<<i)
            L=min(z,M,d-Hrank+f);Ccap=min(z,R+f)
            b0=(1<<min(L,Ccap))-(1<<i)
            b1=min(cap,((1<<Ccap)-(1<<i))+2*((1<<L)-(1<<i)))
            for g,b in enumerate((min(cap,b0),b1,cap)):
                ff=f+g
                if b>0 and max(0,i+1-R)<=ff<=min(2*(i+1),d-i-1):
                    E[ff]=E.get(ff,0)+c*b
        C.append(E)
    return C

def radical_bound(n,d,g,L,R,Hrank=0):
    C=form_dp(d,R,Hrank);ans=0
    for t in range((d-g+2)//2,min(n,d,(d+R)//2)+1):
        jmax=min(t,d-t-g+1)
        b=iso_cap(d,R,t)
        for j in range(1,max(0,jmax)+1):
            k=t-j
            v=sum(c*iso_cap(d-f-j,R+f-j,k) for f,c in C[j].items() if d-f-j>=k)
            b=min(b,v//ordered(jmax,j))
        ans+=b*L[n-t]
    return ans

def bound(n,g,verbose=False):
    assert n>=4 and g in (1,2)
    N=2*n;L=graphs(n);T=high_table(n,L);den=good_count(n)
    total=factorial(N)*(1<<N);ce=cycles_even(N)
    B=0;peak=(0,0);calls=0
    for d in range(2,N+1):
        r=N-d+g-1;t=(d-g+2)//2;R=min(d,N-d)
        lo=iso_cap(d,R,t)*L[n-t]
        hi=min((T[j]//ordered(n-r,j) for j in range(1,n-r+1)),default=L[n])
        baseline=count_by_rank(N,d,total)*min(L[n],lo,hi)
        counts={}
        for c in range(max(1,N-d),min(N,N-d+2)+1):
            for e in range(c+1):
                m=ce.get((c,e),0)
                if not m:continue
                R0=min(R,d-N+c+e+2);R0-=(d-R0)&1
                if R0<0:continue
                j=N-c
                if d-j<2:
                    if c-e>2:continue
                    w=j+1
                else:w=2*N
                hr=max(0,d-n+(c-e)//2-1)
                counts[R0,hr]=counts.get((R0,hr),0)+w*m
        s=0
        for (R0,hr),c0 in counts.items():
            z=(N-d-g+2)//2
            v=min(L[n],hi,iso_cap(d,R0,t)*L[n-t])
            if d>n and z>=0:
                v=min(v,iso_cap(N-d,R0,z)*high_bound(n-z,r))
            if c0*v>den>>30:
                v=min(v,max(intersection_tail(n,d,a,t) for a in range(d%2,R0+1,2)))
            # Skipping a refinement never decreases the upper bound.
            if c0*v>den>>30 and baseline>den>>25:
                v=min(v,radical_bound(n,d,g,L,R0,hr));calls+=1
            s+=c0*v
        term=min(baseline,s);B+=term;peak=max(peak,(term,d))
    if verbose:print(n,g,'bits',B.bit_length(),den.bit_length(),'success',B<den,'peak rank',peak[1],'refinements',calls,flush=True)
    return B,den

if __name__=='__main__':
    for spec in sys.argv[1:] or ['55,2','53,1']:
        n,g=map(int,spec.split(','));start=time.time();B,den=bound(n,g,True)
        if (n,g)==(55,2):assert B<den and (B.bit_length(),den.bit_length())==(1539,1539)
        if (n,g)==(53,1):assert B<den and (B.bit_length(),den.bit_length())==(1426,1430)
        print('elapsed',time.time()-start,flush=True)
        for f in [ordered,gauss,isotropic,iso_deg,high_bound,intersection_tail]:f.cache_clear()
