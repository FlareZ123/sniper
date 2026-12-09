#!/usr/bin/env python3
"""Exact six-cover root exclusions; Python 3 + NumPy, integer arithmetic only.
Run with no arguments, or with half-open h interval (e.g. 3 5, 5 35, 35 65).
"""
import sys
import math
from itertools import combinations
import numpy as np

K=6
D=120
L=1<<35
DIRS=[(u,v) for u in range(-5,6) for v in range(-5,6) if math.gcd(u,v)==1]
SUBSETS=[tuple(i for i in range(K) if mask>>i&1) for mask in range(1,1<<K)]
SIZES=np.array([len(S) for S in SUBSETS],dtype=np.int64)
US=np.array([u for u,v in DIRS],dtype=np.int64)*L
PAIRS=list(combinations(range(K),2))
EMASKS=np.array([sum(1<<e for e,(i,j) in enumerate(PAIRS) if i in S and j in S)
                  for S in SUBSETS],dtype=np.int64)
GRAPHS=np.arange(1<<len(PAIRS),dtype=np.int64)
CLIQUES=((GRAPHS[:,None]&EMASKS)==EMASKS).astype(np.int64)

def projection_table(h):
    g=np.zeros((len(DIRS),K+1,D+2),dtype=np.int64)
    for s in range(1,K+1):
        A,B=((-1)**(s//2),0) if s%2==0 else (0,(-1)**(s//2))
        den=h**(s//2)
        for a in range(D+1):
            for i,(u,v) in enumerate(DIRS):
                g[i,s,a]=L*(u*A+v*B)//den
            A,B,den=h*A+B,h*(B-A),(h+1)*den
        for i,(u,v) in enumerate(DIRS):
            n=L*L*(u*u+h*v*v)*h**(D+1)
            d=h**s*(h+1)**(D+1)
            z=math.isqrt(n//d)
            g[i,s,D+1]=-(z+(z*z*d<n))
    return g

def interval_table(g):
    t=np.zeros((len(DIRS),K+1,D+2,D+2),dtype=np.int64)
    for lo in range(D+2):
        t[:,:,lo,lo:]=np.minimum.accumulate(g[:,:,lo:],axis=2)
    return t

def degrees(h,t,cap=D+1):
    nodes=0
    survivors=[]
    def go(lo,hi):
        nonlocal nodes
        nodes+=1
        tight=1+sum(math.comb(sum(d<=s for d in lo),s) for s in range(1,K+1))
        if tight<h:
            return
        value=US.copy()
        for S in SUBSETS:
            s=len(S)
            a=max(s,lo[S[-1]])
            b=min(cap,sum(hi[i] for i in S))
            v=t[:,s,a,b]
            value+=v if s==1 else np.minimum(v,0)
        if np.any(value>0):
            return
        widths=[b-a for a,b in zip(lo,hi)]
        w=max(widths)
        if not w:
            survivors.append(lo)
            return
        i=widths.index(w);m=(lo[i]+hi[i])//2
        for aa,bb in ((lo[i],m),(m+1,hi[i])):
            l,r=list(lo),list(hi)
            l[i],r[i]=aa,bb
            for j in range(1,K):
                l[j]=max(l[j],l[j-1])
            for j in range(K-2,-1,-1):
                r[j]=min(r[j],r[j+1])
            if all(a<=b for a,b in zip(l,r)):
                go(tuple(l),tuple(r))
    go((1,)*K,(cap,)*K)
    return nodes,survivors

def bounds(d,cap):
    lo=np.array([max(len(S),d[S[-1]]) for S in SUBSETS],dtype=np.int64)
    hi=np.array([min(cap,sum(d[i] for i in S)) for S in SUBSETS],dtype=np.int64)
    assert np.all(lo<=hi)
    return lo,hi

def decorated(h,t,ds,cap=D+1):
    survivors=[];candidates=0
    for d in ds:
        lo,hi=bounds(d,cap)
        w=t[:,SIZES,lo,hi]
        ok=np.flatnonzero(1+CLIQUES@(lo==SIZES).astype(np.int64)>=h)
        candidates+=len(ok)
        b=US+np.where(SIZES[None,:]==1,w,np.minimum(w,0)).sum(axis=1)
        for i in np.argsort(-b,kind='stable'):
            if not len(ok):
                break
            ok=ok[US[i]+CLIQUES[ok]@w[i]<=0]
        survivors.extend((d,int(F)) for F in ok)
    return candidates,survivors

def residues(h,M):
    inv=pow(h+1,-1,M);t0=(-h*inv)%M;t1=(2*h*inv)%M
    def mul(x,y):
        A,B=x;C,E=y
        return ((A*C+B*E*t0)%M,(A*E+B*C+B*E*t1)%M)
    tab={};p=(1,0)
    for s in range(1,K+1):
        p=mul(p,(1,-1));q=p
        for a in range(s,D+1):
            tab[s,a]=q
            q=mul(q,(0,1))
    return tab

def residue_filter(h,M,keys,cap=D+1):
    tab=residues(h,M);survivors=[]
    for d,F in keys:
        lo,hi=bounds(d,cap)
        assert max(hi)<=D
        reach={(1,0)}
        for j in np.flatnonzero(CLIQUES[F]):
            s=int(SIZES[j]);opts={tab[s,a] for a in range(lo[j],hi[j]+1)}
            reach={((A+C)%M,(B+E)%M) for A,B in reach for C,E in opts}
            if len(reach)==M*M:
                break
        if (0,0) in reach:
            survivors.append((d,F))
    return survivors

def exceptional():
    from fractions import Fraction as R
    N=[1,2]+[511]*4
    Q=[0]*10
    for S in range(1<<K):
        union=0
        for i in range(K):
            if S>>i&1:
                union|=N[i]
        s=S.bit_count();a=union.bit_count()
        assert a>=s
        for j in range(s+1):
            Q[a-s+j]+=(-1)**j*math.comb(s,j)
    A=B=R(0)
    for c in reversed(Q):
        A,B=R(c)-R(4,5)*B,A+R(8,5)*B
    assert (A,B)!=(0,0)
    print('h=4 exceptional normalized polynomial:',Q,'remainder',A,B)

def main():
    start,stop=map(int,sys.argv[1:]) if len(sys.argv)>1 else (3,65)
    assert 3<=start<stop<=65
    for h in range(start,stop):
        g=projection_table(h);t=interval_table(g)
        nodes,ds=degrees(h,t)
        if h>=5:
            assert not ds,(h,ds)
            print('h=%d boxes=%d degree survivors=0'%(h,nodes),flush=True)
            del t,g
            continue
        count,keys=decorated(h,t,ds)
        assert max(max(d) for d,F in keys)<=D
        filtered=residue_filter(h,9 if h==3 else 8,keys)
        print('h=%d boxes=%d degree survivors=%d graph candidates=%d decorated survivors=%d residue survivors=%d'%(h,nodes,len(ds),count,len(keys),len(filtered)),flush=True)
        if h==3:
            assert not filtered
        else:
            assert filtered==[((1,1,9,9,9,9),32767)],filtered
            exceptional()
        del t,g
    print(f'PASS: six-cover exclusions for {start} <= h < {stop}')

if __name__=='__main__':
    main()
