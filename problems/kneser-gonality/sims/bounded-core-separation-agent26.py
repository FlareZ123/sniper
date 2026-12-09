#!/usr/bin/env python3
"""Exact bounded-core separation certificate for KG(18,7).
Requires numpy, networkx. All numerical decisions use exact scaled integers.
The preceding cycle-rank-frontier-agent26.py supplies elementary exact helpers.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations
from math import lcm
from pathlib import Path
import runpy
import numpy as np
import networkx as nx

BASE=runpy.run_path(str(Path(__file__).with_name('cycle-rank-frontier-agent26.py')))
C,star_costs=BASE['C'],BASE['star_costs']


def minquad(s,t):
    if t==0:
        assert s==0
        return 0
    a,b=divmod(s,t)
    return t*C(a,2)+a*b


def c4lower(l,e):
    q=C(l,2)-e
    return (minquad(minquad(2*e,l),q)+1)//2 if q else 0


def count4(g):
    return sum(C(len(set(g[u])&set(g[v])),2) for u,v in combinations(g,2))//2


def bad_profiles(n,k,L,cmax,A,B,den,s):
    N,M,d=C(n,k),C(n-1,k),C(n-k,k)
    aa,bb=int(den*A),int(den*B)
    Z=L-2+2*cmax;inf=10**16
    D=np.full((Z+1,Z+1),inf,dtype=np.int64);D[0,0]=0
    bad={};count=1;minimum=s[1]-2*aa-bb
    assert minimum>=0
    for r in range(2,L):
        p=r-1
        for l in range(1,Z+1):
            D[p:,l]=np.minimum(D[p:,l],D[:-p,l-1]+s[r])
        for m in range(max(3,r+1),L+1):
            for c in range(cmax+1):
                e=m-1+c;z=m-2+2*c
                if m*d-2*e>=M or 2*e>m*r or e>m*m//4:continue
                for l in range(1,min(m,z)+1):
                    ec=l-1+c
                    if ec>l*l//4:continue
                    ds=int(D[z-p,l-1])
                    if ds>=inf:continue
                    t=min(l,m-r,m-Q(k*m,n).__ceil__(),m//2+c,
                          l-Q(k*max(0,2*l-m),n).__ceil__())
                    cor=Q(4*N*c4lower(l,ec),(c+1)*C(n,n//2))*den
                    assert cor.denominator==1
                    val=max(s[r],ds+s[r]+(m-l-e)*s[1]+int(cor))
                    margin=val-aa*m-bb*t
                    if margin<0:bad.setdefault((c,l,r),[]).append((m,t,margin))
                    minimum=min(minimum,margin);count+=1
    print('degree profiles',count,'unresolved',sum(map(len,bad.values())),
          'groups',len(bad),'margin',Q(minimum,den),flush=True)
    return bad


def generate_graphs(maxl,maxc):
    # Every connected graph admits a connected vertex ordering; cycle rank
    # cannot decrease under the additions. Exact isomorphism removes duplicates.
    G=[[] for _ in range(maxl+1)]
    g=nx.Graph();g.add_node(0);G[1]=[g]
    for l in range(2,maxl+1):
        buckets=defaultdict(list)
        for g in G[l-1]:
            c=g.number_of_edges()-l+2
            for d in range(1,min(l-1,maxc-c+1)+1):
                for ns in combinations(range(l-1),d):
                    if any(g.has_edge(u,v) for u,v in combinations(ns,2)):continue
                    h=g.copy();h.add_node(l-1);h.add_edges_from((l-1,u) for u in ns)
                    key=nx.weisfeiler_lehman_graph_hash(h,iterations=3,node_attr=None)
                    if not any(nx.is_isomorphic(h,j) for j in buckets[key]):
                        buckets[key].append(h)
        G[l]=[h for bucket in buckets.values() for h in bucket]
    return G


def cells(n,ss):
    out={}
    for i in range(n):
        pat=sum((bool(a>>i&1)<<j) for j,a in enumerate(ss))
        out.setdefault(pat,[]).append(i)
    return sorted(out.items())


def compositions(ms,k):
    if not ms:
        if k==0:yield ()
        return
    for a in range(max(0,k-sum(ms[1:])),min(ms[0],k)+1):
        for p in compositions(ms[1:],k-a):yield (a,)+p


def ordered_graph(g):
    best=None
    for u,v in g.edges():
        p=[u,v]
        while len(p)<len(g):
            x=max((x for x in g if x not in p),key=lambda x:(sum(g.has_edge(x,y) for y in p),g.degree(x),-x))
            p.append(x)
        score=tuple(sum(g.has_edge(x,y) for y in p[:i]) for i,x in enumerate(p))
        if best is None or score>best[0]:best=(score,p)
    p=best[1]
    return tuple(sum(1<<j for j,y in enumerate(p[:i]) if g.has_edge(x,y)) for i,x in enumerate(p)),p


def embeddings(n,k,adj):
    mask=(1<<n)-1
    def rec(ss):
        i=len(ss)
        if i==len(adj):yield tuple(ss);return
        a=adj[i];allow=mask
        for j,s in enumerate(ss):
            if a>>j&1:allow&=~s
        if allow.bit_count()<k:return
        cc=[(pat,[j for j in js if allow>>j&1]) for pat,js in cells(n,ss)]
        cc=[(pat,js) for pat,js in cc if js]
        ps,cs=zip(*cc) if cc else ((),())
        ms=list(map(len,cs));need=((1<<i)-1)^a
        for p in compositions(ms,k):
            cov=0
            for pat,x in zip(ps,p):
                if x:cov|=pat
            if cov&need!=need:continue
            v=sum(1<<j for ct,sz in zip(cs,p) for j in ct[:sz])
            if v not in ss:yield from rec(ss+[v])
    yield from rec([(1<<k)-1,((1<<k)-1)<<k])


def subsets(x):
    y=x
    while True:
        yield y
        if not y:return
        y=(y-1)&x


def separation(n,k,ss):
    mask=(1<<n)-1;good=set();e=0
    for i,a in enumerate(ss):
        for b in ss[:i]:
            if a&b:continue
            e+=1
            for t in subsets(mask^(a|b)):
                good.add(a|t);good.add(b|t)
    w=[0]*(n+1)
    for a in good:
        z=a
        for b in ss:
            if a&b==b:z&=b
        w[a.bit_count()]+=z.bit_count()
    return sum(Q(C(n,k)*w[r],r*C(n,r)) for r in range(k,n-k+1)),e


def actual_star(n,k,v,leaves):
    mask=(1<<n)-1;sh=set()
    for w in leaves:sh.update(subsets(mask^(v|w)))
    return 2*sum(Q(C(k+t.bit_count()-1,k-1),C(n-k,n-k-t.bit_count())) for t in sh)


def anchor_profiles(n,k,H,J,den):
    if J is None:return [(0,tuple(sorted((a,0,0) for _,a in H.degree())))],0
    adj,order=ordered_graph(J);ds=[(H.degree(x),J.degree(x)) for x in order]
    seen=set();count=0
    for ss in embeddings(n,k,adj):
        pc,e=separation(n,k,ss)
        sc=tuple(actual_star(n,k,v,[w for w in ss if not v&w]) for v in ss)
        beta=pc-sum(sc)+e*Q(2*C(n,k),C(2*k,k));assert beta>=0
        vals=tuple(int(x*den) for x in sc);be=int(beta*den)
        assert all(Q(x,den)==y for x,y in zip(vals,sc)) and Q(be,den)==beta
        key=(be,tuple(sorted([(a,b,z) for (a,b),z in zip(ds,vals)]+
                             [(H.degree(v),0,0) for v in H if v not in J])))
        seen.add(key);count+=1
    return sorted(seen),count


def candidates(H):
    # The full core is a permitted fallback for sizes <=7.
    g=[]
    for l in range(4,min(6,len(H))+1):
        for S in combinations(H,l):
            J=H.subgraph(S)
            if nx.is_connected(J) and J.number_of_edges()>=l:
                g.append((l,J.number_of_edges()-l+1,count4(J),sum(H.degree(v) for v in J),J.copy()))
    out=[x[-1] for x in sorted(g,key=lambda x:(-x[1],x[0],-x[2],-x[3]))]
    if 6<len(H)<=7:out.append(H)
    return out


def check(n,k,H,mt,prof,s,den,A,B,r):
    l=len(H);ec=H.number_of_edges();c=ec-l+1;N=C(n,k)
    aa,bb=int(den*A),int(den*B);inf=10**16;unit=Q(2*k,n-k)*den
    assert unit.denominator==1;unit=int(unit)
    Bmax=max(m-l for m,t,margin in mt);minimum=inf;tested=0
    if max(dict(H.degree()).values())>r:return True,tested,minimum
    cor0=Q(4*N*count4(H),(c+1)*C(n,n//2))*den
    assert cor0.denominator==1;cor0=int(cor0)
    for be,core in prof:
        cor=max(be,cor0)
        sc0=sum(max(s[a],sc+unit*(a-b)) for a,b,sc in core)-ec*s[1]+cor
        mtt=[(m,t,margin) for m,t,margin in mt if sc0+unit*(m-l)<aa*m+bb*t]
        if not mtt:continue
        # Number of attached leaves, number of parents, whether degree r occurs.
        dp=np.full((Bmax+1,l+1,2),inf,dtype=np.int64);dp[0,0,0]=0
        for a,h,sc in core:
            E=np.full_like(dp,inf)
            for b in range(max(0,2-a),min(Bmax,r-a)+1):
                par=int(b>0);flag=int(a+b==r)
                cost=max(s[a+b],sc+unit*(a-h+b))
                if flag:
                    E[b:,par:,1]=np.minimum(E[b:,par:,1],dp[:Bmax+1-b,:l+1-par,:].min(axis=2)+cost)
                else:
                    E[b:,par:,:]=np.minimum(E[b:,par:,:],dp[:Bmax+1-b,:l+1-par,:]+cost)
            dp=E
        for m,t,_ in mtt:
            for p in range(l+1):
                z=int(dp[m-l,p,1])
                if z>=inf:continue
                t1=min(t,l-Q(k*(l-p),n).__ceil__())
                cost=max(s[r],z-ec*s[1]+cor);margin=cost-aa*m-bb*t1;tested+=1
                minimum=min(minimum,margin)
                if margin<0:return False,tested,minimum
    return True,tested,minimum


def main():
    n,k,L,cmax,A,B=18,7,59,4,Q(2543,1000),Q(7,4)
    S=star_costs(n,k,L)
    den=lcm(*(x.denominator for x in S),A.denominator,B.denominator,
            C(n,n//2)*lcm(*range(1,cmax+2)),
            *(r*C(n,r) for r in range(k,n-k+1)),C(2*k,k),
            *(C(n-k,r) for r in range(k,n-k+1)),n-k)
    s=[int(den*x) for x in S]
    # Fixed-case range guards for int64 costs and DP sentinels.
    assert den==306306000 and max(s)*L<10**14
    unit=Q(2*k,n-k)
    assert all(S[i+1]-S[i]>=unit for i in range(L-1))
    bad=bad_profiles(n,k,L,cmax,A,B,den,s)
    assert set((c,l) for c,l,r in bad)=={(4,6),(4,7),(4,8)}
    G=generate_graphs(8,4)
    total=embtotal=0;counts=Counter();anchorcounts=Counter()
    for c,l in sorted(set((c,l) for c,l,r in bad)):
        mt={r:vals for (cc,ll,r),vals in bad.items() if cc==c and ll==l}
        for H in G[l]:
            if H.number_of_edges()-l+1!=c:continue
            counts[l]+=1
            for J in [None]+candidates(H):
                prof,num=anchor_profiles(n,k,H,J,den);embtotal+=num
                res=[check(n,k,H,vs,prof,s,den,A,B,r) for r,vs in mt.items()]
                total+=sum(v[1] for v in res)
                if all(v[0] for v in res):
                    anchorcounts[0 if J is None else len(J)]+=1
                    break
            else:raise AssertionError(('unclosed core',l,list(H.edges())))
        print('core order',l,'graphs',counts[l],flush=True)
    assert dict(counts)=={6:1,7:5,8:40}
    print('PASS: all cycle-rank <=4 local profiles; graphs',dict(counts),
          'anchor sizes',dict(anchorcounts),'embeddings',embtotal,'DP tests',total,flush=True)
    assert (L+1)*(C(n-k,k)-2)+2-2*cmax>=C(n-1,k)
    W=list(map(Q,['0','0','46648/143','339675/286','416388/169','114779/26','691488/143']))
    t=BASE['near'](n,k,L,2245,W,Q(8064,1859));BASE['cover'](n,k,t,1726)
    BASE['global_packing'](n,k,A,B,1726,Q(3,52),list(map(Q,['0','0','49/4','0','135/2','1617/26','110'])),4368)

if __name__=='__main__':main()
