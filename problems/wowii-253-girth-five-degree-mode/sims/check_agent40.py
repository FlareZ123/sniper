#!/usr/bin/env python3
"""Independent exact certificates for WOWII 253, Agent 40.
Python standard library only.  The 30- and 20-vertex tables are from the
Agent32 proofs; search and hub-base generation here are independent.
"""
from collections import Counter
from itertools import combinations, permutations
from math import comb

W20=[[1,4,6,7,8],[0,2,9,10,11],[1,3,12,13,14],[2,5,6,15,16],[0,5,17,18,19],[3,4],[0,3],[0,13,15],[0,16],[1,16,19],[1,15,17],[1],[2,19],[2,7,17],[2],[3,7,10,19],[3,8,9,17],[4,10,13,16],[4],[4,9,12,15]]
W30=[[1,6,9,11,12,13],[0,10,14,15,16,17],[3,7,9,18,19,20],[2,6,8,10,21,22],[5,8,23,24,25,26],[4,7,11,27,28,29],[0,3],[2,5,12,15],[3,4],[0,2],[1,3],[0,5],[0,7,22,26],[0,19,21,23,29],[1],[1,7,21,24],[1,26,29],[1,18,22,23,27],[2,17,26],[2,13,24],[2],[3,13,15,26,27],[3,12,17,24,29],[4,13,17],[4,15,19,22],[4],[4,12,16,18,21],[5,17,21],[5],[5,13,16,22]]

def bits(x):
    while x:
        l=x&-x;yield l.bit_length()-1;x^=l

def verify(rows,k,S):
    n=len(rows); A=[sum(1<<j for j in r) for r in rows]
    assert all(len(set(r))==len(r) for r in rows)
    assert all(not A[i]>>i&1 and all((A[j]>>i&1)==(A[i]>>j&1) for j in range(n)) for i in range(n))
    for i,j in combinations(range(n),2):
        c=(A[i]&A[j]).bit_count();assert c<=1 and (not (A[i]>>j&1) or c==0)
    seen=1
    while True:
        nxt=seen
        for i in bits(seen):nxt|=A[i]
        if nxt==seen:break
        seen=nxt
    assert seen==(1<<n)-1
    hist=Counter(a.bit_count() for a in A)
    assert hist[k]>max(v for d,v in hist.items() if d!=k)
    s=sum(1<<i for i in S); assert all(s&a for a in A)
    for subset in combinations(range(n),k-1):
        s=sum(1<<i for i in subset)
        assert any(not (s&a) for a in A)
    print('witness',n,'edges',sum(map(int.bit_count,A))//2,'gamma_t',k,'mode',k,'histogram',sorted(hist.items()),flush=True)


def edge_add(A,i,j):
    A[i]|=1<<j;A[j]|=1<<i

def canon_hub(A,deg,labels):
    k=len(A)
    E=[(i,j) for i in range(k) for j in range(i+1,k) if A[i]>>j&1]
    def rep(p):
        return (tuple(sorted(tuple(sorted((p[i],p[j]))) for i,j in E)),
                tuple(sorted((p[i],deg[i]) for i in range(k))),
                tuple(sorted(sum(1<<p[i] for i in bits(a)) for a in labels)))
    return min(rep(p) for p in permutations(range(k)))

def all_hubs(k):
    E=list(combinations(range(k),2));seen=set()
    for mask in range(1<<len(E)):
        A=[0]*k
        for i in bits(mask):edge_add(A,*E[i])
        if 0 in A:continue
        if any((A[i]&A[j]).bit_count()>1 or (A[i]>>j&1 and A[i]&A[j]) for i,j in E):continue
        c=canon_hub(A,[0]*k,[])
        if c in seen:continue
        seen.add(c);yield A

def all_bases(k,h,d,nlo,nhi):
    seen=set()
    for A in all_hubs(k):
        # Every outside label is a nonempty hub subset, with no adjacent
        # pair and no pair already having a common neighbor inside S.
        labels=[x for x in range(1,1<<k) if x.bit_count()>=2 and all(not (A[i]>>j&1 or A[i]&A[j]) for i,j in combinations(bits(x),2))]
        pairmasks=[sum(1<<(i*k+j) for i,j in combinations(bits(x),2)) for x in labels]
        for high in combinations(range(k),h):
            lows=[i for i in range(k) if i not in high]
            from itertools import product
            for lowdeg in product(range(1,k),repeat=len(lows)):
                deg=[d]*k
                for i,t in zip(lows,lowdeg):deg[i]=t
                cap=[deg[i]-A[i].bit_count() for i in range(k)]
                if min(cap)<0:continue
                # Non-singleton labels may each occur only once.  Distinct
                # labels cannot share a pair.  Singleton counts then forced.
                def gen(j,used,ls,left):
                    if j==len(labels):
                        full=ls+[1<<i for i in range(k) for _ in range(left[i])]
                        if nlo<=k+len(full)<=nhi:
                            c=canon_hub(A,deg,full)
                            if c not in seen:
                                seen.add(c)
                                B=A[:]+[0]*len(full)
                                for v,a in enumerate(full,k):
                                    for i in bits(a):edge_add(B,i,v)
                                yield B
                        return
                    yield from gen(j+1,used,ls,left)
                    x=labels[j];p=pairmasks[j]
                    if not (p&used) and all(left[i]>0 for i in bits(x)):
                        nxt=left[:]
                        for i in bits(x):nxt[i]-=1
                        yield from gen(j+1,used|p,ls+[x],nxt)
                yield from gen(0,0,[],cap)

def completion(A,k,h,d,girth=5):
    n=len(A); V=(1<<n)-1; U=V^((1<<k)-1); cnt=[0]*(d)
    for i in range(k):
        deg=A[i].bit_count()
        if deg<d:cnt[deg]+=1
    cap=[0]+[h-1-cnt[t] for t in range(1,d)]
    if min(cap)<0:return False,0
    nodes=0
    def candidates(v,P):
        # BFS radius girth-2: no new edge may close a shorter cycle.
        r=1<<v;front=r
        for _ in range(girth-2):
            nbr=0
            for u in bits(front):nbr|=A[u]
            front=nbr&~r;r|=front
        return P&~r
    def rec(P):
        nonlocal nodes
        nodes+=1
        if not P:return True
        bounds=[];choices={}
        for v in bits(P):
            c=candidates(v,P);lo=A[v].bit_count();hi=min(d-1,lo+c.bit_count())
            if lo>hi:return False
            choices[v]=(c,lo,hi)
            bounds.append((hi,lo))
        # Independent interval-slot matching.  Earliest deadline first,
        # assign the smallest available admissible degree.  Exchange proves
        # feasibility iff this greedy matching succeeds for the intervals.
        slots=cap[:]
        for hi,lo in sorted(bounds):
            z=next((z for z in range(lo,hi+1) if slots[z]),None)
            if z is None:return False
            slots[z]-=1
        def weight(v):
            c,lo,hi=choices[v]
            return sum(comb(c.bit_count(),z-lo) for z in range(lo,hi+1) if cap[z])
        v=min(choices,key=weight);cand,lo,hi=choices[v];nxt=P^(1<<v)
        for deg in range(lo,hi+1):
            if not cap[deg]:continue
            for nb in combinations(bits(cand),deg-lo):
                added=[]
                for w in nb:
                    if not (candidates(v,1<<w)):break
                    edge_add(A,v,w);added.append(w)
                if len(added)==len(nb):
                    cap[deg]-=1
                    yes=rec(nxt)
                    cap[deg]+=1
                else:yes=False
                for w in added:A[v]^=1<<w;A[w]^=1<<v
                if yes:return True
        return False
    return rec(U),nodes

def main():
    verify(W20,5,range(5));verify(W30,6,range(6))
    total=0;nodes=0
    for k,h,d,lo,hi in [(4,4,4,12,13),(5,4,5,16,16),(5,5,5,18,19)]:
        B=list(all_bases(k,h,d,lo,hi));p=0
        for A in B:
            ok,c=completion(A,k,h,d);p+=c;assert not ok
        total+=len(B);nodes+=p
        print('excluded',k,h,d,lo,hi,'canonical_bases',len(B),'independent_nodes',p,flush=True)
    print('PASS',total,'canonical_bases',nodes,'independent_nodes',flush=True)

if __name__=='__main__':main()
