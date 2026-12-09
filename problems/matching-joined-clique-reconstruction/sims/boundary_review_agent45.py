import networkx as nx
from collections import Counter
from itertools import product

def target(p,q,k):
    g=nx.complete_bipartite_graph(p,q)
    g.remove_edges_from((i,p+i) for i in range(k))
    return g

def deletion(g,v):
    h=g.copy();h.remove_node(v);return h

def signature(g):
    return tuple(sorted(d for _,d in g.degree()))

def same(g,h):
    return signature(g)==signature(h) and nx.is_isomorphic(g,h)

def check(p,q,k):
    g=target(p,q,k); n=p+q
    cards=[];counts=[]
    for v in g:
        h=deletion(g,v)
        z=next((i for i,c in enumerate(cards) if same(h,c)),None)
        if z is None:cards.append(h);counts.append(1)
        else:counts[z]+=1
    vectors=set();trials=0
    for card in cards:
        card=nx.convert_node_labels_to_integers(card)
        for mask in range(1<<(n-1)):
            h=card.copy();h.add_node(n-1);h.add_edges_from((v,n-1) for v in range(n-1) if mask>>v&1);trials+=1
            if same(g,h):continue
            v=[0]*len(cards)
            for w in h:
                c=deletion(h,w)
                for i,base in enumerate(cards):
                    if same(c,base):v[i]+=1;break
            vectors.add(tuple(min(x,y) for x,y in zip(v,counts)))
    mx=max(map(sum,vectors));rn=min(sum(v) for v in product(*(range(c+1) for c in counts)) if not any(all(x<=y for x,y in zip(v,w)) for w in vectors))
    maxima=sorted(v for v in vectors if not any(v!=w and all(x<=y for x,y in zip(v,w)) for w in vectors))
    return rn,mx+1,trials,maxima

def expected(p,q,k):
    if q==1:
        if p==2:return 3,3
        if p==3 or k==1:return 3,4
        return 3,3
    if q==2:
        if p==2:return 4,4
        if p==3:return 3,[3,5,4][k]
        if p==4:return 3,5
        return 3,4
    return 4,5

if __name__=='__main__':
    total=0
    for p,q,k in [(p,1,k) for p in range(2,5) for k in range(2)]+[(p,2,k) for p in range(2,7) for k in range(3)]+[(3,3,2)]:
        rn,arn,trials,maxima=check(p,q,k);assert (rn,arn)==expected(p,q,k),(p,q,k,rn,arn);total+=trials
        print((p,q,k),(rn,arn),trials,maxima,flush=True)
    print('PASS',total,'extensions')
