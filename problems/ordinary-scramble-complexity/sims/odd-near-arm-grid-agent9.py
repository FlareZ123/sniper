#!/usr/bin/env python3
"""Exhaustive cut diagnostics for odd near-mincut arm grids.
Dependency: NetworkX. All graphs and test cases are generated deterministically.
This verifies structural lemmas, not the full MSO automaton.
"""
import itertools as it
from collections import Counter
from array import array
import random
import networkx as nx


def k4(t):
    g=nx.MultiGraph();g.add_nodes_from(range(4))
    for match,w in [([(0,1),(2,3)],t-1), ([(0,2),(1,3)],t-1), ([(0,3),(1,2)],1)]:
        for a,b in match:g.add_edges_from([(a,b)]*w)
    return g


def ladder(t,m):
    g=nx.MultiGraph();g.add_nodes_from(range(2*m))
    for a in range(m):
        g.add_edges_from([(a,(a+1)%m)]*(t-1));g.add_edges_from([(m+a,m+(a+1)%m)]*(t-1));g.add_edge(a,m+a)
    return g


def cut_data(g,k):
    vs=list(sorted(g));idx={v:i for i,v in enumerate(vs)};n=len(vs);mask=(1<<n)-1
    deg=[g.degree(v) for v in vs];adj=[[(idx[w],g.number_of_edges(v,w)) for w in g[v]] for v in vs]
    counts=array('i',[0])*(1<<n);res={}
    for s in range(1,1<<n):
        bit=s&-s;i=bit.bit_length()-1;r=s^bit
        counts[s]=counts[r]+deg[i]-2*sum(w for j,w in adj[i] if r&(1<<j))
        if s&1 and s!=mask and counts[s]<k:
            res[frozenset(vs[j] for j in range(n) if s&(1<<j))]=counts[s]
    return res


def delta(g,S):
    return sum((u in S)!=(v in S) for u,v in g.edges())


def substitute(g,owner,v,F,rng,aligned):
    base=sorted(F);z=base[0];n=max(g)+1
    mp={x:n+i for i,x in enumerate(x for x in base if x!=z)}
    p=[w for w in sorted(g[v]) for _ in range(g.number_of_edges(v,w))]
    q=[w for w in sorted(F[z]) for _ in range(F.number_of_edges(z,w))]
    assert len(p)==len(q)
    if not aligned:rng.shuffle(q)
    b=owner.pop(v);g.remove_node(v)
    for w in mp.values():g.add_node(w);owner[w]=b
    for a,c in F.edges():
        if a!=z and c!=z:g.add_edge(mp[a],mp[c])
    for a,c in zip(p,q):g.add_edge(a,mp[c])


def canon(U,V):
    return frozenset(U if min(V) in U else V-U)


def diagnostic(P,G,owner,t):
    lam=2*t-1;k=lam+2;V=set(G)
    assert nx.is_connected(G)
    B={u:{x for x in G if owner[x]==u} for u in P}
    assert all(nx.is_connected(G.subgraph(S)) for S in B.values())
    for u,S in B.items():assert delta(G,S)==P.degree(u)
    data=cut_data(G,k);qdata=cut_data(P,k)
    assert min(data.values())==min(qdata.values())==lam
    assert all(min(len(S),len(P)-len(S))==1 for S,c in qdata.items() if c==lam)
    assert all(len(S)==1 or P.degree(u)==lam for u,S in B.items())
    ports={}
    for x,y in G.edges():
        a,b=owner[x],owner[y]
        if a!=b:
            ports.setdefault((a,b),[]).append(x);ports.setdefault((b,a),[]).append(y)
    for u in P:
        for v in P[u]:assert len(ports[u,v])==P.number_of_edges(u,v)
    elig=[(u,v) for u in P for v in P[u] if u<v and P.degree(u)==P.degree(v)==lam and P.number_of_edges(u,v)==t-1]
    ch={e:[] for a,b in elig for e in [(a,b),(b,a)]}
    for U,c in data.items():
        if c!=lam:continue
        for S in (set(U),V-set(U)):
            a=owner[next(iter(S))]
            if not S<B[a]:continue
            for b in P[a]:
                if (a,b) not in ch:continue
                if all(x in S for x in ports[a,b]) and all(x not in S for w in P[a] if w!=b for x in ports[a,w]):
                    ch[a,b].append(frozenset(S))
    layers=0;maxlen=0;maxfront=0
    for a in P:
        seen=set()
        for b in P[a]:
            if (a,b) not in ch:continue
            chain=sorted(set(ch[a,b]),key=len);ch[a,b]=chain
            assert all(x<y for x,y in zip(chain,chain[1:]))
            if not chain:continue
            A=set(chain[-1]);assert not seen&A;seen|=A
            assert delta(G,A)==lam
            maxlen=max(maxlen,len(chain));layers+=len(chain)
            previous=set()
            for C in chain:
                L=set(C)-previous
                assert delta(G,L)<=3*t-1
                c=sum((u in C)!=(v in C) for u,v in G.subgraph(A).edges())
                assert c<=t;maxfront=max(maxfront,c)
                previous=set(C)
    grids=set();npairs=0
    for a,b in elig:
        for C,D in it.product(ch[a,b]+[frozenset(B[a])],ch[b,a]+[frozenset(B[b])]):
            U=set(C|D);assert delta(G,U)==2*t and nx.is_connected(G.subgraph(U))
            cut=canon(U,V);assert data[cut]==2*t
            grids.add(cut);npairs+=1
    counts=Counter()
    for U,c in data.items():
        U=set(U);D=V-U;split=any(not(S<=U or S<=D) for S in B.values())
        counts['split']+=split
        if any(U<=S or D<=S for S in B.values()):counts['inside']+=1
        elif canon(U,V) in grids:counts['grid']+=1;counts['split_grid']+=split
        else:
            assert not split,('unclassified',U,c,B)
            counts['whole']+=1
    assert counts['inside']+counts['grid']+counts['whole']==len(data)
    counts.update({'cheap':len(data),'min':sum(c==lam for c in data.values()),'pairs':npairs,'layers':layers,'high_degree_quotients':int(any(P.degree(u)>lam for u in P)), 'repeated_port_blocks':sum(len(S)>1 and any(len(set(ports[u,v]))<len(ports[u,v]) for v in P[u]) for u,S in B.items())})
    return counts,maxlen,maxfront


def main():
    rng=random.Random(921201);total=Counter();longest=front=0;trials=0
    for t in range(2,7):
        row=Counter();maxlen=0
        for i in range(16):
            P=k4(t) if i<12 else ladder(t,4)
            if i%4==3:
                u,v=rng.choice(list(P.edges()));P.add_edges_from([(u,v)]*2)
            qdata=cut_data(P,2*t+1)
            if not qdata or min(qdata.values())!=2*t-1 or any(min(len(S),len(P)-len(S))>1 for S,c in qdata.items() if c==2*t-1):continue
            G=P.copy();owner={u:u for u in P}
            for j in range(1+i%5):
                candidates=[v for v in G if G.degree(v)==2*t-1]
                if len(G)+2>18 or not candidates:break
                v=rng.choice(candidates);substitute(G,owner,v,k4(t),rng,i%2==0)
            c,l,f=diagnostic(P,G,owner,t);row.update(c);total.update(c);maxlen=max(maxlen,l);longest=max(longest,l);front=max(front,f);trials+=1
        print('t',t,'totals',dict(row),'max_chain',maxlen,flush=True)
    print('TOTAL',trials,'graphs',dict(total),'max_chain',longest,'max_front',front)
    print('PASS')

if __name__=='__main__':main()
