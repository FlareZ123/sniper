#!/usr/bin/env python3
"""Exact diagnostics for mixed-residue cubic cores; Python 3 + NetworkX 3.x.
No computation is a premise of the analytic theorem. Types 0,1,2 mean base
thread lengths 3,4,5. The checker uses independent omission enumeration,
quarter-integer expectations and actual local binary-word enumeration.
"""
import itertools as it
import random
from collections import Counter
from fractions import Fraction
import networkx as nx


def local_word(length, p, q):
    m = length - 1
    return max(sum((p,) + x + (q,)) for x in it.product((0, 1), repeat=m-2)
               if '111' not in ''.join(map(str, (p,) + x + (q,))))


def data(n, edges, types):
    adj = [[] for _ in range(n)]
    K1 = nx.Graph(); K1.add_nodes_from(range(n))
    d0 = [0]*n
    for i, ((u,v), t) in enumerate(zip(edges,types)):
        adj[u].append(i); adj[v].append(i)
        if t==0: d0[u]+=1; d0[v]+=1
        if t==1: K1.add_edge(u,v)
    assert all(len(a)==3 for a in adj)
    comps = [sorted(c) for c in nx.connected_components(K1)]
    where = {v:i for i,c in enumerate(comps) for v in c}
    color = {}; tree = set()
    for i,c in enumerate(comps):
        H=K1.subgraph(c)
        if len(c)==1: color[c[0]]=0
        else: color.update(nx.bipartite.color(nx.minimum_spanning_tree(H)))
        if H.number_of_edges()==len(c)-1: tree.add(i)
    Q=nx.Graph(); Q.add_nodes_from(tree)
    E2=[(u,v) for (u,v),t in zip(edges,types) if t==2]
    for u,v in E2:
        i,j=where[u],where[v]
        if i!=j and i in tree and j in tree: Q.add_edge(i,j)
    matching=nx.max_weight_matching(Q,maxcardinality=True)
    matched=set(v for e in matching for v in e)
    bad={v for v in range(n) if d0[v] or K1.degree(v)==0}
    elig=set(range(n))-bad
    return adj,K1,d0,comps,where,color,tree,E2,matching,matched,elig


def omission_exact(adj,edges,types):
    best=len(adj)
    for omitted in it.product(*adj):
        loss=0
        for i,((u,v),t) in enumerate(zip(edges,types)):
            a,b=omitted[u]==i,omitted[v]==i
            loss += (int(a)+int(b) if t==0 else int(a and b) if t==1 else int(a or b))
        best=min(best,loss)
    return best


def certify(n,edges,types,brute=False):
    adj,K1,d0,comps,where,color,tree,E2,matching,matched,S=data(n,edges,types)
    tau,nu=len(tree),len(matching)
    counts=Counter(types); L0=3*n+counts[2]-tau+nu
    if brute: assert omission_exact(adj,edges,types)==tau-nu
    def quarter_prob(u,v,A):
        if u not in A or v not in A: return 0
        if where[u]!=where[v]: return 1
        return 2*int(color[u]==color[v])
    charge=[Fraction(3,2)*(d0[v]-int(v not in S)) for v in range(n)]
    for u,v in E2:
        h=1-Fraction(3,8)*quarter_prob(u,v,S)
        charge[u]+=h; charge[v]+=h
    U={c[0] for i,c in enumerate(comps) if i in tree-matched and len(c)==1 and d0[c[0]]==0}
    for u,v in E2:
        if u in U:
            assert v not in U; charge[u]+=Fraction(1,6); charge[v]-=Fraction(1,6)
        if v in U:
            assert u not in U; charge[v]+=Fraction(1,6); charge[u]-=Fraction(1,6)
    delete=set(); bonus=[Fraction(0) for _ in comps]; repair_counts=Counter()
    adj2=[[] for _ in range(n)]
    for u,v in E2: adj2[u].append(v); adj2[v].append(u)
    for i in tree:
        c=comps[i]
        if len(c)==1: continue
        leaves=[v for v in c if K1.degree(v)==1]
        pure=[v for v in leaves if not d0[v]]
        if len(leaves)==3 and len(pure)==3 and all(set(adj2[v])==set(leaves)-{v} for v in leaves) and len({color[v] for v in leaves})==1:
            delete.update(leaves[:2]); bonus[i]+=Fraction(3,2); repair_counts['triangle']+=1
        if len(leaves)==2 and len(pure)==2:
            a,b=leaves
            if b not in adj2[a] or color[a]!=color[b]: continue
            other=[next(v for v in adj2[a] if v!=b),next(v for v in adj2[b] if v!=a)]
            same=[j for j in range(2) if where[other[j]]==i and color[other[j]]==color[leaves[j]]]
            if same:
                delete.add(leaves[same[0]]); bonus[i]+=Fraction(3,2); repair_counts['internal']+=1
            elif all(where[v]!=i and v in S for v in other):
                delete.add(a); bonus[i]+=Fraction(3,8); repair_counts['external']+=1
    Sp=S-delete
    H=sum(charge)+sum(bonus)
    q4=2*len(Sp)-sum(quarter_prob(u,v,Sp) for u,v in E2)
    Hactual=3*counts[0]+2*counts[2]-Fraction(3,2)*(n-len(S))+3*(Fraction(q4,4)-Fraction(len(S),2))
    # Hactual is base charge + all improvement.
    assert Hactual>=H
    for i,c in enumerate(comps):
        h=sum(charge[v] for v in c)+bonus[i]
        lower=0 if i not in tree else Fraction(7,6) if i in matched and len(c)==1 and d0[c[0]]==0 else Fraction(5,3) if i in matched else 2
        assert h>=lower,(i,c,h,lower,edges,types)
    assert H>=2*tau-2*nu
    # Average cover formula and integer domination upper, no floating point.
    gamma_avg=Fraction(n+counts[1]+counts[2])-Fraction(q4,4)
    assert 3*gamma_avg<=2*L0
    if n<=8:
        # Independent exact optimization of this cover family.
        mx=0
        ss=sorted(S)
        for bits in range(1<<len(ss)):
            C={ss[i] for i in range(len(ss)) if bits>>i&1}
            if all(any(v not in C for v in K1.neighbors(u)) for u in C):
                mx=max(mx,len(C)-sum(u in C and v in C for u,v in E2))
        assert Fraction(mx)>=Fraction(q4,4)
    return repair_counts, Fraction(2*L0)-3*gamma_avg


def main():
    rng=random.Random(20261203)
    words=0
    for length in range(3,16):
        t=length%3; base=(3,4,5)[t]; k=(length-base)//3
        for p,q in it.product((0,1),repeat=2):
            want=2*k+(p+q if t==0 else 1+int(p or q) if t==1 else 2+int(p and q))
            assert local_word(length,p,q)==want; words+=1
    counts=Counter(); trials=brutes=0; minslack=None
    def run(n,E,T,brute):
        nonlocal trials,brutes,minslack
        c,s=certify(n,E,T,brute); counts.update(c); trials+=1; brutes+=brute
        minslack=s if minslack is None else min(minslack,s)
    E=list(it.combinations(range(4),2))
    for T in it.product(range(3),repeat=6): run(4,E,T,True)
    for n in (6,8,10,12,16,24,32,48,64):
        for j in range(150):
            G=nx.random_regular_graph(3,n,seed=rng.randrange(1<<31)); E=sorted(tuple(sorted(e)) for e in G.edges())
            # Include strongly biased mixtures to hit rare local regimes.
            weights=rng.choice([(1,1,1),(1,4,1),(1,1,4),(4,1,1),(0,1,2),(1,2,0),(2,0,1)])
            T=rng.choices(range(3),weights=weights,k=len(E)); run(n,E,T,n<=8 and j<50)
    print('PASS',words,'local words;',trials,'cubic mixtures;',brutes,'exact omission censuses;',dict(counts),'repairs; minimum average slack',minslack)

if __name__=='__main__': main()
