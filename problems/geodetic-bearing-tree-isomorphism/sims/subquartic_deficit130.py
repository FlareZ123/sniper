#!/usr/bin/env python3
"""Finite strictness certificate for the degree-four deficit proof.
Also a direct BFS regression of the fixed-degree central-clique transfer.
"""
from fractions import Fraction
from itertools import combinations, combinations_with_replacement
from collections import Counter, deque
import random
from subquartic_block_entropy130 import C, C2_OTHER, mul, local_factor

# states 0=leaf, 1=unary, 2=cherry, 3=noncherry binary, 4=ternary
D=(0,1,2,2,3)
K=(C[0],C[1],C[2],C2_OTHER,C[3])
def classify():
    n=0; tight=[]; strict=[]
    for d in range(4):
        for ch in combinations_with_replacement(range(5),d):
            deg=tuple(D[i] for i in ch)
            if d==2:s=2 if ch==(0,0) else 3
            else:s=(0,1,-1,4)[d]
            p=Fraction(local_factor(deg)); cases=[(p,False)]
            if d==3 and ch==(0,1,1):cases=[(p,False),(Fraction(4),True)]
            if d==3 and ch==(0,2,2):cases=[(Fraction(5,2),False)]
            if d==3 and ch==(2,2,2):cases=[(Fraction(5,4),False)]
            for q,dup in cases:
                a=mul((q,-1),*(K[i] for i in ch));b=K[s]
                ratio=(a[0]/b[0])**14*Fraction(160)**(a[1]-b[1])
                assert ratio<=1,(d,ch,q,ratio)
                expected=(d==0 or (d==1 and ch==(4,)) or
                          (d==2 and ch in [(0,0),(0,2)]) or
                          (d==3 and ((ch==(0,1,1) and not dup) or ch==(0,2,3))))
                assert (ratio==1)==expected,(d,ch,q,ratio,expected)
                (tight if ratio==1 else strict).append((d,ch,q,dup,ratio))
                n+=1
    print('strictness guards:',n,'tight',len(tight),'strict',len(strict))
    print('tight patterns:',[(d,c,str(q)) for d,c,q,_,_ in tight])
    print('largest strict ratio^14:',max(x[-1] for x in strict))
    return tight,strict

def bfs(G,r):
    p={r:-1};dist={r:0};Q=deque([r]);ways={r:1}
    while Q:
        v=Q.popleft()
        for u in G[v]:
            if u not in p:p[u]=v;dist[u]=dist[v]+1;ways[u]=ways[v];Q.append(u)
            elif dist[u]==dist[v]+1:ways[u]+=ways[v]
    assert len(p)==len(G) and all(x==1 for x in ways.values())
    T=[set() for _ in G]
    for u,v in p.items():
        if v>=0:T[u].add(v);T[v].add(u)
    return T

def code(T,r,par=-1,mark=-1):
    return (int(r==mark),tuple(sorted(code(T,u,r,mark) for u in T[r] if u!=par)))
def size_code(c):return 1+sum(map(size_code,c[1]))
def centroid(T):
    n=len(T)
    def subtree(v,p):return 1+sum(subtree(u,v) for u in T[v] if u!=p)
    return [v for v in range(n) if all(2*subtree(u,v)<=n for u in T[v])]
def path_next(T,v,r):
    if v==r:return -1
    p={r:-1};Q=deque([r])
    while Q:
        u=Q.popleft()
        for w in T[u]:
            if w not in p:p[w]=u;Q.append(w)
    return p[v]

def random_central(k,rng,cap=4):
    """Construct strict central clique with equal branch sizes and random block branches."""
    G=[set(range(k))-{v} for v in range(k)]
    branches=[{v} for v in range(k)]
    m=rng.randint(2,7)
    for i in range(k):
        while len(branches[i])<m:
            cand=[v for v in branches[i] if len(G[v])<cap]
            v=rng.choice(cand);a=rng.randint(1,min(cap-len(G[v]),m-len(branches[i])))
            new=list(range(len(G),len(G)+a));G.extend(set() for _ in new)
            for u in new:
                G[u].update({v,*new}-{u});G[v].add(u);branches[i].add(u)
    return G,branches

def test_transfer():
    rng=random.Random(13020261213);graphs=cards=0
    for k in (3,4):
        for _ in range(100):
            G,branches=random_central(k,rng);n=len(G);p=n
            H=[set(x) for x in G]+[set(range(k))]
            for i in range(k):H[i].difference_update(range(k));H[i].add(p)
            S=[]
            for i in range(k):
                Ti=bfs(G,i);assert centroid(Ti)==[i]
                S.append((0,tuple(sorted(code(Ti,u,i) for u in Ti[i] if u>=k))))
            assert sum(map(size_code,S))==n
            for r in range(n):
                T=bfs(G,r);cc=centroid(T);assert len(cc)==1;e=cc[0]
                z=path_next(T,e,r)
                off=[u for u in T[e] if u!=z]
                M=Counter(code(T,u,e) for u in off)
                cand=[]
                for s in set(S):
                    outside=Counter(S);outside[s]-=1
                    if all(M[c]>=v for c,v in outside.items()):cand.append((s,+outside))
                assert len(cand)==1 and cand[0][0]==S[e]
                out=cand[0][1].copy();sel=[]
                for u in off:
                    c=code(T,u,e)
                    if out[c]>0:out[c]-=1;sel.append(u)
                assert len(sel)==k-1
                X=[set(x) for x in T]+[{e,*sel}];X[e].add(p)
                for u in sel:X[e].remove(u);X[u].remove(e);X[u].add(p)
                assert code(X,r,mark=p)==code(bfs(H,r),r,mark=p)
                cards+=1
            assert code(bfs(H,p),p,mark=p)==(1,tuple(sorted(S)))
            graphs+=1
    print('central clique BFS transfer:',graphs,'graphs,',cards,'cards PASS')
if __name__=='__main__':
    classify();test_transfer()
