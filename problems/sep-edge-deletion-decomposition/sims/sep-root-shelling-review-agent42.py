"""Independent exact diagnostic for root-directed shellings (Agent 42)."""
from collections import defaultdict
from itertools import product, combinations
from random import Random
import heapq
def prufer_edges(seq,n):
    deg=[1]*n
    for a in seq:deg[a]+=1
    leaves=[i for i in range(n) if deg[i]==1];heapq.heapify(leaves)
    edges=[]
    for a in seq:
        b=heapq.heappop(leaves);edges.append((b,a));deg[a]-=1
        if deg[a]==1:heapq.heappush(leaves,a)
    edges.append(tuple(leaves));return edges
def depths(T,n,root):
    adj=[[] for _ in range(n)]
    for a,b in T:adj[a].append(b);adj[b].append(a)
    d=[-1]*n;d[root]=0;q=[root]
    for a in q:
        for b in adj[a]:
            if d[b]<0:d[b]=d[a]+1;q.append(b)
    assert len(q)==n
    return d
def potential(T,n,root):
    d=depths(T,n,root);v=[0]*(n-1)
    for a,b in T:
        assert abs(d[a]-d[b])==1
        v[min(d[a],d[b])]+=1 if d[a]>d[b] else -1
    return tuple(v)
def near_component(F,n,root):
    adj=[[] for _ in range(n)]
    for a,b in F:adj[a].append(b);adj[b].append(a)
    near={root};q=[root]
    for a in q:
        for b in adj[a]:
            if b not in near:near.add(b);q.append(b)
    return near
def all_tree_exchanges(n):
    checked=0;trees=0
    for seq in product(range(n),repeat=n-2):
        E=prufer_edges(seq,n)
        for signs in product((False,True),repeat=n-1):
            T=frozenset((b,a) if sign else (a,b) for (a,b),sign in zip(E,signs));trees+=1
            p=potential(T,n,0)
            for e in T:
                F=T-{e};near=near_component(F,n,0)
                if e[0] not in near:continue
                assert e[1] not in near
                for u in range(n):
                    if u in near:continue
                    for v in near:
                        U=F|{(u,v)}
                        assert potential(U,n,0)>p
                        checked+=1
    return trees,checked
def directed_path(T,a,b,n):
    adj=[[] for _ in range(n)]
    for u,v in T:adj[u].append(v)
    prev={a:None};q=[a]
    for u in q:
        for v in adj[u]:
            if v not in prev:prev[v]=u;q.append(v)
    if b not in prev:return None
    E=set();v=b
    while v!=a:u=prev[v];E.add((u,v));v=u
    return frozenset(E)
def complete_fan(n,seed):
    C=frozenset((i,(i+1)%n) for i in range(n))
    fan={C-{e} for e in C}
    new=[e for e in product(range(n),repeat=2) if e[0]!=e[1] and e not in C]
    Random(seed).shuffle(new)
    for a,b in new:
        path=None
        for T in fan:
            p=directed_path(T,a,b,n)
            if p is None:continue
            if path is None:path=p
            else:assert p==path
        assert path and len(path)>=2
        containing={T for T in fan if path<=T}
        fan-=containing
        fan|={T-{e}|{(a,b)} for T in containing for e in path}
    return fan
def subsets(T):
    E=tuple(T)
    for k in range(len(E)+1):
        yield from map(frozenset,combinations(E,k))
def oriented_fan(fan,n,root,complete=True,heights=None):
    ridges=defaultdict(list)
    for T in fan:
        for e in T:ridges[T-{e}].append((T,e))
    out={T:[] for T in fan};restriction={T:set() for T in fan}
    for F,L in ridges.items():
        assert len(L) in (1,2)
        near=near_component(F,n,root)
        if len(L)==1:
            assert not complete
            T,e=L[0]
            assert e[0] not in near and e[1] in near
            continue
        (T,e),(U,f)=L
        if e[0] not in near:T,U,e,f=U,T,f,e
        assert e[0] in near and e[1] not in near
        assert f[0] not in near and f[1] in near
        assert potential(T,n,root)<potential(U,n,root)
        if heights is not None:assert heights[T]<=heights[U]
        out[T].append(U);restriction[T].add(e)
    faces=defaultdict(int)
    for T in fan:
        for F in subsets(T):faces[F]+=restriction[T]<=F
    assert all(v==1 for v in faces.values())
    order=sorted(fan,key=lambda T:((heights[T] if heights else 0),potential(T,n,root),tuple(sorted(T))),reverse=True)
    seen=set()
    for T in order:
        for F in subsets(T):
            assert (F not in seen)==(restriction[T]<=F)
        seen.update(subsets(T))
    return out, len(faces),len(ridges)
def test_fans():
    totals=[0]*5
    for n in range(4,8):
        for seed in range(6):
            fan=complete_fan(n,seed)
            for root in range(n):
                out,nf,nr=oriented_fan(fan,n,root)
                totals[0]+=1;totals[1]+=len(fan);totals[2]+=nf;totals[3]+=nr
                rng=Random(10000*n+100*seed+root)
                initial=rng.sample(sorted(fan,key=lambda T:tuple(sorted(T))),3)
                selected=set(initial);queue=list(initial)
                for T in queue:
                    for U in out[T]:
                        if U not in selected:selected.add(U);queue.append(U)
                oriented_fan(selected,n,root,complete=False)
                totals[4]+=len(selected)<len(fan)
    return totals
def tree_sep(n,edges,i,j):
    fan=set();heights={}
    for signs in product((False,True),repeat=n-1):
        T=frozenset((b,a) if sign else (a,b) for (a,b),sign in zip(edges,signs))
        adj=[[] for _ in range(n)]
        for a,b in T:adj[a].append((b,-1));adj[b].append((a,1))
        p={j:0};q=[j]
        for a in q:
            for b,d in adj[a]:
                if b not in p:p[b]=p[a]+d;q.append(b)
        if p[i]>1:fan.add(T);heights[T]=p[i]
    assert fan
    layers=sorted(set(heights.values()),reverse=True)
    for lev in layers:
        subset={T for T in fan if heights[T]>=lev}
        oriented_fan(subset,n,j,complete=False,heights=heights)
    return len(fan),layers
if __name__=='__main__':
    for n in range(2,7):print('all-tree exchanges',n,all_tree_exchanges(n),flush=True)
    print('stellar complete fans',test_fans(),flush=True)
    for n in range(4,12):print('path SEP',n,tree_sep(n,[(i,i+1) for i in range(n-1)],0,n-1),flush=True)
    print('branched SEP',tree_sep(9,[(0,1),(1,2),(2,3),(3,4),(1,5),(2,6),(3,7),(4,8)],0,8),flush=True)
