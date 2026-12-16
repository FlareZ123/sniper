#!/usr/bin/env python3
"""Check inversion-orientation formula for every small LPM quotient interval."""
from itertools import combinations, permutations
from functools import lru_cache
from math import comb
import sys

def pos(m):return [i+1 for i in range(m.bit_length()) if m>>i&1]
def generate(n):
    mats=[];inc=[];lookup={};byrank=[[] for _ in range(n+1)]
    for r in range(n+1):
        parts=[sum(1<<i for i in c) for c in combinations(range(n),r)]
        loc={m:pos(m) for m in parts}
        for U in parts:
            for L in parts:
                if not all(u<=l for u,l in zip(loc[U],loc[L])):continue
                bases=[b for b in parts if all(u<=v<=l for u,v,l in zip(loc[U],loc[b],loc[L]))]
                oracle=[max((s&b).bit_count() for b in bases) for s in range(1<<n)]
                mask=0;j=0
                for s in range(1<<n):
                    for i in range(n):
                        if not(s>>i&1):mask|=(oracle[s|1<<i]-oracle[s])<<j;j+=1
                lookup[U,L]=len(mats);byrank[r].append(len(mats));mats.append((U,L,r));inc.append(mask)
    below=[0]*len(mats);covers=[[] for _ in mats];intervals=[]
    for top,(U,L,r) in enumerate(mats):
        for bot,(V,K,s) in enumerate(mats):
            if inc[bot]&~inc[top]==0:
                below[top]|=1<<bot;intervals.append((bot,top))
                if s==r-1:
                    assert (U^V).bit_count()==1 and (L^K).bit_count()==1
                    covers[top].append((bot,(U^V).bit_length(),(L^K).bit_length()))
    return mats,below,covers,intervals

def orient_count(J,I,X,Y):
    z=len(J);total=feasible=single=adjlb=upper=bestlb=0
    for p in permutations(range(z)):
        edges=[(s,t) for s in range(z) for t in range(s+1,z) if p[s]>p[t]]
        B=[0]*z;A=[0]*z
        for s,t in edges:B[s]+=1;A[t]+=1
        cap=[B[s]-max(I[p[s]]-J[s], X[s]-Y[p[s]]) for s in range(z)]
        if min(cap,default=0)<0:continue
        feasible+=1
        e=sum(cap[s]>0 and cap[t]>0 and not any(p[s]>p[k]>p[t] for k in range(s+1,t)) for s,t in edges)
        single+=e
        eligible={s for s,t in edges if t==s+1 and cap[s]>0 and cap[t]>0}
        k=0;i=0
        while i<z-1:
            if i in eligible:k+=1;i+=2
            else:i+=1
        adjlb+=1<<k;bestlb+=max(1+e,1<<k)
        ub=1
        for s in range(z):ub*=sum(comb(B[s],j) for j in range(min(B[s],cap[s])+1))
        upper+=ub
        orient=[0]*z
        for s,t in edges:orient[t]|=1<<s
        cand=[(s,t) for s,t in edges if cap[s]>0 and cap[t]>0]
        def acyclic():
            indeg=[0]*z
            for row in orient:
                for i in range(z):indeg[i]+=row>>i&1
            q=[i for i,d in enumerate(indeg) if not d];seen=0
            while q:
                i=q.pop();seen+=1
                for j in range(z):
                    if orient[i]>>j&1:
                        indeg[j]-=1
                        if not indeg[j]:q.append(j)
            return seen==z
        def rec(k):
            if k==len(cand):return int(acyclic())
            s,t=cand[k];a=rec(k+1)
            if cap[s] and cap[t]:
                cap[s]-=1;cap[t]-=1;orient[t]^=1<<s;orient[s]^=1<<t
                a+=rec(k+1)
                cap[s]+=1;cap[t]+=1;orient[t]^=1<<s;orient[s]^=1<<t
            return a
        total+=rec(0)
    assert bestlb<=total<=upper,(J,I,X,Y,total,bestlb,upper)
    return total,feasible,single,adjlb,upper,bestlb

def check(n):
    mats,below,covers,intervals=generate(n)
    @lru_cache(None)
    def direct(bot,top,prevU,prevL):
        if bot==top:return 1
        return sum(direct(bot,k,u,l) for k,u,l in covers[top] if below[k]>>bot&1 and not(u<prevU and l<prevL))
    @lru_cache(None)
    def mu(bot,top):
        if bot==top:return 1
        return -sum(mu(bot,k) for k in range(top) if below[top]>>k&1 and below[k]>>bot&1)
    total=0;stronger=0;full=None
    for bot,top in intervals:
        U,L,r=mats[top];V,K,s=mats[bot];us,ls=pos(U),pos(L)
        J=[j for j,u in enumerate(us,1) if not V>>(u-1)&1]
        I=[i for i,l in enumerate(ls,1) if not K>>(l-1)&1]
        X=[us[j-1]-j for j in J];Y=[ls[i-1]-i for i in I]
        a=direct(bot,top,0,0)
        b,f,c,g,h,j=orient_count(J,I,X,Y)
        assert a==b,(n,mats[bot],mats[top],a,b)
        assert mu(bot,top)==(-1)**(r-s)*a
        total+=a;stronger+=int(j>1)
        if r==n and s==0:full=(a,f,c,g,h,j)
    print('n',n,'matroids',len(mats),'intervals',len(intervals),'sum_abs_mu',total,'nontrivial_lower_bounds',stronger,'full',full,flush=True)
if __name__=='__main__':
    for n in range(1,int(sys.argv[1] if len(sys.argv)>1 else 6)+1):check(n)
