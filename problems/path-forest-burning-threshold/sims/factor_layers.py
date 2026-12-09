#!/usr/bin/env python3
"""Integer constructor for 81n bound. Hall routine shared with hall_layers."""
from collections import defaultdict, Counter
from itertools import combinations
from math import isqrt
from heapq import heapify, heappop, heappush
from random import Random
from hall_layers import hall
S=(0,1,2,5,6,7)
def order_path(w):
    pos=[i for i,x in enumerate(w) if x>0];neg=[i for i,x in enumerate(w) if x<0];zero=[i for i,x in enumerate(w) if x==0]
    P=max(w);N=-min(w);s=0;order=[];sums=[]
    while pos or neg:
        choose=pos if (2*s<=N-P and pos) or not neg else neg
        i=choose.pop();order.append(i);s+=w[i];sums.append(s)
        assert 2*abs(s)<=P+N
    order+=zero;sums+=[0]*len(zero);assert s==0
    return order,sums[:-1]
def swap_options(h,F):
    for k in (1,2):
        for X in combinations([l for l in S if l not in F],k):
            for Y in combinations(S,k):
                if sum(Y)-sum(X)==h:return X,Y
    raise AssertionError((h,F))
def layer_assignment(w):
    n=len(w);assert sum(w)==0 and max(w)-min(w)<=13
    order,flows=order_path(w);G=[list(S) for _ in w];F=()
    for k,h in enumerate(flows):
        i,j=order[k:k+2]
        if not h:F=();continue
        X,Y=swap_options(h,F)
        for a,b in zip(X,Y):G[i].remove(a);G[j].remove(b)
        G[i]+=Y;G[j]+=X;F=Y
    assert all(len(g)==6 and sum(g)==21+x for g,x in zip(G,w))
    assert Counter(sum(G,[]))=={l:n for l in S}
    return G
def factor_slots(G,q):
    n=len(G);A=[[] for _ in G];G=[g.copy() for g in G]
    def put(g,l,s):A[g].append(q+l*n+s)
    if n%2:
        i=next(i for i,g in enumerate(G) if len(set(g))>=5);T=set(G[i]);U=set(S)-T
        pairs=[]
        if U:
            l=next(iter(U));j=next(j for j,g in enumerate(G) if l in g and len(set(g))>=2)
            r=next(r for r in G[j] if r!=l);pairs.append((j,l,r));T.remove(r)
        T=sorted(T);assert len(T)%2==0
        pairs += [(i,a,b) for a,b in zip(T[::2],T[1::2])]
        assert sorted([l for j,a,b in pairs for l in (a,b)])==list(S)
        for j,a,b in pairs:
            G[j].remove(a);G[j].remove(b);put(j,a,n//2);put(j,b,n//2)
    edges=[];adj={l:[] for l in S}
    for i,g in enumerate(G):
        assert len(g)%2==0
        for a,b in zip(g[::2],g[1::2]):
            e=len(edges);edges.append((i,a,b));adj[a].append(e);adj[b].append(e)
    used=set();oriented=defaultdict(list)
    for l in S:
        v=l
        while adj[v]:
            e=adj[v].pop()
            if e in used:continue
            used.add(e);i,a,b=edges[e];u=b if a==v else a
            oriented[v,u].append(i);v=u
    assert len(used)==len(edges)
    for l in S:
        assert sum(len(oriented[l,r]) for r in S)==sum(len(oriented[r,l]) for r in S)==n//2
    def matching(k,used,ans):
        if k==len(S):return ans
        l=S[k]
        for r in S:
            if r not in used and oriented[l,r]:
                t=matching(k+1,used|{r},ans+[(l,r)])
                if t is not None:return t
        return None
    for s in range(n//2):
        match=matching(0,set(),[]);assert match is not None
        for l,r in match:
            i=oriented[l,r].pop();put(i,l,s);put(i,r,n-1-s)
    assert all(not x for x in oriented.values())
    return A
def layers(q,z):
    n=len(z);assert sum(z)==0 and max(z)-min(z)+2*n-2<14*n
    p,r=hall(z);d=[a-b for a,b in zip(p,r)];w=[(a-b)//n for a,b in zip(z,d)]
    assert max(w)-min(w)<=13
    G=factor_slots(layer_assignment(w),q)
    for i in range(n):G[i]+=[q+3*n+p[i],q+4*n+n-1-r[i]]
    assert sorted(sum(G,[]))==list(range(q,q+8*n))
    assert all(sum(g)==4*(2*q+8*n-1)+a for g,a in zip(G,z))
    return G
def parity_prefix(A):
    n=len(A);O=[i for i,x in enumerate(A) if x%2];E=[i for i,x in enumerate(A) if x%2==0];h=len(E)//2
    assert len(E)%2==0
    G=[[] for _ in A]
    for k,i in enumerate(E[:h]):G[i]=[k,n-1-k]
    for k,i in enumerate(O,h):G[i]=[k]
    assert sorted(sum(G,[]))==list(range(n))
    return G
def partition(A):
    n=len(A);L=9*n;assert sum(A)==L*L and max(A)-min(A)<=20*n-3
    P=parity_prefix(A);b=[sum(2*r+1 for r in g) for g in P]
    assert max(b)-min(b)<=2*n
    z=[(a-v-80*n)//2 for a,v in zip(A,b)]
    assert sum(z)==0 and all(2*x==a-v-80*n for x,a,v in zip(z,A,b))
    G=layers(n,z)
    for i,p in enumerate(P):G[i]+=p
    assert sorted(sum(G,[]))==list(range(L))
    assert [sum(2*r+1 for r in g) for g in G]==A
    return G
def forest(A):
    A=list(A);n=len(A);m=isqrt(sum(A));L=9*n
    assert min(A)>=81*n and sum(A)==m*m and m>=L
    G=[[] for _ in A];H=[(-a,i) for i,a in enumerate(A)];heapify(H)
    for k in range(m,L,-1):
        a,i=heappop(H);A[i]=-a-(2*k-1);assert A[i]>=0
        G[i].append(k-1);heappush(H,(-A[i],i))
    Q=partition(A)
    for i,g in enumerate(Q):G[i]+=g
    return G
def test():
    for h in range(-6,7):
        if h:
            for F in combinations(S,2):swap_options(h,F)
    rng=Random(19);counts=[0,0,0]
    for n in list(range(2,101))+[128,257,1000]:
        for t in range(10):
            z=[rng.randrange(13) for _ in range(n)];a,r=divmod(sum(z),n);w=[x-a-(i<r) for i,x in enumerate(z)]
            layer_assignment(w);factor_slots(layer_assignment(w),0);counts[0]+=1
            z=[rng.randrange(20*n-3) for _ in range(n)];a,e=divmod(81*n*n-sum(z),n);A=[a+x+(i<e) for i,x in enumerate(z)];partition(A);counts[1]+=1
            m=9*n+rng.randrange(0,6*n);A=[81*n]*n;rem=m*m-sum(A)
            if t==0:A[0]+=rem
            else:
                for i in range(n-1):
                    v=rng.randrange(rem+1);A[i]+=v;rem-=v
                A[-1]+=rem
            G=forest(A);assert sorted(sum(G,[]))==list(range(m)) and [sum(2*r+1 for r in g) for g in G]==A;counts[2]+=1
    print('swap conditions=180, layer assignments, near partitions, full forests:',counts,flush=True)
if __name__=='__main__':test()
