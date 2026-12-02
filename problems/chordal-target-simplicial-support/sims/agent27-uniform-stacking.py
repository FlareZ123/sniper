"""Constructive certificate/cover diagnostic for the uniform-cost stacking theorem.
Standard library, deterministic seed. A terminal witness only certifies the strict
size/potential bound; it is NOT a certificate of unsolvability below the threshold.
"""
from collections import deque
from functools import lru_cache
import random

def distances(adj):
    n=len(adj);ds=[]
    for s in range(n):
        d=[n+1]*n;d[s]=0;todo=deque([s])
        while todo:
            v=todo.popleft()
            for w in adj[v]:
                if d[w]>n:d[w]=d[v]+1;todo.append(w)
        assert max(d)<=n-1
        ds.append(d)
    return ds

def selection(dag,levels,E,t):
    reach={}
    for f in E:
        todo=[f];seen={f};par={}
        for v in todo:
            for w in dag[v]:
                if w not in seen:seen.add(w);par[w]=v;todo.append(w)
        reach[f]=(seen,par);assert t in seen
    def prefix(f,u):
        ans=[u];par=reach[f][1]
        while ans[-1]!=f:ans.append(par[ans[-1]])
        return ans[::-1]
    group=set(E);p=t;suffix=[t];paths=[]
    while levels[p]:
        sets={f:frozenset(u for u in reach[f][0] if p in dag[u]) for f in group}
        assert all(sets.values())
        U=min(sets.values(),key=lambda z:(len(z),tuple(sorted(z))))
        keep={f for f in group if sets[f]==U}
        for f in sorted(group-keep):
            u=min(sets[f]-U);paths.append(prefix(f,u)+suffix)
        group=keep;p=min(U);suffix=[p]+suffix
    assert group=={p};s=p;P=suffix
    parent={}
    for path in paths+[P]:
        for v,w in zip(path,path[1:]):parent[v]=w
    for v,w in zip(P,P[1:]):parent[v]=w
    assert set(E)<=parent.keys()
    assert all(v not in reach[s][0] for v in parent if v not in P)
    assert all(levels[w]==levels[v]+1 for v,w in parent.items())
    return s,P,parent

def analyze(adj,q,D,C,stats=None):
    n=len(adj);ds=distances(adj);W=[sum(D[v]*q**ds[s][v] for v in range(n)) for s in range(n)]
    originalF={v for v in range(n) if C[v]>D[v]}
    if all(c>=d for c,d in zip(C,D)):return True,None
    if not originalF:return False,None
    F=set(originalF);labels=[[q**min(ds[f][v] for f in F)]*C[v] for v in range(n)]
    M=sum(map(sum,labels))
    def tick(k):
        if stats is not None:stats[k]=stats.get(k,0)+1
    while True:
        assert F=={v for v in range(n) if len(labels[v])>D[v]} and F<=originalF
        assert sum(map(sum,labels))==M
        assert all(all(0<=a<=q**min(ds[f][v] for f in F) for a in labels[v]) for v in range(n))
        thin=[v for v in range(n) if len(labels[v])<D[v]]
        if not thin:return True,None
        d,t=min((min(ds[f][v] for f in F),v) for v in thin)
        E={f for f in F if ds[f][t]==d}
        levels={v:d-ds[v][t] for v in range(n) if min(ds[f][v] for f in E)+ds[v][t]==d}
        dag={v:sorted(w for w in adj[v] if w in levels and levels[w]==levels[v]+1) for v in levels}
        assert all(min(ds[f][v] for f in F)==i for v,i in levels.items())
        s,P,par=selection(dag,levels,E,t)
        values={};orig=[];nextid=0
        for row in labels:
            ids=[]
            for value in row:values[nextid]=value;ids.append(nextid);nextid+=1
            orig.append(ids)
        ids=[row[:] for row in orig];moves={};seq=[]
        for v in sorted(par,key=lambda v:(levels[v],v)):
            w=par[v]
            while len(ids[v])>=q:
                used=tuple(ids[v][-q:]);del ids[v][-q:]
                new=nextid;nextid+=1;values[new]=sum(values[u] for u in used)
                assert values[new]<=q**levels[w]
                ids[w].append(new);moves[new]=(v,w,used);seq.append(new)
        incoming=ids[t][len(orig[t]):]
        if incoming:
            tick('successful ancestry')
            wanted=set();todo=[incoming[0]]
            while todo:
                u=todo.pop()
                if u in moves and u not in wanted:wanted.add(u);todo.extend(moves[u][2])
            actual=[set(row) for row in orig]
            for new in seq:
                if new in wanted:
                    v,w,used=moves[new];assert set(used)<=actual[v]
                    actual[v].difference_update(used);actual[w].add(new)
            nxt=[[values[u] for u in row] for row in actual]
            assert all(len(nxt[v])<=len(labels[v]) for v in range(n) if v!=t)
            assert len(nxt[t])==len(labels[t])+1<=D[t]
            newF={v for v in F if len(nxt[v])>D[v]}
            assert sum(map(sum,nxt))==M
            labels=nxt
            if not newF:
                if all(len(labels[v])>=D[v] for v in range(n)):return True,None
                f=min(F);assert M<W[f];tick('successful terminal');return False,f
            F=newF
        else:
            assert all(len(ids[v])<q for v in par)
            other=F-E
            if not other:
                assert M<W[s];tick('blocked terminal');return False,s
            tick('blocked retirement')
            for v in par:
                i=levels[v];assert min(ds[f][v] for f in other)>=i+1
                mass=sum(values[u] for u in ids[v]);count=min(len(ids[v]),D[v])
                labels[v]=([mass]+[0]*(count-1)) if count else []
                assert count or mass==0
                assert mass<q**min(ds[f][v] for f in other)
            F=other

def literal(adj,q,D):
    @lru_cache(None)
    def solve(C):
        if all(c>=d for c,d in zip(C,D)):return True
        if sum(C)<sum(D):return False
        for v in range(len(adj)):
            if C[v]>=q:
                for w in adj[v]:
                    p=list(C);p[v]-=q;p[w]+=1
                    if solve(tuple(p)):return True
        return False
    return solve

def random_graph(rng,n,directed):
    adj=[set() for _ in range(n)];order=list(range(n));rng.shuffle(order)
    if directed:
        for v,w in zip(order,order[1:]+order[:1]):adj[v].add(w)
    else:
        for i in range(1,n):
            v,w=order[i],rng.choice(order[:i]);adj[v].add(w);adj[w].add(v)
    for v in range(n):
        for w in range(n):
            if v!=w and rng.random()<.20:
                adj[v].add(w)
                if not directed:adj[w].add(v)
    return adj

def main():
    rng=random.Random(274932);stats={};small=0;bad=0;threshold=0
    for directed in (False,True):
        for n in range(2,7):
            for j in range(25):
                adj=random_graph(rng,n,directed);q=rng.randint(2,6);D=tuple(rng.randint(1,4) for _ in range(n))
                ds=distances(adj);W=[sum(D[v]*q**ds[s][v] for v in range(n)) for s in range(n)]
                solve=literal(adj,q,D)
                for _ in range(40):
                    C=tuple(rng.randint(0,6) for _ in range(n));a,f=analyze(adj,q,D,C,stats);truth=solve(C);small+=1
                    assert not a or truth
                    if not truth:
                        bad+=1;assert not a
                        F=[v for v in range(n) if C[v]>D[v]]
                        if F:assert f in F and sum(C[v]*q**min(ds[u][v] for u in F) for v in range(n))<W[f]
                for _ in range(2):
                    A=[v for v in range(n) if rng.random()<.6] or [rng.randrange(n)]
                    T=max(W[v] for v in A);C=[0]*n
                    cuts=sorted([0,T]+[rng.randint(0,T) for _ in range(len(A)-1)])
                    for i,v in enumerate(A):C[v]=cuts[i+1]-cuts[i]
                    assert sum(C)==T and analyze(adj,q,D,C,stats)[0];threshold+=1
    print(small,'literal comparisons;',bad,'unsolvable cases;',threshold,'threshold constructions;',stats,'PASS')
if __name__=='__main__':main()
