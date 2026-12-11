#!/usr/bin/env python3
"""Exact Delta sets without finite-column nontrivial atoms.
All arithmetic exact. The finite upper-length bound depends only on the numerical
multiplicity, gap step period, and finite height bound, not on conductor size.
"""
from heapq import heappush, heappop
from math import gcd, inf
from functools import reduce
import argparse

def apery(gens):
    g=sorted(set(gens)); a=g[0]
    if a<2 or reduce(gcd,g)!=1: raise ValueError('numerical monoid multiplicity >=2 required')
    w=[inf]*a; w[0]=0; heap=[(0,0)]
    while heap:
        d,r=heappop(heap)
        if d!=w[r]:continue
        for z in g:
            rr=(r+z)%a
            if d+z<w[rr]:w[rr]=d+z;heappush(heap,(d+z,rr))
    assert all(x<inf for x in w)
    return a,w

def thresholds(a,w,s):
    if s<=0 or s>=w[s%a]:raise ValueError('step must be a positive gap')
    L=a//gcd(a,s); N=max(2,2*L-3)
    # Starting at positive x; q-thresholds are stored as actual start values.
    T=[[0]*a for _ in range(N+1)]
    for r in range(a):
        for n in range(1,N+1):
            T[n][r]=max(a if r==0 else r, *(w[(r+i*s)%a]-i*s for i in range(min(n,L-1)+1)))
    P=T[1]; J=T[N]
    H=max((n for n in range(1,L-1) for r in range(a) if T[n][r]<J[r]),default=0)
    # Reducibility threshold at height n. Once n>=N, stable.
    R=[[inf]*a for _ in range(N+1)]
    for n in range(2,N+1):
        for r in range(a):
            R[n][r]=min(T[k][i]+T[n-k][(r-i)%a] for k in range(1,n) for i in range(a))
    # At height n>=2, a finite-column nontrivial atom exists iff its minimum
    # possible start is below both the infinite threshold and reducibility.
    finite=[(r,n,T[n][r],min(J[r],R[n][r])) for n in range(2,L-1) for r in range(a) if T[n][r]<min(J[r],R[n][r])]
    # A vertical type at the first infinite start for each residue, if any.
    # At later starts with the same residue atom height thresholds only rise.
    V=[]
    for r,p in enumerate(J):
        heights=[n for n in range(2,N+1) if p<R[n][r]]
        if heights: V.append((r,p,min(heights)-1)) # beta = vertical base height minus 1
    assert V
    return P,J,H,V,finite

def threshold_powers(P,K):
    a=len(P); F=[[0]+[inf]*(a-1)]
    for k in range(1,K+1):
        F.append([min(P[i]+F[k-1][(r-i)%a] for i in range(a)) for r in range(a)])
    return F

def delta(gens,s):
    a,w=apery(gens)
    P,J,H,V,finite=thresholds(a,w,s)
    if finite: raise ValueError('subclass requires no finite-column nontrivial atoms')
    m=min(P); period=a//gcd(a,m); D=max(1,2*H); K=a+D+period-1
    F=threshold_powers(P,K)
    gaps={1}; witnesses={}
    for d in range(1,D+1):
        for n in range(d+2,a+d+period):
            for r in range(a):
                lo=min((p+F[n-d-1][(r-i)%a] for i,p,b in V if b<=d),default=inf)
                hi=min((p+F[n-d][(r-i)%a] for i,p,b in V if b<=d-1),default=inf)
                x=max(F[n][r],lo)
                if x<hi and x<inf:
                    gaps.add(d);witnesses[d]=(x,n,n-d,n);break
            if d in witnesses:break
    return gaps,witnesses,{'a':a,'H':H,'period':period,'upper_length_bound':K,'P':P,'J':J,'vertical_reps':V}

# Independent literal height/atom DP. No threshold/min-plus theorem used.
def literal(gens,s,X,N):
    g=sorted(set(gens)); M=X+N*s
    mem=[False]*(M+1);mem[0]=True
    for x in range(1,M+1):mem[x]=any(z<=x and mem[x-z] for z in g)
    h=[0]*(X+1)
    for x in range(1,X+1):
        if mem[x]:
            while h[x]<N and mem[x+(h[x]+1)*s]:h[x]+=1
    atoms=[]
    for x in range(1,X+1):
        if h[x]==0:continue
        D=max((h[p]+h[x-p] for p in range(1,x) if h[p] and h[x-p]),default=1)
        atoms.append((x,1))
        atoms.extend((x,n) for n in range(max(2,D+1),h[x]+1))
    L=[[0]*(N+1) for _ in range(X+1)];L[0][0]=1
    for x in range(1,X+1):
        for p,q in atoms:
            if p>x:break
            for n in range(q,N+1):L[x][n]|=L[x-p][n-q]<<1
    return L

def bitgaps(b):
    s=[i for i in range(b.bit_length()) if b>>i&1]
    return {j-i for i,j in zip(s,s[1:])}

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('gens',nargs='+',type=int);ap.add_argument('--step',type=int,required=True);ap.add_argument('--check',action='store_true');args=ap.parse_args()
    D,W,info=delta(args.gens,args.step);print('Delta',sorted(D),'witnesses',W,'info',info)
    if args.check and W:
        X=max(x for x,n,*_ in W.values());N=max(n for x,n,*_ in W.values());L=literal(args.gens,args.step,X,N)
        for d,(x,n,k,l) in W.items():assert d in bitgaps(L[x][n]),(d,x,n,L[x][n])
        print('literal witnesses verified')
