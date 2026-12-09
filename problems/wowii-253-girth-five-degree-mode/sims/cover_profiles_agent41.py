#!/usr/bin/env python3
"""Exact cover-core generation and marked-degree slot bounds, k >= 14.
No graph-order cutoff on the original counterexample; only |S| is fixed.
"""
from itertools import combinations, permutations, product
from functools import lru_cache
from collections import Counter
import sys

def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b

def comps(total,k):
    if k==1:
        yield (total,);return
    for a in range(total+1):
        for b in comps(total-a,k-1):yield (a,)+b

def girth6(A):
    # Add each edge to a temporary graph; reject an existing path <=4.
    B=[0]*len(A)
    for i,adj in enumerate(A):
        for j in bits(adj&((1<<i)-1)):
            reach=1<<i
            for _ in range(4):
                new=reach
                for v in bits(reach):new|=B[v]
                reach=new
            if reach>>j&1:return False
            B[i]|=1<<j;B[j]|=1<<i
    return True

def families(c):
    subsets=[s for s in range(1,1<<c) if s.bit_count()>=2]
    def go(i,used,L):
        yield tuple(L)
        for j in range(i,len(subsets)):
            s=subsets[j]
            pp=sum(1<<ix for ix,(a,b) in enumerate(combinations(range(c),2)) if s>>a&1 and s>>b&1)
            if pp&used:continue
            L.append(s);yield from go(j+1,used|pp,L);L.pop()
    return list(go(0,0,[]))

def make_core(c,edges,F):
    A=[0]*(c+len(F))
    for a,b in edges:A[a]|=1<<b;A[b]|=1<<a
    for j,S in enumerate(F,c):
        A[j]=S
        for i in bits(S):A[i]|=1<<j
    return A

def transform(edges,F,p):
    return (tuple(sorted(tuple(sorted((p[i],p[j]))) for i,j in edges)),tuple(sorted(sum(1<<p[i] for i in bits(s)) for s in F)))

@lru_cache(None)
def cores(c):
    pairs=list(combinations(range(c),2)); fs=families(c); ps=list(permutations(range(c))); seen=set();res=[]
    for em in range(1<<len(pairs)):
        edges=tuple(pairs[i] for i in bits(em))
        for F in fs:
            key=edges,F
            if key in seen:continue
            A=make_core(c,edges,F)
            if not girth6(A):continue
            orbit={transform(edges,F,p) for p in ps}
            seen.update(orbit)
            aut=tuple(p for p in ps if transform(edges,F,p)==key)
            res.append((A,aut))
    return res

def generate(k,c):
    for A0,aut in cores(c):
        m=len(A0)-c
        if m>k-c:continue
        for L in comps(k-len(A0),c):
            if any(not A0[i] and not L[i] for i in range(c)):continue
            # If p is an automorphism, permuted leaf counts must not be smaller.
            if any(tuple(L[p[i]] for i in range(c))<L for p in aut):continue
            A=A0[:]; groups=[]
            for i,l in enumerate(L):
                g=0
                for j in range(l):
                    v=len(A);A[i]|=1<<v;A.append(1<<i);g|=1<<v
                groups.append(g)
            yield A,len(A0),groups

def data(A):
    k=len(A);V=(1<<k)-1
    B2=[];B3=[]
    for i in range(k):
        b=1<<i|A[i]
        for j in bits(A[i]):b|=A[j]
        B2.append(b)
        for j in list(bits(b)):b|=A[j]
        B3.append(b)
    E=[V^b for b in B3]
    # recursion cache; only queries that are actually needed
    @lru_cache(None)
    def alpha(M):
        if not M:return 0
        i=max(bits(M),key=lambda j:(M&A[j]).bit_count())
        r=M^(1<<i)
        if not r&A[i]:return 1+alpha(r)
        return max(alpha(r),1+alpha(r&~A[i]))
    c=[1+alpha(V^b) for b in B2]
    ds=[k-a.bit_count() for a in A]
    @lru_cache(None)
    def D(M):
        if not M:return 0
        b=M&-M;return ds[b.bit_length()-1]+D(M^b)
    @lru_cache(None)
    def m(M):
        if not M:return 0
        b=M&-M;return (E[b.bit_length()-1]&(M^b)).bit_count()+m(M^b)
    @lru_cache(None)
    def cap(M):
        if not M:return 0
        b=M&-M;return max(c[b.bit_length()-1],cap(M^b))
    @lru_cache(None)
    def compatible(M):
        if not M:return [(0,0,0)]
        b=M&-M;i=b.bit_length()-1
        return compatible(M^b)+[(r|b,n+1,U|B2[i]) for r,n,U in compatible((M^b)&E[i])]
    return alpha,c,ds,B2,B3,E,D,m,cap,compatible

def high_masks(core,groups):
    gopts=[]
    for g in groups:
        tmp=[0];acc=0
        for b in bits(g):acc|=1<<b;tmp.append(acc)
        gopts.append(tmp)
    for gs in product(*gopts):
        base=sum(gs)
        for cm in range(1<<core):yield base|cm

def marked_min(D,slots):
    """slots = list of (cost, capacity); min cost for D unit marks."""
    ans=0
    for cost,n in sorted(slots):
        take=min(D,n);D-=take;ans+=cost*take
        if D==0:return ans
    return None

def profile(A,H,dt,full=False):
    k=len(A);V=(1<<k)-1;t=H.bit_count();T=k-t
    alpha,c,ds,B2,B3,E,D,m,cap,compatible=dt
    al=alpha(V); beta=min(al,cap(H));d=D(H);mm=m(H)
    if t<2*(k-beta)+2 or al+2*beta<2*k+1:return 'count'
    if d-mm>(t-1)*beta:return 'union'
    # independent co-label partner bound from Agent13
    if d-min(mm,sum(alpha(E[a]&H) for a in bits(H))//2)>(t-1)*beta:return 'partner'
    # every compatible high-label R; joint cap via union of B2 balls
    Rs=[];ms=[0]*(al+1)
    for R,r,U in compatible(H):
        if not R:continue
        b=min(al,r+alpha(V^U));Rs.append((R,r,b))
        for j in range(r,b+1):ms[j]=max(ms[j],r)
    C=(t-1)*sum(ms);L=C-d
    if L<0:return 'slots'
    Pfull=(t-1)*sum(a*(a-1)//2 for a in ms)
    G=0;left=L
    for margin in range(max(ms)-1,0,-1):
        n=(t-1)*sum(a>margin for a in ms);take=min(n,left);G+=margin*take;left-=take
    minP=max(0,Pfull-G);qmax=min(mm-minP,(t-1)*beta-d+mm)
    degP=[alpha(E[a]&H) for a in range(k)]
    qmin=max(0,mm-sum(degP[a] for a in bits(H))//2)
    if qmax<qmin:return 'pair'
    w=[(H&(B3[a]^B2[a])).bit_count() for a in range(k)]
    # New marked-incidence weighted sum; mark precisely d_a edges at each a.
    EW=[(a,b) for a in bits(H) for b in bits(E[a]&H) if a<b]
    def wt(Tsub):
        dsub=D(Tsub);msub=[0]*(al+1);rsub=[0]*(al+1)
        for R,r,b in Rs:
            s=(R&Tsub).bit_count()
            if not s:continue
            for j in range(r,b+1):
                msub[j]=max(msub[j],s);rsub[j]=max(rsub[j],r)
        W=marked_min(dsub,[(max(0,j-rsub[j]-T),(t-1)*msub[j]) for j in range(1,al+1)])
        if W is None:return False
        weights=sorted((ds[a]*bool(Tsub>>a&1)+ds[b]*bool(Tsub>>b&1) for a,b in EW),reverse=True)
        U=sum(ds[a]*w[a] for a in bits(Tsub))+sum(weights[:qmax])
        return W<=U
    if not wt(H):return 'weighted'
    # cheap per-vertex and all subset union bound, checking the actual lower N(T)
    Q=H
    while Q:
        if D(Q)-m(Q)>(t-1)*min(al,cap(Q)):return 'subset'
        Q=(Q-1)&H
    # Group-level incompatible labels weighted bound; check each F closed B1 and B2
    for a in bits(H):
        for sub in (H&(A[a]|(1<<a)),H&B2[a]):
            if sub and not wt(sub):return 'weighted-subset'
    # Existing exact layer-cake with individual q; optimized candidate subset precompute.
    ids=list(bits(H));e={a:(E[a]&H).bit_count() for a in ids};Z=max(w[a]+e[a] for a in ids)
    if not Z:return 'overlap' if qmin>0 else 'survive'
    masks=[];Q=H
    while True:
        masks.append(Q)
        if not Q:break
        Q=(Q-1)&H
    masks.sort(key=int.bit_count,reverse=True)
    s=(t-1)*beta-d+mm
    # New strengthened layer cake: in addition to old X(T) capacity, enforce marked incidences
    # in degree slots for every R intersecting T, where low-u label needs j-r<=T+z.
    for q in range(qmin,qmax+1):
        lower=0
        for z in range(Z):
            eligible=sum(1<<i for i in ids if w[i]<=z)
            forced=sum(1<<i for i in ids if w[i]+min(e[i],q)<=z)
            if not eligible:continue
            L0=min(beta,T+z+2);budget=s-q;capacity=(t-1)*L0
            for j in range(L0+1,beta+1):
                r=j-(T+z);cost=(r-1)*(r-2)//2
                count=min(t-1,budget//cost);capacity+=count;budget-=count*cost
                if count<t-1:break
            best=None
            for U in masks:
                if U&~eligible or forced&~U:continue
                if D(U)-m(U)+max(0,q-mm+m(U))>capacity:continue
                # Individual selected-mark slot cap (all actual high labels R, not just U)
                jcap=[0]*(beta+1)
                for R,r,b in Rs:
                    rr=(R&U).bit_count()
                    if rr:
                        for j in range(r,min(b,T+z+r,beta)+1):jcap[j]=max(jcap[j],rr)
                if D(U)>(t-1)*sum(jcap):continue
                best=U.bit_count();break
            if best is None:lower=2*q+1;break
            lower+=eligible.bit_count()-best
            if lower>2*q:break
        if lower<=2*q:
            if full:print('survivor',A,H,q,ms,flush=True)
            return 'survive'
    return 'overlap'

def main(k,cmax=None,first=0,last=None):
    cmax=cmax or ((k-1)//3)
    counts=Counter();survs=[];num=0
    for c in range(1,cmax+1):
        print('k',k,'cover',c,'cores',len(cores(c)),flush=True)
        for A,core,groups in generate(k,c):
            num+=1
            if num<=first:continue
            if last is not None and num>last:break
            dt=data(A);al=dt[0]((1<<k)-1)
            if al!=k-c or 3*al<=2*k:counts['nonminimum']+=1;continue
            counts['F']+=1
            # no H can meet Agent13 bounds if beta max too low
            if al+2*min(al,max(dt[1]))<2*k+1:counts['F-alpha-beta']+=1;continue
            for H in high_masks(core,groups):
                counts['profiles']+=1
                outcome=profile(A,H,dt)
                counts[outcome]+=1
                if outcome=='survive':survs.append((A,H));print('SURVIVOR',A,H,flush=True)
        print('through',num,dict(counts),flush=True)
        if last is not None and num>=last:break
    print('FINAL',k,num,dict(counts),'survivors',len(survs),flush=True)
    return counts,survs

if __name__=='__main__':
    k=int(sys.argv[1]);main(k,int(sys.argv[2]) if len(sys.argv)>2 else None,int(sys.argv[3]) if len(sys.argv)>3 else 0,int(sys.argv[4]) if len(sys.argv)>4 else None)
