"""Constructive proof tests for sharp clique-factor powers in long cubic subdivisions.
Uses networkx for perfect matching, graph construction, and actual distance checks.
Edge ids handle quotient multigraphs.
"""
import argparse
import random
from collections import defaultdict, deque
import networkx as nx


def ear_balance(n, edges, targets, r, bad):
    """For connected bridgeless multigraph, choose endpoint residues with at most
    two forbidden incidences per vertex. edges = [(u,v,t)] incl. loops."""
    assert 2*len(bad)<r and sum(targets)%r==sum(t for _,_,t in edges)%r
    adj=[[] for _ in range(n)]
    for i,(u,v,t) in enumerate(edges):
        adj[u].append((v,i))
        if u!=v: adj[v].append((u,i))
    introduced={0}; used=set(); ears=[]
    while len(introduced)<n:
        unseen=set(range(n))-introduced
        z=next(iter(unseen)); comp={z}; stack=[z]
        while stack:
            u=stack.pop()
            for v,i in adj[u]:
                if v in unseen and v not in comp: comp.add(v); stack.append(v)
        boundary=[(u,v,i) for u in comp for v,i in adj[u] if v in introduced]
        assert len(boundary)>=2
        a,A,e=boundary[0]; b,B,f=boundary[1]
        prev={a:None}; todo=deque([a])
        while b not in prev:
            u=todo.popleft()
            for v,i in adj[u]:
                if v in comp and v not in prev: prev[v]=(u,i); todo.append(v)
        vs=[b]; es=[]
        while vs[-1]!=a:
            u,i=prev[vs[-1]]; vs.append(u); es.append(i)
        vs=[A]+vs[::-1]+[B]; es=[e]+es[::-1]+[f]
        assert len(set(es))==len(es)
        ears.append((vs,es)); used.update(es); introduced.update(vs[1:-1])
    for i,(u,v,t) in enumerate(edges):
        if i not in used: ears.append(([u,v],[i]))
    rem=[x%r for x in targets]; result=[None]*len(edges)
    for vs,es in reversed(ears):
        for x in range(r):
            if x in bad: continue
            trial=[]; a=x
            for j,i in enumerate(es):
                u,v,t=edges[i]; p,q=vs[j:j+2]
                b=(t-a)%r
                assert (u,v)==(p,q) or (u,v)==(q,p)
                trial.append((a,b) if (u,v)==(p,q) else (b,a))
                if j+1<len(es): a=(rem[q]-b)%r
            if b not in bad: break
        else: raise AssertionError('no ear shift')
        for i,(a,b) in zip(es,trial):
            result[i]=(a,b); u,v,_=edges[i]
            rem[u]=(rem[u]-a)%r; rem[v]=(rem[v]-b)%r
        assert all(rem[v]==0 for v in vs[1:-1])
    assert all(x==0 for x in rem)
    badcount=[0]*n
    for (u,v,t),(a,b) in zip(edges,result):
        assert (a+b-t)%r==0
        badcount[u]+=a in bad; badcount[v]+=b in bad
    assert max(badcount,default=0)<=2
    return result


def construct(H, r, m, D=None):
    if D is None: D=r+(r-2)//6
    T=2*r-1-D
    n=len(H); edges=list(H.edges()); E=len(edges)
    assert H.is_multigraph()==False and all(d==3 for _,d in H.degree())
    assert all(z>=r for z in m) and (n+sum(m))%r==0
    eid={frozenset(e):i for i,e in enumerate(edges)}
    matching=nx.max_weight_matching(H,maxcardinality=True)
    assert len(matching)*2==n
    me={eid[frozenset(e)] for e in matching}
    F=nx.Graph(); F.add_nodes_from(H); F.add_edges_from(e for i,e in enumerate(edges) if i not in me)
    cycles=[]; which={}
    for comp in nx.connected_components(F):
        v=min(comp); cyc=[v]; prev=None
        while True:
            w=next(u for u in F[cyc[-1]] if u!=prev)
            if w==v: break
            prev=cyc[-1]; cyc.append(w)
        assert set(cyc)==comp
        for w in cyc: which[w]=len(cycles)
        cycles.append(cyc)
    ce=[[eid[frozenset((cyc[j],cyc[(j+1)%len(cyc)]))] for j in range(len(cyc))] for cyc in cycles]
    q=[(-len(cyc)-sum(m[i] for i in es))%r for cyc,es in zip(cycles,ce)]
    mis=sorted(me)
    Q=[(which[edges[i][0]],which[edges[i][1]],m[i]%r) for i in mis]
    bad=set(range(2*D-2*r+3,2*r-1-D))
    alloc=[None]*E; fixed={}
    for i,(a,b) in zip(mis,ear_balance(len(cycles),Q,q,r,bad)):
        alloc[i]=(a,b); u,v=edges[i]; fixed[u]=a; fixed[v]=b
    for cyc,es in zip(cycles,ce):
        for x in range(r):
            trial=[]; a=x; local=[]
            for j,i in enumerate(es):
                u,v=cyc[j],cyc[(j+1)%len(cyc)]; b=(m[i]-a)%r
                trial.append((a,b) if edges[i]==(u,v) else (b,a))
                local.append((u,a)); a=(-1-fixed[v]-b)%r
            assert a==x
            good=True
            for j,(u,a) in enumerate(local):
                prev_i=es[(j-1)%len(cyc)]; p=trial[(j-1)%len(cyc)][edges[prev_i].index(u)]
                vals=[fixed[u],a,p]
                assert sum(vals)%r==r-1
                if sum(vals)==2*r-1 and max(vals)<T: good=False; break
            if good: break
        else: raise AssertionError('no cycle shift')
        for i,ab in zip(es,trial): alloc[i]=ab
    # Realize and validate partition in subdivision.
    G=nx.Graph(); G.add_nodes_from(H); nxt=n; arms=defaultdict(list); parts=[]
    for (u,v),z,(a,b) in zip(edges,m,alloc):
        assert a+b<=z and (z-a-b)%r==0
        path=list(range(nxt,nxt+z)); nxt+=z
        nx.add_path(G,[u]+path+[v]); arms[u].append(path[:a]); arms[v].append(path[z-b:][::-1])
        for j in range(a,z-b,r): parts.append((path[j:j+r],None))
    for u,ps in arms.items():
        k=sum(map(len,ps))
        if k==r-1: parts.append(([u]+sum(ps,[]),None))
        else:
            assert k==2*r-1
            i=max(range(3),key=lambda j:len(ps[j]))
            a=len(ps[i]); assert a>=T
            q=r-1-a; group=[u]+ps[i]; rest=[]
            for j,p in enumerate(ps):
                if j==i: continue
                take=min(q,len(p)); group+=p[:take]; rest+=p[take:]; q-=take
            assert q==0
            parts.append((group,None)); parts.append((rest,u if D==r else None))
    assert len(parts)*r==nxt and sorted(sum((p for p,_ in parts),[]))==list(range(nxt))
    for p,h in parts:
        assert len(p)==r
        if D==r: assert nx.is_connected(G.subgraph(p+([] if h is None else [h])))
        # Compute true shortest distances by BFS in the actual graph.
        for v in p:
            reached=nx.single_source_shortest_path_length(G,v,cutoff=D)
            assert all(w in reached for w in p)
    return len(parts)


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--trials',type=int,default=600); ap.add_argument('--max-r',type=int,default=36); ap.add_argument('--seed',type=int,default=5113); args=ap.parse_args()
    rng=random.Random(args.seed); done=0; total=0
    for r in range(2,args.max_r+1):
        D=r+(r-2)//6
        for _ in range(100):
            n=rng.randrange(1,40)
            edges=[(i,(i+1)%n,rng.randrange(r)) for i in range(n)] if n>1 else []
            edges += [(rng.randrange(n),rng.randrange(n),rng.randrange(r)) for _ in range(rng.randrange(60))]
            targets=[rng.randrange(r) for _ in range(n)]
            targets[-1]=(sum(t for _,_,t in edges)-sum(targets[:-1]))%r
            ear_balance(n,edges,targets,r,set(range(2*D-2*r+3,2*r-1-D)))
    print('ear balancing random cases:',100*(args.max_r-1),flush=True)
    for j in range(args.trials):
        r=2+j%(args.max_r-1); n=2*rng.randrange(2,14)
        while True:
            H=nx.random_regular_graph(3,n,seed=rng.randrange(1<<32))
            if nx.is_connected(H) and not list(nx.bridges(H)): break
        m=[rng.randrange(r,3*r) for _ in H.edges()]
        m[-1]+=(-n-sum(m))%r
        total+=construct(H,r,m); done+=1
    print(f'long cubic subdivision constructions: {done}, total verified parts: {total}')

if __name__=='__main__': main()
