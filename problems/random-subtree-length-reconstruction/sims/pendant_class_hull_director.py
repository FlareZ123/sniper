from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations
from random import Random


def data(edges,n):
    adj=defaultdict(list); paths={}; dist={}
    for i,(a,b,w) in enumerate(edges):
        adj[a].append((b,i,w)); adj[b].append((a,i,w))
    for a in range(n):
        stack=[(a,-1,set(),0)]
        while stack:
            x,prev,path,d=stack.pop()
            if x<n and a<x: paths[a,x]=path; dist[a,x]=d
            for y,j,w in adj[x]:
                if y!=prev: stack.append((y,x,path|{j},d+w))
    X=set(range(n))
    def hull(S):
        return sum(edges[i][2] for i in set().union(*(paths[e] for e in combinations(sorted(S),2))))
    def hist(S): return Counter(dist[e] for e in combinations(sorted(S),2))
    L=hull(X); p={x:L-hull(X-{x}) for x in X}; c=Counter(p.values())
    R=defaultdict(Counter); row=defaultdict(Counter); Y=defaultdict(lambda:defaultdict(Counter))
    for x in X:
        R[p[x]].update(hist(X-{x}))
        for y in X-{x}:
            b=L-hull(X-{x,y}); row[p[x]][b]+=1; Y[b][p[x]].update(hist(X-{x,y}))
    return L,p,c,hist(X),R,row,Y,dist


def recover(L,p_unused,c,P,R,row,Y,dist_unused):
    labs=sorted(c); U=[a for a in labs if c[a]==1]; H=[a for a in labs if c[a]>1]
    assert len(U)>=2
    base={a:Counter({a+b:c[a]*(c[b]-(a==b)) for b in labs if c[b]>(a==b)}) for a in labs}
    def delta(a,b): return {k:a[k]-b[k] for k in a.keys()|b.keys() if a[k]!=b[k]}
    ex={}
    for a in U:
        d=delta(row[a],base[a])
        if not d: continue
        assert sorted(d.values())==[-1,1]
        old=next(k for k in d if d[k]==-1); new=next(k for k in d if d[k]==1)
        q=old-a; key=tuple(sorted((a,q))); assert new>old and q in c
        assert key not in ex or ex[key]==new; ex[key]=new
    for a in H:
        pred=base[a].copy()
        for (u,v),b in ex.items():
            if a in (u,v): pred[u+v]-=1; pred[b]+=1
        if delta(row[a],pred): return None
    G=defaultdict(list)
    for i,a in enumerate(labs):
        for b in labs[i:]:
            cnt=c[a]*c[b] if a!=b else c[a]*(c[a]-1)//2
            if (a,b) in ex: G[ex[a,b]].append((a,b)); cnt-=1
            if cnt: G[a+b].append((a,b))
    ds=sorted(P); E=defaultdict(Counter)
    for b,es in G.items():
        V=sorted(set(v for e in es for v in e)); k=len(es)
        A=[[F((x==u)+(x==v)) for u,v in es]+[F(Y[b][x][d]) for d in ds] for x in V]
        for j in range(k):
            pivot=next((i for i in range(j,len(A)) if A[i][j]),None)
            if pivot is None: return None
            A[j],A[pivot]=A[pivot],A[j]; t=A[j][j]; A[j]=[z/t for z in A[j]]
            for i in range(len(A)):
                if i!=j and A[i][j]:
                    t=A[i][j]; A[i]=[x-t*y for x,y in zip(A[i],A[j])]
        assert all(not any(r) for r in A[k:])
        for j,e in enumerate(es): E[e].update({d:A[j][k+i] for i,d in enumerate(ds)})
    def cross(a,b):
        e=tuple(sorted((a,b))); out=Counter()
        for d in ds:
            v=c[a]*c[b]*P[d]-c[b]*R[a][d]-c[a]*R[b][d]+E[e][d]
            assert v>=0 and v.denominator==1
            if v: out[d]=int(v)
        assert sum(out.values())==c[a]*c[b]
        return out
    metric={}
    for a,b in combinations(U,2):
        v=cross(a,b); assert sum(v.values())==1; metric[a,b]=next(iter(v))
    def d(a,b): return 0 if a==b else metric[tuple(sorted((a,b)))]
    # Reconstruct the integral lattice of the singleton hull from its leaf metric only.
    V=set()
    for a,b in combinations(U,2):
        D=d(a,b)
        for t in range(D+1):
            w=tuple((d(a,x)+d(b,x)-D)//2+abs(t-(d(a,x)-d(b,x)+D)//2) for x in U)
            V.add(w)
    def vd(a,b): return max(abs(x-y) for x,y in zip(a,b))
    adj={v:set() for v in V}
    for a,b in combinations(V,2):
        if vd(a,b)==1: adj[a].add(b); adj[b].add(a)
    assert sum(map(len,adj.values()))==2*(len(V)-1)
    if L!=len(V)-1+sum(c[q]*q for q in H): return None
    attach={}
    for q in H:
        # Invert the boundary distance marginals by pruning unit leaf edges.
        marg={tuple(d(x,u) for u in U):Counter({t-q:m for t,m in cross(x,q).items()}) for x in U}
        T={v:ns.copy() for v,ns in adj.items()}; ans=Counter()
        while T:
            v=next(x for x,ns in T.items() if len(ns)<=1); h=marg.pop(v)
            m=h[0]
            if m: ans[v]=m
            for x in marg:
                marg[x][vd(x,v)]-=m; assert marg[x][vd(x,v)]>=0
            if T[v]:
                u=next(iter(T[v])); T[u].remove(v)
                if len(T[u])<=1 and u not in marg:
                    marg[u]=Counter({k-1:z for k,z in h.items() if k>=1 and z})
            del T[v]
        assert sum(ans.values())==c[q]; attach[q]=ans
    return U,metric,attach


def generate(n,rng,kind):
    m=rng.randrange(2,n//2+1)
    core=[(i,rng.randrange(i)) if kind==1 else (i,i-1) for i in range(1,m)]
    deg=Counter(v for e in core for v in e); leaves=[]
    min_deg=4 if kind==1 else 3
    for i in range(m):
        for j in range(max(0,min_deg-deg[i])): leaves.append(i)
    while len(leaves)<n: leaves.append(rng.randrange(m))
    n=len(leaves); w=[rng.randrange(1,4) for _ in leaves]
    for i in range(m):
        if deg[i]==1: w[leaves.index(i)]=100+i
    es=[(n+a,n+b,rng.randrange(1,6)) for a,b in core]
    es.extend((i,n+a,w[i]) for i,a in enumerate(leaves)); return es,n

if __name__=='__main__':
    rng=Random(20261203); count=0; repeated=0
    for kind in (0,1):
        for n in range(6,13):
            for _ in range(30):
                es,N=generate(n,rng,kind); dat=data(es,N); out=recover(*dat)
                assert out is not None
                U,metric,attach=out; _,p,c,_,_,_,_,dist=dat
                ids={p[x]:x for x in p if c[p[x]]==1}
                def d(x,y): return dist[tuple(sorted((x,y)))]
                assert metric=={(a,b):d(ids[a],ids[b]) for a,b in combinations(U,2)}
                for q,A in attach.items():
                    want=Counter(tuple(d(x,ids[a])-q for a in U) for x in p if p[x]==q)
                    assert A==want
                repeated+=sum(c[q]>1 for q in c); count+=1
    print(f'{count} trees PASS; {repeated} repeated pendant classes recovered from exact marginals')
