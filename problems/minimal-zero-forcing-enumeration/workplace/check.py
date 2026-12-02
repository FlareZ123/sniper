import networkx as nx
from collections import deque
from fractions import Fraction
from itertools import product

def data(G):
    n=len(G); G=nx.convert_node_labels_to_integers(G)
    return n,[sum(1<<j for j in G[i]) for i in range(n)]

def closure(s,adj):
    while True:
        t=s
        for i,a in enumerate(adj):
            if s>>i&1:
                w=a&~s
                if w and w&(w-1)==0: t|=w
        if t==s:return s
        s=t

def minimize(s,adj):
    full=(1<<len(adj))-1
    assert closure(s,adj)==full
    for i in range(len(adj)):
        if s>>i&1 and closure(s^(1<<i),adj)==full:s^=1<<i
    return s

def enum(adj):
    n=len(adj); full=(1<<n)-1
    rules=[(1<<j,(a|(1<<i))^(1<<j)) for i,a in enumerate(adj) for j in range(n) if a>>j&1]
    q=deque([minimize(full,adj)]); seen=set(q)
    while q:
        s=q.popleft()
        for v,p in rules:
            if s&v:
                t=minimize((s^v)|p,adj)
                if t not in seen:seen.add(t);q.append(t)
    return seen

def brute(adj):
    n=len(adj);full=(1<<n)-1
    return {s for s in range(full+1) if closure(s,adj)==full and all(closure(s^(1<<i),adj)!=full for i in range(n) if s>>i&1)}

def main():
    ng=nm=0
    for G in nx.graph_atlas_g():
        n,adj=data(G); expected=brute(adj); found=enum(adj)
        assert expected==found
        ng+=1;nm+=len(found)
        d=max(map(int.bit_count,adj),default=0); k=min(map(int.bit_count,found))-sum(a==0 for a in adj)
        if d:
            D=d*d; lam=Fraction(1,D)
            assert len(found)>=(1+lam/(1+lam)**D)**k
        if d and all(a.bit_count()==d for a in adj):
            D=2*d;lam=Fraction(1,D)
            assert len(found)>=(1+lam/(1+lam)**D)**k
    print(f'Atlas: {ng} graphs; {nm} minimal sets; enumeration and exact rational lower bounds PASS')
    trials=0
    for k in range(1,5):
        for L in range(4,9):
            G=nx.path_graph(k)
            for i in range(k):
                b=k+i;G.add_edge(i,b)
                for j in range(2):
                    path=[b]+[2*k+(2*i+j)*L+t for t in range(L)]
                    nx.add_path(G,path)
            n,adj=data(G)
            order={v:i for i,v in enumerate(G)}
            full=(1<<n)-1
            for choices in product(range(1,L-2),repeat=k):
                pairs=[]
                for i,t in enumerate(choices):
                    v=2*k+2*i*L+t
                    pairs.extend([order[v],order[v+1]])
                pairmask=sum(1<<i for i in pairs)
                initial=pairmask|sum(1<<order[i] for i in range(k))
                assert closure(initial,adj)==full
                assert all(closure(initial^(1<<i),adj)!=full for i in pairs)
                result=minimize(initial,adj); assert result&pairmask==pairmask
                trials+=1
    print(f'Connected subcubic examples: {trials} seed-pair choices PASS')

if __name__ == '__main__':
    main()
