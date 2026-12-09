"""Independent local adjacency certificate and recognition diagnostics.
Python 3 standard library only. Not a finite-graph premise of the theorem.
"""
from itertools import combinations
from random import Random

def cycle(k):
    g=[set() for _ in range(k)]
    for i in range(k):
        g[i].add((i+1)%k);g[(i+1)%k].add(i)
    return g

def line_complete(k):
    pairs=list(combinations(range(k),2));n=len(pairs)
    return [{j for j in range(n) if j!=i and set(pairs[i])&set(pairs[j])} for i in range(n)]

def blow(g, mult):
    labels=[i for i,m in enumerate(mult) for _ in range(m)]
    return [{j for j,x in enumerate(labels) if j!=i and (x==labels[i] or x in g[labels[i]])} for i in range(len(labels))]

def quotient(g):
    groups={}
    for v,row in enumerate(g):groups.setdefault(frozenset(row|{v}),[]).append(v)
    reps=[v[0] for v in groups.values()]
    return [{j for j,w in enumerate(reps) if w in g[v]} for v in reps]

def bipartition(g):
    color={}
    for v in range(len(g)):
        if v in color:continue
        color[v]=0;q=[v]
        for u in q:
            for w in g[u]:
                if w not in color:color[w]=1-color[u];q.append(w)
                elif color[w]==color[u]:return None
    return color

def triangular(g):
    n=len(g);k=7
    while k*(k-1)//2<n:k+=2
    if k*(k-1)//2!=n or any(len(row)!=2*(k-2) for row in g):return False
    N=sorted(g[0]);cn=[{j for j,w in enumerate(N) if i!=j and w not in g[v]} for i,v in enumerate(N)]
    c=bipartition(cn)
    if c is None:return False
    U=[N[i] for i in range(len(N)) if c[i]==0];W=[N[i] for i in range(len(N)) if c[i]==1]
    if len(U)!=k-2 or len(W)!=k-2:return False
    if any(v!=w and w not in g[v] for group in (U,W) for v in group for w in group):return False
    pair={0:frozenset([0,1])};used=set()
    for i,v in enumerate(U,2):
        mates=set(W)&g[v]
        if len(mates)!=1:return False
        w=next(iter(mates))
        if w in used:return False
        used.add(w);pair[v]=frozenset([0,i]);pair[w]=frozenset([1,i])
    for x in set(range(n))-pair.keys():
        a={next(iter(pair[v]-{0})) for v in U if v in g[x]}
        b={next(iter(pair[w]-{1})) for w in W if w in g[x]}
        if len(a)!=2 or a!=b:return False
        pair[x]=frozenset(a)
    if len(set(pair.values()))!=n:return False
    return all((j in g[i])==bool(pair[i]&pair[j]) for i in range(n) for j in range(i))

def family(g):
    n=len(g)
    if n<3:return 0
    if all(len(row)==n-1 for row in g):return 1
    f=[set(range(n))-row-{i} for i,row in enumerate(g)]
    if all(not f[i]&f[j] for i in range(n) for j in f[i]) and all(f[i]&f[j] for i in range(n) for j in range(i) if j not in f[i]) and bipartition(f) is None:return 2
    q=quotient(g);k=len(q)
    if k>=7 and k%2 and all(len(row)==2 for row in q):
        seen={0};queue=[0]
        for v in queue:
            for w in q[v]-seen:seen.add(w);queue.append(w)
        if len(seen)==k:return 3
    if triangular(q):return 4
    return 0

def local_cases():
    k=7
    def d(i,j):return min((i-j)%k,(j-i)%k)
    def support(p):return {j for i in p for j in (i,(i+1)%k)}
    def clique(s):return all(d(i,j)==1 for i,j in combinations(s,2))
    expected={(0,1):{(2,3),(5,6)},(0,2):{(1,3),(1,6)}}
    n=0
    for a in expected:
        survivors=set()
        for b in combinations(set(range(k))-set(a),2):
            b=tuple(sorted(b))
            if d(*b)>2:continue
            if clique(support(a)-support(b)) and clique(support(b)-support(a)):
                survivors.add(b)
                avail=set(range(k))-set(a)-set(b)
                assert any(u!=v and d(a[0],u)>=3 and d(a[1],v)>=3 for u in avail for v in avail)
                n+=1
        assert survivors==expected[a],(a,survivors)
    return n

if __name__=='__main__':
    assert local_cases()==4
    rng=Random(31120); tested=0
    for k in range(7,18,2):
        for code,base in [(3,cycle(k)),(4,line_complete(k))]:
            for _ in range(10):
                m=[rng.randint(1,3) for _ in base];g=blow(base,m)
                assert family(g)==code
                q=quotient(g);assert len(q)==len(base)
                tested+=1
    for k in range(3,10):
        assert family([set(range(k))-{v} for v in range(k)])==1
    for k in (1,2,3,4):
        labels=[v for v in range(5) for _ in range(k)]; n=len(labels)
        f=[{j for j,w in enumerate(labels) if (w-labels[i])%5 in (1,4)} for i in range(n)]
        assert family([set(range(n))-row-{i} for i,row in enumerate(f)])==2
    print(f'PASS: 4 C7 witness cases, {tested} nonuniform cycle/triangular blowups, 11 small/complement controls')
