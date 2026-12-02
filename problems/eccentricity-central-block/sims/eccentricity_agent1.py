"""Exact replay. Networkx is required only for graph-instance tests."""
from collections import deque
from itertools import product
import random

def canon(labels):
    seen={}
    return tuple(seen.setdefault(x,len(seen)) for x in labels)

def components(n,edges):
    adj=[[] for _ in range(n)]
    for i,j in edges:
        adj[i].append(j);adj[j].append(i)
    labels=[-1]*n;count=0
    for i in range(n):
        if labels[i]>=0:continue
        labels[i]=count;todo=[i]
        while todo:
            for j in adj[todo.pop()]:
                if labels[j]<0:labels[j]=count;todo.append(j)
        count+=1
    return labels

def circular_dist(i,j,n):return min((i-j)%n,(j-i)%n)

def sliding_max(a,width):
    q=deque();result=[]
    for j,x in enumerate(a):
        while q and a[q[-1]]<=x:q.pop()
        q.append(j)
        while q[0]<=j-width:q.popleft()
        if j>=width-1:result.append(a[q[0]])
    return result

def external_max(h):
    g=len(h);k=g//2;a=h*3
    plus=sliding_max([x+j for j,x in enumerate(a)],k)
    minus=sliding_max([x-j for j,x in enumerate(a)],k)
    return [max(plus[i+1]-i,minus[i-k]+i) for i in range(g,2*g)]

def envelope(h):
    g=len(h);a=h*3;b=a[:]
    for i in range(1,len(a)):b[i]=max(b[i],b[i-1]-1)
    for i in range(len(a)-2,-1,-1):b[i]=max(b[i],b[i+1]-1)
    return b[g:2*g]

def cycle_components(h):
    """Requires nondominant heights. O(g) time."""
    g=len(h);k=g//2;H=envelope(h)
    used=[not(g%2 and H[a]<min(H[(a-1)%g],H[(a+1)%g])) for a in range(g)]
    edges=[]
    for i in range(g):
        a=(i+k)%g;b=(a+1)%g
        if g%2==0 or H[a]>=H[b]:edges.append((i,g+a))
        if g%2 and H[b]>=H[a]:edges.append((i,g+b))
    for a in range(g):
        if not used[a]:continue
        if h[a]==H[a]:edges.append((g+a,a))
        b=(a+1)%g
        if used[b] and abs(H[a]-H[b])==1:edges.append((g+a,g+b))
    return canon(components(2*g,edges)[:g])

def direct_cycle(h):
    g=len(h)
    M=[max(h[j]+circular_dist(i,j,g) for j in range(g) if i!=j) for i in range(g)]
    if any(h[i]>M[i] for i in range(g)):return (0,)*g
    return canon(components(g,[(i,j) for i in range(g) for j in range(g) if i!=j and h[j]+circular_dist(i,j,g)==M[i]]))

def direct_graph(G):
    import networkx as nx
    V=sorted(G);D=dict(nx.all_pairs_shortest_path_length(G));E={v:max(D[v].values()) for v in V}
    edges=[(i,j) for i,u in enumerate(V) for j,v in enumerate(V) if i<j and D[u][v]==min(E[u],E[v])]
    return canon(components(len(V),edges))

def central_graph(G):
    """Reference central-block search, not optimized rerooting."""
    import networkx as nx
    V=sorted(G);D=dict(nx.all_pairs_shortest_path_length(G))
    for c in nx.articulation_points(G):
        Q=G.copy();Q.remove_node(c)
        heights=[max(D[c][x] for x in C) for C in nx.connected_components(Q)]
        if heights.count(max(heights))>=2:return (0,)*len(V)
    for B in nx.biconnected_components(G):
        B=sorted(B);Q=G.copy();Q.remove_edges_from(G.subgraph(B).edges())
        branches=[nx.node_connected_component(Q,b) for b in B]
        assert sum(map(len,branches))==len(V)
        root={x:i for i,C in enumerate(branches) for x in C}
        h=[max(D[b][x] for x in C) for b,C in zip(B,branches)]
        M=[max(D[b][v]+h[j] for j,v in enumerate(B) if i!=j) for i,b in enumerate(B)]
        if any(x>y for x,y in zip(h,M)):continue
        labels=components(len(B),[(i,j) for i,b in enumerate(B) for j,v in enumerate(B) if i!=j and D[b][v]+h[j]==M[i]])
        return canon([labels[root[x]] for x in V])
    raise AssertionError("no central cut or block")

def check():
    import networkx as nx
    count=0
    for G in nx.graph_atlas_g():
        if len(G)>=2 and nx.is_connected(G):
            assert direct_graph(G)==central_graph(G)
            count+=1
    rng=random.Random(9217)
    for _ in range(600):
        G=nx.path_graph(2)
        for t in range(rng.randrange(1,8)):
            v=rng.choice(list(G));s=rng.randrange(2,10)
            if rng.randrange(3)==0:C=nx.complete_graph(s)
            elif rng.randrange(2)==0:C=nx.cycle_graph(s) if s>=3 else nx.path_graph(2)
            else:
                C=nx.cycle_graph(s) if s>=3 else nx.path_graph(2)
                for i in range(s):
                    for j in range(i+2,s):
                        if rng.randrange(4)==0:C.add_edge(i,j)
            lab={0:v};lab.update({i:len(G)+i-1 for i in range(1,s)})
            G.add_edges_from((lab[i],lab[j]) for i,j in C.edges())
        assert direct_graph(G)==central_graph(G)
        count+=1
    print("central block graphs:",count,flush=True)
    count=0
    for g in range(3,10):
        for h0 in product(range(3),repeat=g):
            h=list(h0);M=external_max(h)
            assert M==[max(h[j]+circular_dist(i,j,g) for j in range(g) if i!=j) for i in range(g)]
            assert envelope(h)==[max(h[j]-circular_dist(i,j,g) for j in range(g)) for i in range(g)]
            if any(x>y for x,y in zip(h,M)):continue
            c=cycle_components(h)
            assert c==direct_cycle(h)
            assert len(set(c))<=(g//2 if g%2==0 else max(1,g//4))
            count+=1
    for _ in range(1200):
        g=rng.randrange(3,80);h=[rng.randrange(12) for _ in range(g)];M=external_max(h)
        if any(x>y for x,y in zip(h,M)):continue
        assert cycle_components(h)==direct_cycle(h);count+=1
    print("weighted cycle profiles:",count,flush=True)
    count=0
    for k in range(4,101):
        g=2*k+1
        for c in range(2,k//2+1):
            h=[0]*g
            for i in range(c+1):h[2*i]=h[k+2*i]=1
            assert sum(h)==2*c+1+(k>2*c)
            assert len(set(cycle_components(h)))==c
            count+=1
    print("sharp constructions:",count,flush=True)

if __name__=="__main__":check()
