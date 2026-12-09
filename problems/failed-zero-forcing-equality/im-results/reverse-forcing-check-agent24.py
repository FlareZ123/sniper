#!/usr/bin/env python3
"""Independent exact fort/forcing and witness-construction checks."""
import itertools, math, random
import networkx as nx

def adjacency(G):
    n=len(G); G=nx.convert_node_labels_to_integers(G)
    return [sum(1<<j for j in G[i]) for i in range(n)]

def exact(adj):
    n=len(adj); allv=(1<<n)-1; dp=bytearray(1<<n); dp[0]=1
    t=n; r=0
    for w in range(1,1<<n):
        b=allv^w; any_force=False
        while b:
            bit=b&-b; b-=bit; v=bit.bit_length()-1
            z=adj[v]&w
            if z and not z&(z-1):
                any_force=True
                if dp[w^z]: dp[w]=1; r=max(r,w.bit_count()); break
        if not any_force: t=min(t,w.bit_count())
    return t,r,dp

def bits(w):
    while w:
        a=w&-w; w-=a; yield a.bit_length()-1

def max_independent(adj):
    n=len(adj); best=0
    for s in range(1<<n):
        if s.bit_count()>best.bit_count() and all(not adj[v]&s for v in bits(s)):
            best=s
    return best

def build(adj,t):
    n=len(adj); V=(1<<n)-1; U=max_independent(adj); a=U.bit_count()
    while U.bit_count()>t: U^=U&-U
    while U.bit_count()<t:
        x=next(v for v in bits(V^U) if (adj[v]&U).bit_count()==1)
        y=(adj[x]&U).bit_length()-1
        assert not adj[y]&U
        U|=1<<x
    components=[]; rem=U
    while rem:
        v=(rem&-rem).bit_length()-1
        C=(1<<v)|(adj[v]&U); assert C.bit_count()<=2
        rem^=C; components.append(C)
    omitted=min(components,key=int.bit_count); rem=U^omitted
    order=[]
    while rem:
        x=next(v for v in bits(V^U) if (adj[v]&rem).bit_count()==1)
        y=(adj[x]&rem).bit_length()-1
        C=next(C for C in components if C>>y&1)
        order.append((C,x,y)); rem^=C
    assert len({x for _,x,_ in order})==len(order)
    b=(t-3)//3; assert b>=0
    candidates=[]
    for q in range(len(order)+1):
        M=sum(C.bit_count() for C,_,_ in order[q:])
        if M>=q+1: candidates.append(q)
    q=max(candidates); assert q>=b
    selected=0; residual=U
    for C,x,y in order[q:]:
        residual^=C; selected|=1<<x
        if C.bit_count()==2: selected|=1<<y
    for _,x,_ in order[:q]: residual|=1<<x
    assert residual.bit_count()<t
    white=selected|residual; assert white.bit_count()==t+q
    start=white
    for C,x,y in reversed(order[q:]):
        if C.bit_count()==2:
            z=(C^(1<<y)).bit_length()-1
            assert not white>>z&1 and adj[z]&white==1<<y
            white^=1<<y
        assert not white>>y&1 and adj[y]&white==1<<x
        white^=1<<x
    assert white==residual
    groups=[C for C in components if C.bit_count()==2]
    singles=[C for C in components if C.bit_count()==1]
    groups += [singles[i]|singles[i+1] for i in range(0,len(singles)-1,2)]
    if t%2==0: groups.pop()
    rem=0
    for g in groups: rem|=g
    ws=[]
    while len(groups)>1:
        x=next(v for v in bits(V^U) if (adj[v]&rem).bit_count()==1)
        y=(adj[x]&rem).bit_length()-1
        C=next(C for C in groups if C>>y&1)
        groups.remove(C); rem^=C; ws.append(x)
    assert len(groups)==1
    u,v=bits(groups[0]); nonneighbors=(V^((1<<u)|(1<<v)))&~(adj[u]|adj[v]);
    assert (U^groups[0])&nonneighbors==U^groups[0]
    assert all(nonneighbors>>x&1 for x in ws) and len(ws)==len(set(ws))
    assert nonneighbors.bit_count()>=t-3+(t-1)//2
    return q,start,residual

def check(G):
    adj=adjacency(G); t,r,dp=exact(adj); n=len(adj); V=(1<<n)-1
    if t>=3:
        q,W,A=build(adj,t); assert dp[W] and dp[A] and r>=t+q
        c=max((V&~(adj[u]|adj[v]|(1<<u)|(1<<v))).bit_count() for u in range(n) for v in range(u))
        assert c>=t-3+(t-1)//2
        if t>=5: assert r>=t+1
    return t,r

def main():
    counts={}; total=0
    for G in nx.graph_atlas_g():
        if not len(G): continue
        t,r=check(G); counts[t]=min(counts.get(t,10**9),r-t); total+=1
    rng=random.Random(241994); cases=0
    for n in range(8,15):
        for p in (0.10,0.20,0.35,0.50,0.65,0.80,0.90):
            for i in range(10):
                G=nx.gnp_random_graph(n,p,seed=rng.randrange(1<<32)); t,r=check(G)
                counts[t]=min(counts.get(t,10**9),r-t); cases+=1
        for G in (nx.path_graph(n),nx.cycle_graph(n)):
            t,r=check(G); counts[t]=min(counts.get(t,10**9),r-t); cases+=1
        for d in (3,4,5):
            if n*d%2: continue
            for i in range(5):
                G=nx.random_regular_graph(d,n,seed=rng.randrange(1<<32)); t,r=check(G)
                counts[t]=min(counts.get(t,10**9),r-t); cases+=1
    print('atlas',total,'additional',cases,'minimum observed r-t by t',sorted(counts.items()))
if __name__=='__main__': main()
