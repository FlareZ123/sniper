"""Explicit bounded and exact tuft/false-twin correspondence; Theorem 4 bijection."""
from chain_bijection_agent1 import State, stats, quotient, pack, unpack, left, check_state
from collections import Counter
from itertools import combinations
import random
import networkx as nx


def false_number(G):
    groups=Counter(frozenset(G[v]) for v in G)
    return max(groups.values(),default=1)-1


def twin_stats(G): return stats(G)[0],false_number(G)


def is_star(G):
    return len(G)>=3 and sorted(dict(G.degree()).values())==[1]*(len(G)-1)+[len(G)-1]


def twin_unpack(A,s,t):
    """Expand S blocks into cliques and T blocks into independent sets."""
    G=nx.Graph(); patches=[]; S=[[] for _ in A.S]; T=[[] for _ in A.T]
    for i,b in enumerate(A.bare):
        blocks=[]
        for _ in range(b):
            v=len(G); G.add_node(v); blocks.append([v])
        for rows,k,kind,marked in [(A.S,s+2,'S',S),(A.T,t+2,'T',T)]:
            for j,row in enumerate(rows):
                for _ in range(row[i]):
                    block=list(range(len(G),len(G)+k)); G.add_nodes_from(block)
                    if kind=='S': G.add_edges_from(combinations(block,2))
                    blocks.append(block); marked[j].append(block)
        assert blocks
        for B,C in combinations(blocks,2): G.add_edges_from((u,v) for u in B for v in C)
        patches.append([v for B in blocks for v in B])
    for i,j in A.M.edges: G.add_edges_from((u,v) for u in patches[i] for v in patches[j])
    return G,S,T


def twin_pack(G,S,T):
    """Contract marked blocks then take true-twin quotient of root graph."""
    groups=[]; data=[]; occupied=set()
    for kind,batches in [('S',S),('T',T)]:
        for j,batch in enumerate(batches):
            assert batch
            for B in batch:
                assert not occupied.intersection(B)
                occupied.update(B); groups.append(B); data.append((kind,j))
    for v in G:
        if v not in occupied: groups.append([v]); data.append(('bare',0))
    H=nx.Graph(); H.add_nodes_from(range(len(groups)))
    idx={v:i for i,B in enumerate(groups) for v in B}
    H.add_edges_from((idx[u],idx[v]) for u,v in G.edges if idx[u]!=idx[v])
    M,cells=quotient(H)
    bare=tuple(sum(data[v][0]=='bare' for v in C) for C in cells)
    def vectors(kind,batches):
        return tuple(tuple(sum(data[v]==(kind,j) for v in C) for C in cells) for j in range(len(batches)))
    return State(M,bare,vectors('S',S),vectors('T',T))


def twin_groups(G,true):
    groups={}
    for v in G:
        key=frozenset([v,*G[v]]) if true else frozenset(G[v])
        groups.setdefault(key,[]).append(v)
    return list(groups.values())


def twin_toggle(G,batches,k,true):
    """Return toggled batch list, or None if no eligible class."""
    classes=twin_groups(G,true)
    if max(map(len,classes))<k:
        assert not batches
        return None
    marked={v for batch in batches for B in batch for v in B}
    add=[]
    for C in classes:
        free=[v for v in C if v not in marked]
        for i in range(0,len(free)-k+1,k): add.append(free[i:i+k])
    if add: return batches+[add]
    assert batches
    return batches[:-1]


def twin_left(A,s,t):
    """Sign-reversing involution for twin-bounded graphs (one negative exception)."""
    G,S,T=twin_unpack(A,s,t)
    if not nx.is_connected(G):
        assert len(G)==t+2 and G.number_of_edges()==0 and not S and len(T)==1 and len(T[0])==1
        return None
    # True and false nontrivial twin classes are disjoint, so markings never overlap.
    B=twin_toggle(G,S,s+2,True)
    if B is not None: return twin_pack(G,B,T)
    B=twin_toggle(G,T,t+2,False)
    if B is not None: return twin_pack(G,S,B)
    return None


METRICS=Counter()


def bounded_twin(G,s,t,reverse=False,validate=False):
    """Leaf cap -> false twin cap (or reverse), on connected nonstars n>=3."""
    assert len(G)>=3 and not is_star(G)
    a,b=twin_stats(G) if reverse else stats(G)
    assert a<=s and b<=t
    A=twin_pack(G,[],[]) if reverse else pack(G,{},t)
    first,second=(left,twin_left) if reverse else (twin_left,left)
    n=len(G); steps=0
    while True:
        if validate: check_state(A,s,t,n)
        B=first(A,s,t)
        if B is None:
            if reverse:
                H,marks=unpack(A,t); assert not marks
                a,b=stats(H)
            else:
                H,S,T=twin_unpack(A,s,t); assert not S and not T
                a,b=twin_stats(H)
            assert len(H)==n and nx.is_connected(H) and not is_star(H) and a<=s and b<=t
            METRICS['max_path']=max(METRICS['max_path'],steps)
            METRICS['bounded_calls']+=1; METRICS['steps']+=steps
            return H
        if validate:
            check_state(B,s,t,n)
            assert (len(A.S)+len(A.T)-len(B.S)-len(B.T))%2==1
        A=second(B,s,t); assert A is not None
        if validate: assert (len(A.S)+len(A.T)-len(B.S)-len(B.T))%2==1
        steps+=2


def exact_twin(G,reverse=False,validate=False):
    """Preserve exact sibling statistic and convert tuft to false twin statistic."""
    a,b=twin_stats(G) if reverse else stats(G)
    while True:
        H=bounded_twin(G,a,b,reverse,validate)
        c,d=stats(H) if reverse else twin_stats(H)
        if (c,d)==(a,b): return H
        assert c<=a and d<=b and c+d<a+b
        G=exact_twin(H,not reverse,validate)


def verify(G,rng,all_bounds=False):
    if len(G)<3 or is_star(G): return
    H=exact_twin(G,False,True)
    assert twin_stats(H)==stats(G)
    assert nx.is_isomorphic(G,exact_twin(H,True,True))
    K=exact_twin(G,True,True)
    assert stats(K)==twin_stats(G)
    assert nx.is_isomorphic(G,exact_twin(K,False,True))
    p=list(G);rng.shuffle(p); L=nx.relabel_nodes(G,dict(zip(G,p)))
    assert nx.is_isomorphic(H,exact_twin(L,False,True))
    if all_bounds:
        a,b=stats(G)
        for s in range(a,len(G)):
            for t in range(b,len(G)):
                X=bounded_twin(G,s,t,False,True)
                assert nx.is_isomorphic(G,bounded_twin(X,s,t,True,True))


def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--all-bounds',action='store_true');p.add_argument('--random',type=int,default=100)
    args=p.parse_args();rng=random.Random(99503); count=Counter(); atlas=[]
    for G in nx.graph_atlas_g():
        if len(G)>=3 and nx.is_connected(G) and not is_star(G):
            verify(G,rng,args.all_bounds);count[len(G)]+=1;atlas.append(G)
    # Theorem 4 source case: leafless true-twin-free vs bi-point-determining.
    for n in range(3,8):
        A=[G for G in atlas if len(G)==n and stats(G)==(0,0)]
        B=[G for G in atlas if len(G)==n and twin_stats(G)==(0,0)]
        assert len(A)==len(B)
        print('Theorem 4, n=',n,'both class counts',len(A))
    for _ in range(args.random):
        n=rng.randrange(3,12);G=nx.random_labeled_tree(n,seed=rng.randrange(2**32)); density=rng.choice([.0,.03,.1,.25,.5,.9])
        for u,v in combinations(G,2):
            if rng.random()<density:G.add_edge(u,v)
        verify(G,rng)
    print('atlas nonstar connected classes',dict(sorted(count.items())))
    print('random candidates',args.random)
    print('metrics',dict(METRICS))
    print('PASS: both exact directions, relabeling, and bounded inverses')

if __name__=='__main__':main()
