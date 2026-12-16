"""Exact diagnostics for lexicographic cone sampling. No floating point/solver."""
from itertools import combinations, permutations, product
from fractions import Fraction
from random import Random
def trees(n,E):
    out=[]
    for B in combinations(range(len(E)),n-1):
        adj=[[] for _ in range(n)]
        for k in B:
            a,b=E[k];adj[a].append(b);adj[b].append(a)
        seen={0};q=[0]
        for a in q:
            for b in adj[a]:
                if b not in seen:seen.add(b);q.append(b)
        if len(seen)==n:out.append(B)
    return out
def cutmask(n,E,T,k):
    a,b=E[k];adj=[[] for _ in range(n)]
    for e in T:
        if e==k:continue
        u,v=E[e];adj[u].append(v);adj[v].append(u)
    seen={b};q=[b]
    for u in q:
        for v in adj[u]:
            if v not in seen:seen.add(v);q.append(v)
    return sum(1<<u for u in seen)
def graph_case(name,n,E):
    Ts=trees(n,E);m=len(E);d=n-1
    cuts=[tuple(cutmask(n,E,T,k) for k in T) for T in Ts]
    masks=sorted(set(sum((list(C) for C in cuts),[])))
    ci={S:i for i,S in enumerate(masks)}
    cuts=[tuple(ci[S] for S in C) for C in cuts]
    def row(q):
        sums=[sum(q[u] for u in range(n) if S>>u&1) for S in masks]
        assert all(sums)
        return tuple(int(all(sums[i]>0 for i in C)) for C in cuts)
    def lexrow(B):
        q=[0]*n
        for i,k in enumerate(B):
            a,b=E[k];p=1<<(d-1-i);q[a]-=p;q[b]+=p
        return row(q)
    lexrows={lexrow(B) for T in Ts for B in permutations(T)}
    piv={}
    def reduce_row(r,insert=False):
        a=list(map(Fraction,r))
        for j in sorted(piv):
            if a[j]:
                k=a[j];a=[u-k*v for u,v in zip(a,piv[j])]
        if any(a):
            if not insert:return False
            j=next(i for i,u in enumerate(a) if u);piv[j]=[u/a[j] for u in a]
        return True
    for r in sorted(lexrows):assert reduce_row(r,True)
    arbitrary=set();tested=0
    for q0 in product(range(-3,4),repeat=n-1):
        q=q0+(-sum(q0),)
        if not all(sum(q[u] for u in range(n) if S>>u&1) for S in masks):continue
        arbitrary.add(row(q));tested+=1
    rng=Random(42+n+m)
    for z in range(2500):
        q0=tuple(rng.randint(-200,200) for i in range(n-1));q=q0+(-sum(q0),)
        if not all(sum(q[u] for u in range(n) if S>>u&1) for S in masks):continue
        arbitrary.add(row(q));tested+=1
    assert all(reduce_row(r) for r in arbitrary)
    print(name,'trees',len(Ts),'lex rows',len(lexrows),'rank',len(piv),'generic samples',tested,'distinct sample rows',len(arbitrary),'nonlex sample rows',len(arbitrary-lexrows),flush=True)
    return Ts
def strong(n,E,T,U):
    arcs=[E[e] for e in T]+[(E[e][1],E[e][0]) for e in U]
    for rev in (0,1):
        adj=[[] for _ in range(n)]
        for a,b in arcs:
            if rev:a,b=b,a
            adj[a].append(b)
        seen={0};Q=[0]
        for a in Q:
            for b in adj[a]:
                if b not in seen:seen.add(b);Q.append(b)
        if len(seen)<n:return False
    return True
def passive(n,E,T,order):
    s=0
    for k in T:
        M=cutmask(n,E,T,k)
        a,b=next(E[e] for e in order if ((M>>E[e][0])&1)!=((M>>E[e][1])&1))
        s+=((M>>a)&1)==1
    return s
def weak_counterexamples():
    E=[(0,2),(0,3),(1,2),(1,3)];T=(0,1,2);U=(0,2,3)
    assert [passive(4,E,B,(3,2,1,0)) for B in (T,U)]==[1,0]
    assert strong(4,E,T,U)
    def vec(B,c):
        q=[0]*4
        for e,w in zip(B,c):a,b=E[e];q[a]-=w;q[b]+=w
        return q
    assert vec(T,(2,1,2))==vec(U,(3,1,1))
    E=[(0,1),(0,2),(1,0),(2,0),(1,2),(2,1)]
    family=[(a,b) for a in (0,2) for b in (1,3)]
    for order in permutations(range(6)):
        assert sum(passive(3,E,T,order)==0 for T in family)==1
    q=(2,2,2,-3,-3);n=5
    assert all(sum(q[u] for u in range(n) if S>>u&1) for S in range(1,(1<<n)-1))
    for a,b in permutations(range(n),2):
        assert any((((S>>b)&1)-((S>>a)&1))*sum(q[u] for u in range(n) if S>>u&1)<0 for S in range(1,(1<<n)-1))
    print('single-order square, zero-only SEP, nonlex K5 witnesses PASS',flush=True)
if __name__=='__main__':
    G=[(0,1),(1,2),(2,0)];graph_case('bidirected K3',3,G+[(b,a) for a,b in G])
    G=[(i,(i+1)%4) for i in range(4)];graph_case('bidirected C4',4,G+[(b,a) for a,b in G])
    graph_case('K2,3',5,[(a,b) for a in range(2) for b in range(2,5)])
    graph_case('K3,3',6,[(a,b) for a in range(3) for b in range(3,6)])
    weak_counterexamples()
