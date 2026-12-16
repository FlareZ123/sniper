"""Fractional shortest-path separation of exact group-lifted phase conflicts.
A group is a verified incompatibility clique; if occupied it enables an edge.
A path from an obligatory start to a forbidden state cannot have all its
edge groups occupied. The resulting signed-free integer cut is exact.
"""
from collections import defaultdict,Counter
from heapq import heappush,heappop
from itertools import combinations
from markov_returns import info
DEAD=None;HIT=()

def reduce(g,r,h,s):
    n=min(len(g),len(h));k=0
    while k<n and g[k]==h[k]:k+=1
    if k<n:return DEAD
    if len(g)==len(h):return HIT
    if len(g)>len(h):return reduce(h,s,g,r)
    return (h[k]-r,h[k+1:],s) if h[k]>=r else DEAD

def start(w,v):
    a,l,g,r=w;b,k,h,s=v
    return reduce(g,r,h,s) if (l-k)%2==0 else DEAD

def step(u,w):
    d,g,r=u;a,l,h,s=w
    return reduce(g,r,h,s) if d>=l and (d-l)%2==0 else DEAD

def best_clique(I,bad,x):
    I=sorted(set(I),key=lambda i:(-x[i],-bad[i].bit_count(),i))
    if not I:return ()
    mask=sum(1<<i for i in I);best=();value=-1
    # Multiple greedy seeds; every proposed group is checked exactly.
    for i in I[:8]:
        H=[i];m=bad[i]&mask
        for j in I:
            if m>>j&1:H.append(j);m&=bad[j]
            if not m:break
        w=sum(x[j] for j in H)
        if w>value:value=w;best=tuple(sorted(H))
    assert all(bad[i]>>j&1 for i,j in combinations(best,2))
    return best

def cut(F,V,bad,x,Y=(),Z=(HIT,),eps=1e-8):
    # Only strictly positive candidate values can be part of a path of
    # omission cost <1, except if a group also contains positive values.
    active=[i for i,v in enumerate(x) if v>eps];F=list(map(info,F));W={i:info(V[i]) for i in active};Z=set(Z)
    if not active:return None
    cost=lambda G:max(0.,1.-sum(x[i] for i in G))
    edges={};starts={};serial=0;heap=[];dist={};paths={}
    def put(s,G):
        if s is DEAD:return
        z=sum(cost(H) for H in G)
        if z>=1-eps:return
        if s not in starts or z<starts[s][0]-eps:starts[s]=(z,tuple(G))
    for u in Y:put(u,())
    for w,v in combinations(F,2):put(start(w,v),())
    single=defaultdict(set)
    for i in active:
        for w in F:
            u=start(w,W[i])
            if u is not DEAD:single[u].add(i)
    for u,I in single.items():put(u,(best_clique(I,bad,x),))
    # Pair starts lifted over all alternatives of the second factor.
    for i in active:
        G=defaultdict(list)
        for j in active:
            if i==j:continue
            u=start(W[i],W[j])
            if u is not DEAD:G[u].append(j)
        for u,I in G.items():
            H=best_clique(I,bad,x)
            if H:put(u,((i,),H))
    def push(u,d,G):
        nonlocal serial
        if d>=1-eps or d>=dist.get(u,1)-eps:return
        dist[u]=d;paths[u]=G;serial+=1;heappush(heap,(d,serial,u))
    for u,(d,G) in starts.items():push(u,d,G)
    while heap:
        d,_,u=heappop(heap)
        if d>dist[u]+eps:continue
        G=paths[u]
        if u in Z:
            H=sorted(set(G));coef=Counter(i for h in H for i in h);rhs=len(H)-1
            if not H:return ('FIXED_CONFLICT',)
            if sum(v*x[i] for i,v in coef.items())>rhs+eps:return list(sorted(coef.items())),rhs,H
            continue
        if u==HIT:raise ValueError('HIT must be forbidden')
        E=defaultdict(list);fixed=set()
        for w in F:
            v=step(u,w)
            if v is not DEAD:fixed.add(v)
        for v in fixed:push(v,d,G)
        for i in active:
            v=step(u,W[i])
            if v is not DEAD and v not in fixed:E[v].append(i)
        for v,I in E.items():
            H=best_clique(I,bad,x)
            if H:push(v,d+cost(H),G+(H,))
    return None


def selftest():
    import random,itertools
    from fast_graph import graph,valid
    from screen import bits
    random.seed(42022325);N=0
    for _ in range(50):
        F=[]
        for w in random.sample(['ab','ba','aba','aab','baa','aaab','aaba','abaa','baaa'],4):
            if valid(F+[w],3):F.append(w)
        V,bad=graph(F,3)
        if V is None:continue
        x=[random.choice((0.,.2,.35,.6,.85)) for w in V]
        # Diagnostic only: a cut must be satisfied by every tested admissible set.
        z=cut(F,V,bad,x)
        if z is None or len(z)==1:continue
        row,b,G=z;N+=1
        for _ in range(100):
            I=[]
            for i in random.sample(range(len(V)),min(12,len(V))):
                if all(not bad[i]>>j&1 for j in I) and valid(F+[V[j] for j in I+[i]],3):I.append(i)
            assert sum(v for i,v in row if i in I)<=b
    print('PASS lifted cut diagnostic',N,'cuts')
if __name__=='__main__':selftest()
