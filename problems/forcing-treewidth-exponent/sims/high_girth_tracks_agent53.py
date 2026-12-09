from itertools import product, combinations
from collections import deque
from random import Random

def dag(n, arcs, colors):
    out=[[] for _ in range(n)]; deg=[0]*n
    for u,v in arcs:
        if colors[u]==colors[v]: out[u].append(v);deg[v]+=1
    q=deque(i for i,d in enumerate(deg) if d==0); k=0
    while q:
        u=q.popleft();k+=1
        for v in out[u]:
            deg[v]-=1
            if deg[v]==0:q.append(v)
    return k==n

def split(n,A,g):
    L=max(4,g+(g%2)); ins=[[] for _ in range(n)];outs=[[] for _ in range(n)]
    for i,(u,v) in enumerate(A):outs[u].append(i);ins[v].append(i)
    B=[];src={};dst={};owner=[];parity=[]
    for v in range(n):
        seq=[('i',i) for i in ins[v]]+[('o',i) for i in outs[v]] or [('d',None)]
        start=len(owner); m=(len(seq)-1)*L+1
        owner.extend([v]*m);parity.extend(i%2 for i in range(m))
        for i in range(start,start+m-1):B.extend([(i,i+1),(i+1,i)])
        for j,(kind,k) in enumerate(seq):
            p=start+j*L
            if kind=='i':dst[k]=p
            if kind=='o':src[k]=p
            if j+1<len(seq):B.append((p,p+L))
    B.extend((src[i],dst[i]) for i in range(len(A)))
    return len(owner),B,owner,parity

def adj(n,E):
    N=[set() for _ in range(n)]
    for u,v in E:
        assert u!=v
        N[u].add(v);N[v].add(u)
    return N

def high_girth(N,g):
    for root in range(len(N)):
        d={root:0};p={root:-1};q=deque([root])
        while q:
            u=q.popleft()
            if 2*d[u]>=g:continue
            for v in N[u]:
                if v not in d:d[v]=d[u]+1;p[v]=u;q.append(v)
                elif p[u]!=v and p[v]!=u and d[u]+d[v]+1<g:return False
    return True

def tracks(n,A,g):
    ell=max(3,g if g%2 else g+1); t=ell+5
    E=[(v*t+j,v*t+j+1) for v in range(n) for j in range(t-1)]
    E.extend((u*t+2+ell,v*t+2) for u,v in A)
    return adj(n*t,E),t

def closure(N,seed,D=False):
    blue=set(seed); cnt=[len(nei-blue) for nei in N];q=deque(i for i in range(len(N)) if (i in blue and cnt[i]==1) or (D and i not in blue and cnt[i]==0))
    def color(v):
        if v in blue:return
        blue.add(v)
        if cnt[v]==1:q.append(v)
        for w in N[v]:
            cnt[w]-=1
            if (w in blue and cnt[w]==1) or (D and w not in blue and cnt[w]==0):q.append(w)
    while q:
        u=q.popleft()
        if u in blue and cnt[u]==1:color(next(iter(N[u]-blue)))
        elif D and u not in blue and cnt[u]==0:color(u)
    return len(blue)==len(N)

def check(n,A,g,split_check=True):
    N,t=tracks(n,A,g)
    for c in product(range(2),repeat=n):
        assert dag(n,A,c)==closure(N,[v*t+(t-1)*c[v] for v in range(n)])
    if not split_check:return
    m,B,owner,parity=split(n,A,g);assert len(set(B))==len(B)
    for v in range(m):
        assert sum(u==v for u,w in B)<=4
        assert sum(w==v for u,w in B)<=4
    assert high_girth(adj(2*m,[(2*u,2*v+1) for u,v in B]),g)
    H,s=tracks(m,B,g);assert high_girth(H,g);assert max(map(len,H),default=0)<=6
    for c in product(range(2),repeat=n):
        ext=[c[v]^p for v,p in zip(owner,parity)]
        assert dag(n,A,c)==dag(m,B,ext)
        assert dag(m,B,ext)==closure(H,[v*s+(s-1)*ext[v] for v in range(m)])

def corona(N):
    n=len(N);return [set(row)|{n+i} for i,row in enumerate(N)]+[{i} for i in range(n)]

if __name__=='__main__':
    for n in range(1,5):
        edges=[(u,v) for u in range(n) for v in range(n) if u!=v]
        for bits in range(1<<len(edges)):
            A=[e for i,e in enumerate(edges) if bits>>i&1]
            check(n,A,5,split_check=n<=3)
    rng=Random(53)
    for _ in range(20):
        n=rng.randrange(4,8);A=[(u,v) for u in range(n) for v in range(n) if u!=v and rng.random()<.25]
        check(n,A,7)
    for n in range(1,5):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            N=adj(n,[e for i,e in enumerate(pairs) if mask>>i&1]);C=corona(N)
            opt=min(k for k in range(n+1) if any(closure(N,s) for s in combinations(range(n),k)))
            optC=min(k for k in range(n+1) if any(closure(C,s,True) for s in combinations(range(2*n),k)))
            assert opt==optC
    print('PASS 4165 directed graphs of orders 1..4; all 69 order <=3 split lifts; 20 seeded-random larger split lifts; 75 coronas.')
