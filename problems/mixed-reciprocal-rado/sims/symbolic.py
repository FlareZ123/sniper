#!/usr/bin/env python3
"""Exact finite parametric color constraints; standard library only."""
from fractions import Fraction as F
from functools import lru_cache
import sys
K=int(sys.argv[1]); C=int(sys.argv[2]) if len(sys.argv)>2 else 24; D=int(sys.argv[3]) if len(sys.argv)>3 else 32; MOD=int(sys.argv[4]) if len(sys.argv)>4 else 60
RES=tuple(map(int,sys.argv[5:])) or tuple(range(MOD))
V=[(0,b) for b in range(1,C+1)]+[(a,b) for a in range(1,K+2) for b in range(-D,D+1) if a<K+1 or b<=0]
I={v:i for i,v in enumerate(V)}; N=len(V)
C1={r:set() for r in RES}
Smax=min(D//2,8)
@lru_cache(None)
def templates(R,s):
    out=[];c=1/R
    if c.denominator==1 and (int(c),-int(c)*s) in I:
        out.append((1<<I[int(c),-int(c)*s],RES))
    if c>K+1:return tuple(out)
    def emit(a,u,b,v,alpha,beta):
        assert alpha>0 and beta>0 and alpha+beta==R and alpha*a+beta*b==1 and alpha*u+beta*v==-s
        A=alpha*a;B=beta*b;U=alpha*u;W=beta*v
        if (A*MOD).denominator!=1 or (B*MOD).denominator!=1:return
        rset=tuple(r for r in RES if (A*r+U).denominator==1 and (B*r+W).denominator==1)
        if rset:out.append((1<<I[a,u]|1<<I[b,v],rset))
    for a in range(1,K+1):
        for b in range(a+1,K+2):
            if not a<c<b:continue
            alpha=(b*R-1)/(b-a);beta=R-alpha
            if (alpha*a*MOD).denominator!=1 or (beta*b*MOD).denominator!=1:continue
            for u in range(-D,D+1):
                v=(-s-alpha*u)/beta
                if v.denominator!=1 or (b,int(v)) not in I:continue
                emit(a,u,b,int(v),alpha,beta)
    if c.denominator==1:
        a=int(c)
        for u in range(-D,-a*s):
            for v in range(-a*s+1,D+1):
                if (a,u) not in I or (a,v) not in I:continue
                alpha=F(v+a*s,a*(v-u));beta=F(1,a)-alpha
                emit(a,u,a,v,alpha,beta)
    return tuple(out)
seen=set()
for y in range(1,K+2):
    def go(R,lo,n,mask):
        key=(R,lo,n,mask)
        if key in seen:return
        seen.add(key)
        for large,rr in templates(R,n):
            for r in rr:C1[r].add(mask|large)
        if n==Smax:return
        for z in range(max(lo,(1//R)+1),C+1):
            T=R-F(1,z)
            if T<F(1,K+1):continue
            m=mask|1<<I[0,z]
            if m.bit_count()<=3:go(T,z,n+1,m)
    go(F(1,y),y+1,0,1<<I[0,y])
def minimize(S):
    keep=[]
    for m in S:
        sub=(m-1)&m;bad=False
        while sub:
            if sub in S:bad=True;break
            sub=(sub-1)&m
        if not bad:keep.append(m)
    return sorted(keep,key=lambda m:(m.bit_count(),m))
print('K',K,'N',N,'templates',templates.cache_info(),flush=True)
O=K*max(D,C); J=K+2
def shift(bits,b):return bits<<b if b>=0 else bits>>-b
def solve(C1):
    clauses=minimize(C1); nodes=0
    def sat(R,B):
        nonlocal nodes
        nodes+=1
        while True:
            r,b=R,B
            for m in clauses:
                if m&R:continue
                u=m&~B
                if not u:return None
                if u&(u-1)==0:R|=u
            red=[(a,b) for i,(a,b) in enumerate(V) if R>>i&1]
            rt=[0]*J
            for a,b0 in red:rt[a]|=1<<(O+b0)
            dp=[[0]*J for j in range(K+1)];dp[0][0]=1<<O
            for j in range(1,K+1):
                p=dp[j-1];q=dp[j]
                for a,b0 in red:
                    for c in range(J-a):
                        if p[c]:q[c+a]|=shift(p[c],b0)
            if any(x&y for x,y in zip(rt,dp[K])):return None
            for i,(a,b0) in enumerate(V):
                p=1<<i
                if p&(R|B):continue
                if (dp[K][a]>>(O+b0))&1:B|=p;continue
                for m in range(1,K+1):
                    if m*a>=J:break
                    if any(shift(dp[K-m][c],m*b0)&rt[c+m*a] for c in range(J-m*a)):
                        B|=p;break
            if r==R and b==B:break
        scores={}
        for m in clauses:
            if m&R:continue
            u=m&~(R|B);w=2.**(-u.bit_count())
            while u:
                p=u&-u;u-=p;scores[p]=scores.get(p,0)+w
        if not scores:return R,B
        best=max(scores,key=scores.get)
        sol=sat(R|best,B)
        if sol is not None:return sol
        return sat(R,B|best)
    sol=sat(0,0)
    return sol,nodes,len(clauses)
fails=[]
for r in RES:
    sol,nodes,edges=solve(C1[r]);print('residue',r,'mod',MOD,'U edges',edges,'SAT' if sol else 'UNSAT','nodes',nodes,flush=True)
    if sol:fails.append(r)
print('FAILS',fails,flush=True)
assert not fails
