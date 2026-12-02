"""Exact diagnostics for sharp F2 inequality and extension rules."""
from itertools import combinations, combinations_with_replacement, permutations, product
from random import Random
import networkx as nx

def score(n, edges, mask):
    adj=[0]*n
    for a,b in edges:
        adj[a]|=1<<b; adj[b]|=1<<a
    rem=mask; c=0
    while rem:
        c+=1; front=rem&-rem; rem^=front
        while front:
            x=front&-front; front^=x
            new=adj[x.bit_length()-1]&rem
            rem^=new; front|=new
    return mask.bit_count()+2*c

def graph_case(G):
    G=nx.convert_node_labels_to_integers(G); n=len(G); e=list(G.edges())
    f=max(score(n,e,s) for s in range(1<<n))
    assert 15*f>=7*(4*n-len(e)),(n,e,f)
    return f

E=list(combinations(range(4),2))
WITNESSES={
    (0,0,0,0,0,0):(0,1,2,3),
    (0,0,0,0,0,1):(0,1,2,3,4,5),
    (0,0,0,0,0,2):(0,1,4,6,7),
    (0,0,0,0,1,1):(0,4,5,6,7),
    (0,0,1,1,0,0):(0,3,5,6,7),
    (0,0,0,0,0,3):(0,1,4,6,8,9),
    (0,0,0,0,1,2):(0,4,5,6,8,9),
    (0,0,0,1,1,1):(0,4,5,6,7,8,9),
    (0,0,1,0,1,1):(0,5,6,7,8,9),
    (0,0,1,1,0,1):(0,5,6,7,8,9),
    (0,0,1,2,0,0):(0,3,5,6,8,9),
}

def canon(mult):
    return min(tuple(mult[E.index(tuple(sorted((p[a],p[b]))))] for a,b in E)
               for p in permutations(range(4)))

def check_k4():
    cases=set()
    for k in range(4):
        cases.update(canon(tuple(ind.count(i) for i in range(6)))
                     for ind in combinations_with_replacement(range(6),k))
    assert cases==set(WITNESSES)
    for mult,S in WITNESSES.items():
        n=4; edges=[]
        for (u,v),k in zip(E,mult):
            P=[u]+list(range(n,n+2*k))+[v]; n+=2*k
            edges+=list(zip(P,P[1:]))
        f=score(n,edges,sum(1<<u for u in S))
        assert 15*f>=7*(4*n-len(edges)),(mult,S,f)
    print('K4 orbit witnesses:',len(cases))

def group_gain(ks,selected,direct):
    edges=[]; n=2; S=set(selected)
    for k in ks:
        P=[0]+list(range(n,n+2*k))+[1]; n+=2*k
        edges+=list(zip(P,P[1:]))
    if direct: edges.append((0,1))
    base_mask=sum(1<<v for v in S)
    baseline=score(2,[(0,1)],base_mask)
    opt=max(score(n,edges,mask) for mask in range(1<<n) if mask&3==base_mask)
    return opt-baseline

def check_groups():
    cases=0
    for p in (1,2,3):
        for direct in (False,True):
            if direct and p==1:continue
            for ks in product(range(1,4),repeat=p-int(direct)):
                if sum(ks)>6:continue
                K=sum(ks); q=p-1
                for S in ((),(0,),(1,),(0,1)):
                    gain=group_gain(ks,S,direct)
                    loss=(sum(1 if k==1 else 2 for k in ks) if direct else
                          (3 if p==3 and K==3 else 2*q))
                    predicted=3*K-(loss if len(S)==2 else 0)
                    assert gain>=predicted,(ks,S,direct,gain,predicted)
                    cases+=1
                assert 15*loss<=9*K+15*q
    print('Parallel-group endpoint cases:',cases)

def main():
    count=tight=0
    for G in nx.graph_atlas_g():
        if not len(G):continue
        f=graph_case(G); count+=1
        tight+=15*f==7*(4*len(G)-G.number_of_edges())
    assert tight>0
    print('Exact graph atlas:',count,'graphs;',tight,'tight')
    check_k4(); check_groups()
    rng=Random(24); count=0
    for n in (8,10,12,14,16):
        for _ in range(10):
            G=nx.random_regular_graph(3,n,seed=rng.randrange(1<<32))
            for e in list(G.edges()):
                if rng.random()<0.25:G.remove_edge(*e)
            graph_case(G); count+=1
    print('Random subcubic graphs:',count)
if __name__=='__main__':main()
