"""Original-graph Class I/II recognizer vs literal saturation; Python 3 + NetworkX."""
import networkx as nx,itertools as I,collections as C,json

def mp4(adj,ds):
 return any(ds[a]<=ds[b]<=ds[c]<=ds[d] and len({a,b,c,d})==4 for b in range(len(adj)) for c in adj[b] if ds[b]<=ds[c] for a in adj[b] if a!=c and ds[a]<=ds[b] for d in adj[c] if d!=b and ds[c]<=ds[d])
def sat(g):
 n=len(g);adj=[list(g[i]) for i in range(n)];ds=list(map(len,adj))
 if mp4(adj,ds):return False
 if not any(ds[a]<=ds[b]<=ds[c] for b in range(n) for a,c in I.permutations(adj[b],2)):return False
 for u,v in I.combinations(range(n),2):
  if v in adj[u]:continue
  adj[u].append(v);adj[v].append(u);ds[u]+=1;ds[v]+=1
  ok=mp4(adj,ds)
  ds[u]-=1;ds[v]-=1;adj[u].pop();adj[v].pop()
  if not ok:return False
 return True

def classify(G):
    n=len(G)
    if n<3:return False
    d=dict(G.degree()); N={v:set(G[v]) for v in G}
    if min(d.values())==0:return False
    # Unique leaf family F_D.
    leaves=[v for v in G if d[v]==1]
    if leaves:
        if len(leaves)!=1:return False
        l=leaves[0];w=next(iter(N[l]));D=d[w]
        if D<4 or n!=2*D:return False
        B=N[w]-{l};A=set(G)-B-{w,l}
        return (len(A)==len(B)==D-1 and all(N[a]<=B and d[a]==D-2 for a in A)
                and all(N[b]<=(A|{w}) and d[b]==D-1 for b in B))
    # Equal-degree edges give isolated triangles or paired source/sink vertices.
    low={v:{x for x in N[v] if d[x]<d[v]} for v in G}
    high={v:{x for x in N[v] if d[x]>d[v]} for v in G}
    equal={v:N[v]-low[v]-high[v] for v in G}
    T=set();role={};mate={}
    for v in G:
        if len(equal[v])>=2:
            if len(equal[v])!=2 or d[v]!=2:return False
            a,b=equal[v]
            if d[a]!=2 or d[b]!=2 or b not in N[a]:return False
            T.add(v);role[v]='T'
        elif equal[v]:
            w=next(iter(equal[v]));mate[v]=w
            if low[v] and not high[v]:role[v]='U1'
            elif high[v] and not low[v]:role[v]='L1'
            else:return False
        elif low[v] and high[v]:role[v]='M'
        elif low[v]:role[v]='U0'
        elif high[v]:role[v]='L0'
        else:return False
    for v,w in mate.items():
        if role[w]!=role[v]:return False
    allowed={('L0','M'),('M','U0'),('L0','U0'),('L0','U1'),('L1','U0')}
    for u,v in G.edges():
        if d[u]==d[v]:continue
        if d[u]>d[v]:u,v=v,u
        if (role[u],role[v]) not in allowed:return False
    if not T and not any(x in ('L1','M','U1') for x in role.values()):return False
    # Local table: tight means higher by exactly one.
    tight={v:{w for w in high[v] if d[w]==d[v]+1} for v in G}
    sinks={v for v in G if role[v] in ('U0','U1','T')}
    weak={v for v in sinks if role[v]=='U0' and all(role[w]=='L0' for w in N[v])}
    inactive=set(sinks);headless=set();entryless=set();tail=set()
    for v in set(G)-sinks:
        r=role[v];t=tight[v]
        if r=='L0':
            if any(role[w] in ('M','U1') for w in high[v]):tail.add(v)
            if not t:
                inactive.add(v);headless.add(v);entryless.add(v)
            elif len(t)==1:
                w=next(iter(t))
                if role[w]=='M' and low[w]=={v} and all(role[x]=='U0' for x in high[v]-{w}):
                    inactive.add(v);headless.add(v)
        else:
            if not t:inactive.add(v);headless.add(v)
            elif len(high[v])==1:
                w=next(iter(high[v]));S={z for z in N[w] if role[z] in ('M','L1')}
                if S<={v,mate.get(v,v)}:inactive.add(v)
    # Three mandatory adjacency/degree rules plus one multiplicity cap.
    if len(weak)>1:return False
    if weak and d[next(iter(weak))]<max(d[v] for v in sinks):return False
    for v in headless:
        if any(d[w]>d[v] and w not in N[v] for w in sinks):return False
    for v in entryless:
        if any(d[w]>d[v] and w not in N[v] for w in inactive-sinks-tail):return False
    if len({d[v] for v in entryless-tail})!=len(entryless-tail):return False
    return True



def main():
    import random
    count=C.Counter()
    for g in nx.graph_atlas_g():
        if len(g)<3:continue
        a=sat(g);b=classify(g)
        assert a==b,(len(g),list(g.edges()),a,b)
        count[len(g),a]+=1
    assert sum(count.values())==1249 and sum(v for (n,s),v in count.items() if s)==23
    print('atlas',count,'PASS')
    E=list(I.combinations(range(6),2));counts=[0,0]
    for m in range(1<<len(E)):
        g=nx.Graph();g.add_nodes_from(range(6));g.add_edges_from(e for i,e in enumerate(E) if m>>i&1)
        a=sat(g);b=classify(g)
        assert a==b,(m,a,b)
        counts[a]+=1
    assert counts==[31918,850]
    print('labelled order six',counts,'PASS')
    r=random.Random(130);counts=[0,0]
    for n in range(8,21):
        for i in range(1000):
            p=r.random()*.5
            g=nx.gnp_random_graph(n,p,seed=r.randrange(1<<32))
            a=sat(g);b=classify(g)
            assert a==b,(n,list(g.edges()),a,b)
            counts[a]+=1
    assert sum(counts)==13000
    print('random',counts,'PASS')
    for D in range(4,50):
        g=nx.Graph();g.add_edge('l','w');g.add_edges_from(('w',('B',j)) for j in range(D-1));g.add_edges_from((('A',i),('B',j)) for i in range(D-1) for j in range(D-1) if i!=j)
        assert classify(g)
        if D<=8:
            assert sat(nx.convert_node_labels_to_integers(g))
    print('leaf families D=4..49 PASS (literal tests D<=8)')

if __name__=='__main__':
    main()
