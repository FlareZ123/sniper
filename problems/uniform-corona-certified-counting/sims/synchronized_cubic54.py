#!/usr/bin/env python3
"""Literal graph constructor and exact small-instance diagnostic for A54's reduction.
No external dependencies. The analytic proof handles all input orders.
"""
from itertools import combinations

CAP_EDGES = [(0,9),(0,13),(0,14),(1,2),(1,12),(1,14),(2,3),(2,9),(3,8),(3,9),(4,7),(4,11),(4,12),(5,6),(5,7),(5,11),(6,10),(6,12),(7,11),(8,10),(8,13),(10,13)]
CAP_SET = {0,1,3,4,5,10}
CAP_MINUS = [e for e in CAP_EDGES if e != (0,9)]


def normalized_edges(n, edges):
    edges = [tuple(sorted(e)) for e in edges]
    assert len(set(edges)) == len(edges) and all(0 <= u < v < n for u,v in edges)
    return sorted(edges)


def connected_even_input(n, edges):
    """Keep the maximum-independent-set count; add r fixed isolates and a hub."""
    edges = normalized_edges(n, edges)
    r = 3 if n % 2 == 0 else 2
    hub = n + r
    return hub + 1, edges + [(u,hub) for u in range(hub)], r


def core(n, edges):
    edges = normalized_edges(n, edges)
    d = [0]*n
    for u,v in edges:
        d[u] += 1; d[v] += 1
    graph_edges=[]; cycles=[]; rewards=[]; ports={}; next_vertex=0
    def edge(u,v):
        graph_edges.append(tuple(sorted((u,v))))
    for v in range(n):
        k=max(2,2*d[v]+1)
        for c in range(2):
            cycle=list(range(next_vertex,next_vertex+2*k));next_vertex+=2*k
            cycles.append(cycle)
            for i in range(len(cycle)):
                edge(cycle[i],cycle[(i+1)%len(cycle)])
            ports[v,c,1]=iter(cycle[::2]);ports[v,c,0]=iter(cycle[1::2])
        reward=next_vertex;next_vertex+=1;rewards.append(reward)
        def port(c,b):return next(ports[v,c,b])
        edge(port(0,1),port(1,0));edge(port(0,0),port(1,1))
        edge(reward,port(0,0));edge(reward,port(1,0))
    for v,w in edges:
        for i in range(2):
            for j in range(2):
                edge(next(ports[v,i,1]),next(ports[w,j,1]))
    return next_vertex,normalized_edges(next_vertex,graph_edges),cycles,rewards


def complete(n, edges):
    d=[0]*n
    for u,v in edges:d[u]+=1;d[v]+=1
    deficit=[v for v in range(n) if d[v]==2]
    assert all(x in (2,3) for x in d) and len(deficit)%2==0
    new=list(edges); fixed=set(); next_vertex=n
    for a,b in zip(deficit[::2],deficit[1::2]):
        p=next_vertex;q=p+15;next_vertex+=30
        for off in (p,q):
            new.extend((off+u,off+v) for u,v in CAP_MINUS)
            fixed.update(off+v for v in CAP_SET)
        new.extend([(p,q+9),(p+9,q),(a,p+14),(b,q+14)])
    return next_vertex,normalized_edges(next_vertex,new),fixed


def lift(I, cycles, rewards):
    out=set()
    for v,r in enumerate(rewards):
        chosen=v in I
        for c in range(2):
            out.update(cycles[2*v+c][int(not chosen)::2])
        if chosen:out.add(r)
    return out


def adjlist(n, edges):
    a=[set() for _ in range(n)]
    for u,v in edges:a[u].add(v);a[v].add(u)
    return a


def two_dominating(S, a):
    return all(not(a[v]&S) if v in S else len(a[v]&S)>=2 for v in range(len(a)))


def bridgeless(n, edges):
    """DFS low-link test for connectivity and bridges."""
    a=adjlist(n,edges);seen=[-1]*n;low=[-1]*n;clock=0;bad=False
    def dfs(v,p):
        nonlocal clock,bad
        seen[v]=low[v]=clock;clock+=1
        for w in a[v]:
            if w==p:continue
            if seen[w]<0:
                dfs(w,v);low[v]=min(low[v],low[w]);bad|=low[w]>seen[v]
            else:low[v]=min(low[v],seen[w])
    if n:dfs(0,-1)
    return not bad and all(t>=0 for t in seen)


def exhaustive_mis(n, edges):
    """Small input/cap only: exhaustive independent subsets."""
    bits=[(1<<u)|(1<<v) for u,v in edges]
    best=-1;opts=[]
    for s in range(1<<n):
        k=s.bit_count()
        if k<best or any(s&e==e for e in bits):continue
        if k>best:best=k;opts=[]
        opts.append(frozenset(v for v in range(n) if s>>v&1))
    return best,opts


def core_mis(n, edges, cycles, rewards, initial_lower):
    """Exact branch-and-bound on literal core adjacency (no homogeneity assumption).
    Upper bounds are sums of independence numbers of remaining induced cycle paths
    and available rewards. Start with a known feasible lower bound.
    """
    adj=[sum(1<<w for w in a) for a in adjlist(n,edges)]
    masks=[sum(1<<v for v in c) for c in cycles]
    reward_mask=sum(1<<v for v in rewards)
    cache=[{} for _ in cycles]
    def path_bound(i,avail):
        key=avail&masks[i]
        if key in cache[i]:return cache[i][key]
        c=cycles[i];length=len(c)
        if key==masks[i]:ans=length//2
        else:
            zero=next(j for j,v in enumerate(c) if not(key>>v&1))
            run=ans=0
            for step in range(1,length+1):
                if key>>c[(zero+step)%length]&1:run+=1
                else:ans+=(run+1)//2;run=0
        cache[i][key]=ans;return ans
    best=initial_lower;opts=[];nodes=0
    def search(avail,chosen,k):
        nonlocal best,opts,nodes
        nodes+=1
        if k+(avail&reward_mask).bit_count()+sum(path_bound(i,avail) for i in range(len(cycles)))<best:return
        if not avail:
            if k>best:best=k;opts=[]
            if k==best:opts.append(frozenset(v for v in range(n) if chosen>>v&1))
            return
        # Branch on high remaining degree first; tie by index.
        v=max((i for i in range(n) if avail>>i&1),key=lambda i:(adj[i]&avail).bit_count())
        bit=1<<v
        search(avail&~bit&~adj[v],chosen|bit,k+1)
        search(avail&~bit,chosen,k)
    search((1<<n)-1,0,0)
    return best,opts,nodes


def main():
    a,opts=exhaustive_mis(15,CAP_EDGES)
    assert a==6 and opts==[frozenset(CAP_SET)]
    a2,opts2=exhaustive_mis(15,CAP_MINUS)
    assert a2==6 and all(0 in S and (S==CAP_SET or 9 in S) for S in opts2)
    assert bridgeless(15,CAP_MINUS)
    print('cap masks 32768 each; unique',a,len(opts),'minus edge',a2,len(opts2))
    tests=nodes=0
    # All labelled graphs up to order 3: exact branch-and-bound on core.
    # The all-order proof, not this finite diagnostic, establishes completeness.
    for q in range(4):
        pairs=list(combinations(range(q),2))
        for mask in range(1<<len(pairs)):
            E=[e for i,e in enumerate(pairs) if mask>>i&1]
            alpha,mis=exhaustive_mis(q,E)
            n,F,cycles,rewards=core(q,E)
            expected={frozenset(lift(S,cycles,rewards)) for S in mis}
            opt=alpha+sum(len(c)//2 for c in cycles)
            actual_alpha,actual,nn=core_mis(n,F,cycles,rewards,opt)
            assert actual_alpha==opt and set(actual)==expected
            a_core=adjlist(n,F)
            assert all(two_dominating(S,a_core) for S in actual)
            nodes+=nn;tests+=1
    # Literal connected, even preprocessing and cubic bridge-free completion:
    # all labelled inputs through order 4; every input optimum checked.
    mapped=graphs=0
    for q in range(5):
        pairs=list(combinations(range(q),2))
        for mask in range(1<<len(pairs)):
            E=[e for i,e in enumerate(pairs) if mask>>i&1]
            alpha,mis=exhaustive_mis(q,E)
            q2,E2,r=connected_even_input(q,E)
            n,F,cycles,rewards=core(q2,E2)
            assert bridgeless(n,F)
            N,H,fixed=complete(n,F)
            assert bridgeless(N,H)
            a=adjlist(N,H);assert all(len(x)==3 for x in a)
            for S in mis:
                S2=set(S)|set(range(q,q+r))
                T=lift(S2,cycles,rewards)|fixed
                assert len(T)==alpha+r+sum(len(c)//2 for c in cycles)+len(fixed)
                assert two_dominating(T,a)
                mapped+=1
            graphs+=1
    print('exact core instances',tests,'branch nodes',nodes)
    print('completed labelled inputs',graphs,'mapped maxima',mapped,'PASS')

if __name__=='__main__':main()
