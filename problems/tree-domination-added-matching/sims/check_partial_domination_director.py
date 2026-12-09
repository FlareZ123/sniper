#!/usr/bin/env python3
"""Director partial-domination theorem diagnostics. Python 3 + networkx.
All coverage and arithmetic are exact. Run this file directly.
"""
from fractions import Fraction as Q
import random
import networkx as nx

def bound(n,k):
    return min(3*k, 2*k+n//5, k+n//2, n)

def blocks(T):
    R=T.copy()
    root=next(iter(R))
    out=[]
    while len(R)>=3:
        parent={root:None}; order=[root]
        for u in order:
            for v in R[u]:
                if v not in parent:
                    parent[v]=u; order.append(v)
        sub={u:1 for u in R}
        for u in reversed(order[1:]):sub[parent[u]]+=sub[u]
        h=next(u for u in reversed(order) if sub[u]>=3)
        B=[h]
        for u in B:
            B.extend(v for v in R[u] if parent.get(v)==u)
        R.remove_nodes_from(B)
        out.append([h,B])
    if R:
        out[-1][1].extend(R)
    assert sum(len(B) for h,B in out)==len(T)
    assert len({u for h,B in out for u in B})==len(T)
    return out

def arms(T,h,B):
    R=T.subgraph(B)
    short=[]; long=[]
    for a in R[h]:
        other=[u for u in R[a] if u!=h]
        assert len(other)<=1
        if other:
            b=other[0];assert R.degree(b)==1
            long.append((a,b))
        else:short.append(a)
    assert 1+2*len(long)+len(short)==len(B)
    return long,short

def knots(t,l):
    m=2*t+l+1
    assert m>=3
    if t==0:return [(0,0),(1,m),(m,m)]
    if l:return [(0,0),(1,t+l+1),(t+1,m),(m,m)]
    if t==1:return [(0,0),(1,m),(m,m)]
    return [(0,0),(1,t+1),(t,m),(m,m)]

def pick(h,A,L,k):
    t,l=len(A),len(L)
    if k==0:return []
    if t==0:return [h]
    if l==0 and k>=t:return [a for a,b in A]
    return [h]+[a for a,b in A[:min(t,k-1)]]

def cover(T,k):
    BB=blocks(T); opts=[]; segs=[]
    for i,(h,B) in enumerate(BB):
        A,L=arms(T,h,B)
        K=knots(len(A),len(L));opts.append((h,A,L))
        for j,((x,y),(xx,yy)) in enumerate(zip(K,K[1:])):
            assert xx>x
            segs.append((Q(yy-y,xx-x),i,j,xx-x))
    segs.sort(key=lambda z:(-z[0],z[1],z[2]))
    alloc=[0]*len(BB); left=k; val=Q(0)
    for slope,i,j,cap in segs:
        take=min(cap,left);left-=take;alloc[i]+=take;val+=take*slope
        if left==0:break
    assert left==0
    S=[u for (h,A,L),j in zip(opts,alloc) for u in pick(h,A,L,j)]
    assert len(S)<=k
    M=set(S)
    for u in S:M.update(T[u])
    assert len(M)>val-1
    assert len(M)>=bound(len(T),k),(len(T),k,len(M),bound(len(T),k))
    return len(M)

def exact_profile(T):
    n=len(T)
    masks=[(1<<u)|sum(1<<v for v in T[u]) for u in range(n)]
    best=[0]*(n+1)
    def visit(i,mask,k):
        best[k]=max(best[k],mask.bit_count())
        for j in range(i,n):
            visit(j+1,mask|masks[j],k+1)
    visit(0,0,0)
    return best

def block_test():
    cases=0
    for t in range(41):
        for l in range(41):
            m=2*t+l+1
            if m<3:continue
            K=knots(t,l)
            for x in sorted({Q(a) for a,b in K}|{Q(m,5),Q(3*m,10),Q(m,2)}):
                seg=next(((a,b,c,d) for (a,b),(c,d) in zip(K,K[1:]) if a<=x<=c))
                a,b,c,d=seg
                val=b+(x-a)*Q(d-b,c-a)
                assert val>=min(3*x,2*x+Q(m,5),x+Q(m,2),m)
                cases+=1
    return cases

def main():
    count=block_test();trees=profiles=0
    minima={}
    for n in range(3,14):
        pmin=[n]*(n+1)
        for T in nx.nonisomorphic_trees(n):
            trees+=1
            pp=exact_profile(T)
            for k,mm in enumerate(pp):
                assert mm>=bound(n,k)
                assert cover(T,k)<=mm
                pmin[k]=min(pmin[k],mm);profiles+=1
        minima[n]=pmin
    for n in (10,):
        assert minima[n]==[bound(n,k) for k in range(n+1)]
    rng=random.Random(20261205)
    randomcases=0
    for _ in range(1500):
        n=rng.randrange(3,201)
        prufer=[rng.randrange(n) for _ in range(n-2)]
        T=nx.from_prufer_sequence(prufer)
        k=rng.randrange(n+1)
        cover(T,k);randomcases+=1
    arithmetic=0
    for n in range(3,301):
        for W in range((4*n+14)//15,n+1):
            B=max((n+2*W+2)//3,(4*n+5*W+9)//10)
            assert W<=B<=2*W
            assert bound(n,B-W)>=n-W
            assert 15*(B-1)**2<16*n*W
            arithmetic+=1
    print(f"PASS {count} block breakpoints, {trees} unlabeled trees, "
          f"{profiles} exact profiles/schedules, {randomcases} random schedules, "
          f"{arithmetic} high-delay inequalities")

def optimum_bound(n):
    assert n>=4 and n%2==0
    return max((n+3)//4, ((4*n//5)+2)//3)

def matching_cover(T):
    n=len(T);s=optimum_bound(n);r=4*n-15*s
    if r<=0:
        assert cover(T,s)>=n-s
        return "profile"
    assert 1<=r<=4
    BB=blocks(T); opts=[]
    for h,B in BB:
        A,L=arms(T,h,B); opts.append((h,A,L))
    pure5=[i for i,(h,A,L) in enumerate(opts) if len(A)==2 and not L]
    p_all=len(opts); A0=p_all+len(pure5)
    alloc=[0]*p_all
    if s<=p_all:
        alloc[:s]=[1]*s;kind="first"
    elif s<=A0:
        alloc=[1]*p_all
        for i in pure5[:s-p_all]:alloc[i]=2
        kind="slope2"
    else:
        alloc=[1]*p_all
        for i in pure5:alloc[i]=2
        D=0
        long=[]
        for i,(h,A,L) in enumerate(opts):
            k=alloc[i];t=len(A);l=len(L)
            if not l and t>=3:long.append((t-1,i))
            c=(2*t+l+1 if (not t or (not l and k>=t)) else t+l+k)
            D+=c-k
        H=max(0,n-2*s-D);long.sort()
        assert H<=len(long)
        assert sum(c for c,i in long[:H])<=s-A0
        for c,i in long[:H]:alloc[i]+=c
        kind="completion"
    S={u for (h,A,L),k in zip(opts,alloc) for u in pick(h,A,L,k)}
    M=set(S)
    for u in S:M.update(T[u])
    while len(S)<s:
        if len(M)<n:u=next(u for u in T if u not in M)
        else:u=next(u for u in T if u not in S)
        S.add(u);M.add(u);M.update(T[u])
    assert len(M)>=n-s,(n,s,len(M),kind)
    return kind

def matching_tests():
    from collections import Counter
    cases=Counter()
    for n in range(4,17,2):
        for T in nx.nonisomorphic_trees(n):
            cases[matching_cover(T)]+=1
    rng=random.Random(415)
    for _ in range(3000):
        m=rng.randrange(1,80); T=nx.path_graph(m); nxt=m
        for h in range(m):
            t=rng.randrange(1,8);l=rng.randrange(0,3)
            for _ in range(t):
                T.add_edge(h,nxt);T.add_edge(nxt,nxt+1);nxt+=2
            for _ in range(l):T.add_edge(h,nxt);nxt+=1
        if len(T)%2:T.add_edge(0,nxt)
        cases[matching_cover(T)]+=1
    print("MATCHING COVER PASS",dict(cases))

if __name__=="__main__":
    main()
    matching_tests()
