import random,itertools,collections
from math import ceil
from functools import reduce

def bfs(g,src):
    n=len(g); d=[n+1]*n;d[src]=0;q=collections.deque([src])
    while q:
        u=q.popleft()
        for v in g[u]:
            if d[v]>d[u]+1:d[v]=d[u]+1;q.append(v)
    return d

def masks(g):
    return [[sum(1<<j for j,z in enumerate(d) if z<=r) for r in range(len(g))] for d in map(lambda x:bfs(g,x),range(len(g)))]

def check(g,edges,w):
    U=(1<<len(g))-1; adj=[sum(1<<v for v in a) for a in g]; F=[(x,x) for x in set(edges) if x];D=0;P=[];k=ceil(w/2)
    while F:
        e,t=min(F,key=lambda pair:pair[1].bit_count())
        if t.bit_count()<=k:
            D|=t;P.append(e);F=[(a,b) for a,b in F if not b&t];continue
        a=next(i for i in range(len(g)) if U>>i&1 and all(not (adj[i]&U&~((1<<v)|adj[v])) for v in g[i] if U>>v&1))
        bit=1<<a;G=[(e,t&~bit) for e,t in F]; assert all(t for e,t in G)
        for (_,t),(_,u) in itertools.combinations(F,2):assert bool(t&u)==bool(t&u&~bit),(g,F,a,t,u)
        U&=~bit;F=G
    assert all(D&e for e in edges if e)
    assert all(not a&b for a,b in itertools.combinations(P,2));assert D.bit_count()<=k*len(P)
    return D,P

def clique_iso(g,qs,w,r):
    B=masks(g);U=(1<<len(g))-1;adj=[sum(1<<v for v in a) for a in g];balls=[row[r] for row in B];active=list(qs);D=0;P=[]
    while active:
        X={v for q in active for v in q}; bu=[reduce(int.__or__,(balls[v] for v in q),0)&U for q in active]
        v=min(X,key=lambda v:(balls[v]&U).bit_count());E=balls[v]&U
        if E.bit_count()==1:
            D|=E;P.append(v);active=[q for q,b in zip(active,bu) if not E&b];continue
        a=next(i for i in range(len(g)) if U>>i&1 and all(not (adj[i]&U&~((1<<j)|adj[j])) for j in g[i] if U>>j&1)); bit=1<<a
        for x in X:
            for b in bu:
                assert bool(b&balls[x]&U)==bool(b&balls[x]&U&~bit),(g,qs,r,U,a,x,b)
        U&=~bit
    assert all(any(D&balls[v] for v in q) for q in qs)
    assert all(not balls[v]&balls[u] for u,v in itertools.combinations(P,2));assert D.bit_count()<=len(P)
    return D,P

def randchordal(rng,n,w):
    g=[set() for _ in range(n)];cliques=[()]
    for i in range(n):
        c=rng.choice(cliques);N=tuple(v for v in c if rng.random()<0.8)[:w-1]
        for v in N:g[v].add(i);g[i].add(v)
        cliques.append(N+(i,))
    return g,cliques

def extremal(w,t,r):
    k=ceil(w/2); C=tuple(range(2*k-1));g=[set(C)-{i} for i in C];qs=[]
    def add(N):
        i=len(g);g.append(set(N))
        for v in N:g[v].add(i)
        return i
    for S in itertools.combinations(C,k):
        a=add(S)
        for _ in range(r-2):a=add([a])
        q=[]
        for _ in range(t):q.append(add([a]+q))
        qs.append(q)
    return g,qs,C,k
if __name__=='__main__':
    rng=random.Random(384317);cnt=0;fcnt=0
    for n in range(1,21):
        for _ in range(120):
            w=rng.randint(1,min(n,6));g,cl=randchordal(rng,n,w);B=masks(g);w=max(map(len,cl));edges=[];base=[]
            for _ in range(20):
                Q=rng.choice(cl[1:]);r=rng.randrange(min(6,n));e=0
                for v in Q:e|=B[v][r]
                base.append(e)
            for _ in range(30):
                e=rng.choice(base)
                for _ in range(rng.randrange(3)):e&=rng.choice(base)
                if e:edges.append(e)
            check(g,edges,w);cnt+=1
            qs=[q for q in cl if len(q)==w]
            for r in range(min(n,4)):clique_iso(g,qs,w,r);fcnt+=1
    print('random ball/intersection deletion tests',cnt,'full-clique tests',fcnt)
    for w in range(2,8):
        for t in range(1,w):
            for r in range(2,5):
                g,Q,C,k=extremal(w,t,r);B=masks(g)
                assert max(max(bfs(g,v)) for v in range(len(g)))<=2*r
                N=[reduce(int.__or__,(B[v][r] for v in q),0) for q in Q]
                assert all((sum(1<<v for v in C[:k]))&B[x][r] for x in range(len(g)))
                assert all(sum(bool(m>>v&1) for m in N)<=1 for v in range(len(C),len(g)))
                assert {m&((1<<len(C))-1) for m in N}=={sum(1<<v for v in s) for s in itertools.combinations(C,k)}
    print('extremal radius >=2 examples passed',sum(w-1 for w in range(2,8))*3)
