#!/usr/bin/env python3
from itertools import product
from functools import lru_cache
from math import isqrt
from collections import Counter
from pathlib import Path
import subprocess,tempfile
from Exponent16Complete53 import F,cap,layers,noextra_dp

def types(k,logmax):
    # rank vector r_0 >= ... >= r_(k-1)>=1, sum=log2(M)
    def go(t,last,left):
        if t==k:
            yield ();return
        for x in range(1,min(last,left-(k-t-1))+1):
            for xs in go(t+1,x,left-x):yield (x,)+xs
    yield from go(0,logmax,logmax)

def rows(k,cutoff):
    for r in types(k,(2*F(cutoff)).bit_length()-1):
        M=1<<sum(r);h=1<<r[0]
        if M<128 or M>2*F(cutoff):continue
        for m in range(max(1,isqrt(4*(M-M//h)-1)),min(cutoff-1,isqrt(4*M-5))+1):
            if F(m)>M-M//h and F(m-1)<M and m<=M-h:yield r,m,M

def profiles(r,m,M):
    k=len(r);h=1<<r[0];D=M-min(F(m),M)+1
    if m<=M//h-1:yield (0,)*(k+1),0
    if 2*m-3-4*D<0:return
    v=isqrt(2*m-3-4*D);v-=((v-m)&1)
    if v<0:return
    p=(m-v)//2
    for t in (1,2):
        if m>(1<<t)*(M//h-1) or t==2 and 12*D>2*m+1:continue
        for ds in product(*(range(min(t,r[j]-(r[j+1] if j+1<k else 0))+1) for j in range(k))):
            if sum(ds)!=t:continue
            f=tuple(sum(ds[j:]) for j in range(k))+(0,)
            j=max(i for i in range(k) if ds[i]);D0=sum((1<<i)*x for i,x in enumerate(r))-(1<<j);dq=r[0]-(j==0)
            if 2*p<=D0+dq:yield f,p

def extraction(x,cost,r0,ret=False):
    r,m,M,f,p=x;k=len(r);h=1<<r[0];e=1<<f[0]
    if cost>m:return False
    fac=[j+1 for j in range(k-1,-1,-1) for _ in range(r[j]-(r[j+1] if j+1<k else 0))]
    rem=[]
    for j in range(r0,M.bit_length()-1):
        N=1<<j;q=M//N;u=0;s=0
        while s<j:s+=fac[u];u+=1
        kn=1<<max(r0,u,j-(M//h).bit_length()+1)
        L=min(N,e*N//kn);maxa=min(cap(M,m,q.bit_length()-1),e*(N//kn-1))
        # Monotone ranges: occupancy a0 small for small N, few large-N rows.
        # Exact rectangle bound: z decreases and B increases in a0.
        todo=[(0,maxa)] if maxa>=0 else []
        while todo:
            lo,hi=todo.pop()
            c0=max(0,m-cost-hi);z=max(layers(c0,L),c0+1)
            if z>=q:continue
            B=max(F(lo),N-N//kn)
            if N*z+(q-z)*B>=min(F(m),M):continue
            if lo==hi:
                if not ret:return False
                rem.append((N,lo,L,z,B));continue
            mid=(lo+hi)//2;todo.append((mid+1,hi));todo.append((lo,mid))
    return rem if ret else True

def short_cost(r,m,M,j):
    """Collision-free projected repeated-difference pigeonhole."""
    Q=M//(1<<r[0]);H=1<<sum(r[1:j+1]);L=Q//H;n,s=divmod(m,L)
    lower=(L-s)*n*(n-1)//2+s*n*(n+1)//2
    upper=(1<<r[1])-1;old=1<<r[1]
    for i in range(2,j+1):
        cur=1<<sum(r[1:i+1]);upper+=((1<<i)-1)*(cur-old);old=cur
    return (1<<(j+1)) if lower>upper else None


def run(k,cutoff):
    count=Counter();bad=[];nrows=0
    for r,m,M in rows(k,cutoff):
        nrows+=1
        for f,p in profiles(r,m,M):
            x=(r,m,M,f,p);rank=f[0];e=1<<rank;Q=M//(1<<r[0]);QK=1<<r[1]
            count['profiles']+=1
            if not rank:
                closed=False
                for j in range(1,k):
                    cost=short_cost(r,m,M,j)
                    if cost is not None and extraction(x,cost,1):count['short'+str(j)]+=1;closed=True;break
                if closed:continue
                # BGGH Theorem 1.2(i), valid antisymmetric subset.
                ell=2
                while ell*(ell-1)//2+3<=Q:ell+=1
                if ell<=m//2 and extraction(x,ell,1):count['antisymmetric']+=1;continue
                # Plain minimality also guarantees a collision if F(ell)>Q.
                ell=isqrt(4*Q-1)
                if F(ell)<=Q:ell+=1
                if ell<m and extraction(x,ell,1):count['general']+=1;continue
            else:
                if r[1]<=3 and m>noextra_dp(e,r[1],f[1],Q//QK,m-2*p) and p>4+2*(rank-1) and extraction(x,4+2*rank,rank+1):count['paired extraction']+=1;continue
            bad.append(x)
    print('k',k,'rows',nrows,'counts',count,'bad',len(bad),flush=True)
    print('bad types',Counter((x[0],x[3][0]) for x in bad),flush=True)
    for x in bad:print(x,flush=True)
    return bad


def cutoff32():
    D=10**6
    assert 2*707107**2>D**2
    for u,v in [(923880,707107),(980786,923880),(995185,980786)]:
        assert 2*u*u>D*(D+v)
    assert 995185<995200
    assert 980786*10000**4<10**6*9952**4
    for m in range(4500,4505):
        z=4*m//5
        assert (m+2)**2*9952**z<2*10000**z
    assert 4507**2*9952**4<4502**2*10000**4


def census_args(x):
    r,m,M,E,p=x;k=len(r)
    dims=[1<<(j+1) for j in range(k-1,-1,-1) for _ in range(r[j]-(r[j+1] if j+1<k else 0))]
    eg=[];t=0;height=-1;left=[E[j]-E[j+1] for j in range(k)];s=1
    for n in dims:
        j=n.bit_length()-2
        if left[j]:
            v=s*(n//2);eg.append(v);left[j]-=1
            if j>height:t=v;height=j
        s*=n
    assert not any(left) and s==M and t
    D0=sum((1<<j)*v for j,v in enumerate(r))-(1<<height);dq=r[0]-(height==0);pmax=min(m//2,(D0+dq)//2)
    return [str(m),str(p),str(pmax),','.join(map(str,dims)),','.join(map(str,eg)),str(t)]


def main():
    import sys
    if len(sys.argv)>1:
        run(int(sys.argv[1]),int(sys.argv[2]));return
    cutoff32();bad=run(5,4500)
    assert len(bad)==25 and all(x[3][0]>0 and x[2]<=512 for x in bad)
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'census');cpp=Path(__file__).with_name('Exponent32Sym53.cpp')
        subprocess.run(['g++','-std=c++17','-O3',str(cpp),'-o',exe],check=True)
        for x in bad:
            args=census_args(x);print('census',x,args,flush=True)
            out=subprocess.check_output([exe]+args,text=True);print(out,end='',flush=True);assert 'found=0' in out
    print('All exponent32 residuals excluded.',flush=True)

if __name__=='__main__':main()
