#!/usr/bin/env python3
"""Exact abstract cut-form and finite profile diagnostics for 3EC double rings."""
from itertools import product, combinations
from collections import Counter
from random import Random
import networkx as nx

def states():
    out=[(False,0,(b,b),(b,b)) for b in (0,1)]
    for bits in product((0,1), repeat=4):
        t=sum(bits);L=bits[:2];R=bits[2:]
        for c in range(max(1,3-t,t-1),5):
            if c<=2 and len(set(L))==len(set(R))==1 and L!=R:continue
            out.append((True,c,L,R))
    return out

def check_cuts(n):
    A=states(); counts=Counter()
    trans={(a,b):b[1]+sum(x!=y for x,y in zip(a[3],b[2])) for a in A for b in A}
    def walk(word,cost):
        if len(word)==n:
            total=cost+sum(x!=y for x,y in zip(word[-1][3],word[0][2]))
            if total>4:return
            split=[i for i,a in enumerate(word) if a[0]]
            if not split:
                colors=[a[2][0] for a in word]
                switches=sum(colors[i]!=colors[(i+1)%n] for i in range(n))
                assert switches in (0,2)
                assert total==2*switches
                counts['whole']+=1
            else:
                assert total>=3 and len(split)<=2
                if len(split)==2:assert (split[1]-split[0]) in (1,n-1)
                assert len({a[2][0] for a in word if not a[0]})==1
                counts['local']+=1
            return
        for b in A:
            z=cost+trans[word[-1],b]
            if z<=4:walk(word+[b],z)
    for a in A:walk([a],a[1])
    return counts

def subsets(X):
    L=sorted(X)
    for bits in range(1<<len(L)):
        yield frozenset(L[i] for i in range(len(L)) if bits>>i&1)

def ring(templates):
    G=nx.MultiGraph(); beads=[]; ports=[]
    for typ in templates:
        m=1 if typ==0 else 3 if typ==3 else 2
        U=list(range(len(G),len(G)+m));G.add_nodes_from(U);beads.append(set(U))
        if typ in (1,2):
            for _ in range(typ):G.add_edge(*U)
            ports.append([U[0],U[1],U[0],U[1]])
        elif typ==3:
            for a,b in combinations(U,2):G.add_edge(a,b)
            ports.append([U[0],U[1],U[1],U[2]])
        else:ports.append(U*4)
    for i in range(len(beads)):
        for j in range(2):G.add_edge(ports[i][2+j],ports[(i+1)%len(beads)][j])
    return G,beads,ports

def cut(G,X):return sum((a in X)!=(b in X) for a,b in G.edges())
def conn(G,X):return bool(X) and nx.is_connected(nx.Graph(G.subgraph(X)))

def profiles(G,part,ext,labels,D,admissible,mixed):
    out=set()
    for X in subsets(part-D):
        if not admissible(X,mixed):continue
        support=frozenset(labels[v] for v in X)
        if not mixed:
            if conn(G,X):out.add((support,()))
            continue
        blocks=[];ok=True
        for C in nx.connected_components(nx.Graph(G.subgraph(X))):
            q=frozenset(t for t,v in ext.items() if v in C)
            if not q:ok=False;break
            blocks.append(q)
        if ok:out.add((support,tuple(sorted(blocks,key=lambda z:sorted(z)))))
    return out

def check_profiles(types,protected,seed):
    G,beads,ports=ring(types);n=len(beads);P=set.union(*(beads[i] for i in protected));
    labs={v:i for i,B in enumerate(beads) for v in B}
    rng=Random(seed); oriented=[]
    for X in subsets(P):
        if X and cut(G,X)<=4:oriented.append((X,rng.randrange(2)))
    def adm(X,mixed):
        return all(bool(X&U) if choose else (mixed or bool(X-U)) for U,choose in oriented)
    external={}
    for i in range(n):
        for j in range(4):
            k=(i-1)%n if j<2 else (i+1)%n
            if (i in protected)!=(k in protected) or i not in protected:
                external[(i,j)]=ports[i][j]
    parts=[P]+[beads[i] for i in range(n) if i not in protected]
    ext=[{t:v for t,v in external.items() if v in W} for W in parts]
    links=[((i,2+j),((i+1)%n,j)) for i in range(n) for j in range(2)
           if not(i in protected and (i+1)%n in protected)]
    valid=[]
    for X in subsets(set(G)):
        if not conn(G,X):continue
        supp=frozenset(labs[v] for v in X)
        if X-P and len(supp)<2:continue
        if adm(X&P,bool(X-P)):valid.append((X,supp))
    counts=0; cached={}
    for d in range(5):
      for ds in combinations(G,d):
        D=set(ds);brute={s for X,s in valid if not(X&D)}
        def prof(k,mixed):
            key=(k,mixed,frozenset(D&parts[k]))
            if key not in cached:
                cached[key]=profiles(G,parts[k],ext[k],labs,D,adm if k==0 else (lambda X,m:True),mixed)
            return cached[key]
        possible={s for s,_ in prof(0,False)}
        for choices in product(*(prof(i,True) for i in range(len(parts)))):
            if not any(s for s,_ in choices[1:]):continue
            support=frozenset().union(*(s for s,_ in choices))
            if len(support)<2:continue
            comps=[b for _,blocks in choices for b in blocks]
            A=nx.Graph();A.add_nodes_from(range(len(comps)))
            idx={t:i for i,b in enumerate(comps) for t in b}
            A.add_edges_from((idx[a],idx[b]) for a,b in links if a in idx and b in idx)
            if nx.is_connected(A):possible.add(support)
        assert possible==brute,(types,protected,D,possible,brute)
        counts+=1
    return counts

def main():
    total=Counter()
    for n in range(5,10):
        c=check_cuts(n);total.update(c);print('cut',n,dict(c),flush=True)
    q=0
    for types,P in [([0,1,0,2,0],{0,1,4}),([1,0,3,0,1],{1,2,3}),
                    ([0,0,1,0,0,2],{0,1,3}),([2,1,0,0,0],{0,3,4})]:
        q+=check_profiles(types,P,301+q)
    print('PASS',dict(total),'exact deletion-profile comparisons',q)

if __name__=='__main__':main()
