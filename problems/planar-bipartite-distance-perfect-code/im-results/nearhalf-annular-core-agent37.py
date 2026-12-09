"""Annular-core reduction and exact counter for simple cubic plane bipartite graphs.
Run this file with Python 3 and NetworkX 3.6.1 for independent finite checks.
"""
from itertools import combinations
from collections import Counter, deque
import networkx as nx


def edge(u,v):
    return frozenset((u,v))


def candidates(G, a, emb, A):
    """One directed orbit per possible pure cycle; parity alternates the turn."""
    seen=set(); cycles=[]; lookup={}
    for u,v in emb.edges():
        if (u,v) in seen: continue
        start=(u,v); dart=start; vertices=[]
        while dart not in seen:
            seen.add(dart); x,y=dart; vertices.append(y)
            z=(emb[y][x]['cw'] if y in A else emb[y][x]['ccw'])
            dart=(y,z)
        assert dart==start
        C=set(vertices)
        if len(C)!=len(vertices) or not 4<=len(C)<=6*a: continue
        if any(sum(w in C for w in G[x])!=2 for x in C): continue
        j=len(cycles); cycles.append(C)
        for x in C:
            w,=(w for w in G[x] if w not in C)
            assert (x,w) not in lookup
            lookup[x,w]=j
    H=nx.Graph(); H.add_nodes_from(range(len(cycles)))
    for j,C in enumerate(cycles):
        for side in (A,set(G)-A):
            S=C&side
            mates=[next(w for w in G[x] if w not in C) for x in S]
            x=next(iter(S)); w=next(w for w in G[x] if w not in C)
            k=lookup.get((w,x))
            if k is None or k==j: continue
            D=cycles[k]
            if C&D or len(mates)!=len(set(mates)) or set(mates)!=D-side: continue
            if any(lookup.get((v,u))!=k for u in S for v in G[u] if v not in C): continue
            H.add_edge(j,k)
    components=[set(J) for J in nx.connected_components(H)]
    assert all(nx.is_tree(H.subgraph(J)) and max(dict(H.subgraph(J).degree()).values())<=2 for J in components)
    assert all(sum(len(cycles[j]) for j in J)==len(set().union(*(cycles[j] for j in J))) for J in components)
    return cycles,components


def core(G,h):
    N=len(G); d=6*h+2
    if N%d or not N: return None
    a=N//d
    A={v for v,c in nx.bipartite.color(G).items() if c==0}
    planar,emb=nx.check_planarity(G)
    assert planar
    cycles,components=candidates(G,a,emb,A)
    fixed={}; removed=set()
    for J in components:
        if sum(len(cycles[j]) for j in J)<=18*a*a: continue
        for j in J:
            C=cycles[j]
            if removed&C: return None
            removed.update(C)
            for v in C:
                for w in G[v]:
                    e=edge(v,w); bit=int(w not in C)
                    if e in fixed and fixed[e]!=bit: return None
                    fixed[e]=bit
    if N-len(removed)>108*a**3: return None
    return A,cycles,components,fixed,removed


def verify(G,h,A,bit):
    root=next(iter(G)); z={root:0}; q=deque([root])
    while q:
        v=q.popleft()
        for w in G[v]:
            x=z[v]+(1 if v in A else -1)*(2*bit[edge(v,w)]-1)
            if w in z:
                if z[w]!=x:return False
            else:z[w]=x;q.append(w)
    lo=min(z.values());z={v:x-lo for v,x in z.items()}
    if max(z.values())!=2*h+1:return False
    return valid(G,z,h,A)


def valid(G,z,h,A):
    M=2*h+1
    return min(z.values())==0 and max(z.values())==M and all(
        z[v]%2==int(v not in A) and
        all(abs(z[w]-z[v])==1 for w in G[v]) and
        sum(z[w]==z[v]+1 for w in G[v])==(3 if z[v]==0 else 0 if z[v]==M else 2 if z[v]%2 else 1)
        for v in G)


def count(G,h):
    result=core(G,h)
    if result is None:return 0
    A,_,_,fixed,_=result
    # Enforce odd selected degree with a spanning forest of unfixed edges.
    U=nx.Graph(); U.add_nodes_from(G)
    U.add_edges_from((u,v) for u,v in G.edges if edge(u,v) not in fixed)
    trees=[]; free=[]; rhs={v:1 for v in G}
    for e,b in fixed.items():
        for v in e: rhs[v]^=b
    for C in nx.connected_components(U):
        r=next(iter(C)); T=list(nx.bfs_edges(U,r)); trees.append((r,T))
        if sum(rhs[v] for v in C)%2:return 0
        te={edge(u,v) for u,v in T}
        free.extend(edge(u,v) for u,v in U.subgraph(C).edges if edge(u,v) not in te)
    total=0
    for mask in range(1<<len(free)):
        b=dict(fixed); r=dict(rhs)
        for j,e in enumerate(free):
            x=(mask>>j)&1; b[e]=x
            for v in e:r[v]^=x
        for root,T in trees:
            for u,v in reversed(T):
                b[edge(u,v)]=r[v];r[u]^=r[v]
            assert r[root]==0
        total+=verify(G,h,A,b)
    return total


def count_roots_core(G,h):
    result=core(G,h)
    if result is None:return 0
    A,_,_,fixed,removed=result
    a=len(G)//(6*h+2)
    total=0
    for X in combinations(A-removed,a):
        z=nx.multi_source_dijkstra_path_length(G,X)
        if valid(G,z,h,A) and all(b==int(min(z[u],z[v])%2==0)
                                  for e,b in fixed.items() for u,v in [tuple(e)]):
            total+=1
    return total


def sharp(h,a):
    m=3*a; G=nx.Graph()
    for i in range(m):
        for k in range(h):
            G.add_edge(2*(k*m+i),2*(k*m+i)+1)
            G.add_edge(2*(k*m+i)+1,2*(k*m+(i+1)%m))
        for k in range(h-1):G.add_edge(2*(k*m+i)+1,2*((k+1)*m+i))
    word=[i for i in range(a-1) for _ in range(2)]+[a-1]*3+list(range(a-2,-1,-1))
    for i,j in enumerate(word):
        G.add_edge(2*h*m+j,2*i)
        G.add_edge(2*h*m+a+j,2*((h-1)*m+i)+1)
    X=set(range(2*h*m,2*h*m+a)); z=nx.multi_source_dijkstra_path_length(G,X)
    return G,z


def switch(k,reflected=False):
    m=24*k; G=nx.Graph(); E=[]
    for t in range(m):
        for s in (0,1):E.append((2*t+s,2*((t+1)%m)+s))
        if t%4!=2:E.append((2*t,2*t+1))
    for s in (0,1):
        for g in range(k):
            b=2*m+4*(s*k+g);root=b+3
            for j in range(3):E.extend(((b+j,2*(24*g+8*j+2)+s),(b+j,2*(24*g+8*j+6)+s),(b+j,root)))
    G.add_edges_from(E); z={}
    for t in range(m):
        a=min(t%8,8-t%8)
        if reflected:a=4-a
        z[2*t]=a;z[2*t+1]=a+1
    for s in (0,1):
        for g in range(k):
            b=2*m+4*(s*k+g)
            for j in range(3):z[b+j]=1 if s==0 else 4
            z[b+3]=0 if s==0 else 5
    return G,z


def direct(G,h):
    if len(G)%(6*h+2):return 0
    A={v for v,c in nx.bipartite.color(G).items() if c==0}; a=len(G)//(6*h+2)
    return sum(valid(G,nx.multi_source_dijkstra_path_length(G,X),h,A) for X in combinations(A,a))


def inspect_state(G,z,h):
    A={v for v in G if z[v]%2==0}; assert valid(G,z,h,A)
    a=len(G)//(6*h+2); _,emb=nx.check_planarity(G)
    cycles,components=candidates(G,a,emb,A)
    actual=nx.Graph();actual.add_edges_from((u,v) for u,v in G.edges if min(z[u],z[v])%2==1)
    pure={frozenset(C) for C in cycles}; R=[frozenset(C) for C in nx.connected_components(actual)]
    impure=sum(C not in pure for C in R)
    assert impure<=2*a-2
    true=set(R)&pure; Jtrue=0
    for J in components:
        sets={frozenset(cycles[j]) for j in J}
        assert not sets&true or sets<=true
        if sets<=true:Jtrue+=1
        if sum(map(len,sets))>18*a*a:assert sets<=true
    assert Jtrue<=6*a-5
    result=core(G,h);assert result is not None
    A2,_,_,fixed,removed=result
    if A2!=A:z={v:2*h+1-z[v] for v in G};A=A2
    assert all(bit==int(min(z[u],z[v])%2==0) for e,bit in fixed.items() for u,v in [tuple(e)])
    return impure,len(removed),len(G)-len(removed)


def turns(word):return sum(x!=y for x,y in zip(word,word[1:]+word[:1]))


def check_words():
    ntest=0
    for m in range(2,8):
        for mask in range(1<<(2*m)):
            sides=[(mask>>j)&1 for j in range(2*m)]
            best=0
            for cut in range(2*m):
                seq=[(cut+j)%(2*m) for j in range(2*m)]
                w=[j%2 for j in seq if sides[j]==0]+[j%2 for j in reversed(seq) if sides[j]==1]
                best=max(best,turns(w))
            pure=all(sides[j]==(sides[0]^(j%2)) for j in range(2*m))
            assert (best==2)==pure and (pure or best>=4)
            ntest+=1
    return ntest


if __name__=='__main__':
    print('turn words',check_words())
    seen=Counter()
    for h in (2,3,4,7,12,25,40):
        for a in (1,2,3,4):
            G,z=sharp(h,a); imp,forced,free=inspect_state(G,z,h)
            seen['sharp']+=1;seen['forced']+=bool(forced)
            if a==1 or (h>=12 and a<=2):
                c=count(G,h);assert c==count_roots_core(G,h)==1,(h,a,c);seen['exact sharp']+=1
    for k in (1,2,3):
        for reflected in (False,True):
            G,z=switch(k,reflected);inspect_state(G,z,2);seen['switch']+=1
    for h,a in ((2,1),(3,1),(2,2)):
        G,z=sharp(h,a);assert direct(G,h)==count(G,h)==count_roots_core(G,h)==1;seen['direct']+=1
    for n in (14,20,28):
        G=nx.circular_ladder_graph(n//2)
        if nx.is_bipartite(G):
            for h in range(2,6):
                if n%(6*h+2)==0:
                    assert direct(G,h)==count(G,h)==count_roots_core(G,h);seen['negative compare']+=1
    print(dict(seen))
