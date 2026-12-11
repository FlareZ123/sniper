"""Finite diagnostics for the two forcing criteria (not the general proof)."""
from itertools import combinations
from random import Random

def data(edges):
    n=len(edges); C=[0]*(1<<n); bd=C.copy()
    for t in range(1,1<<n):
        low=t&-t;i=low.bit_length()-1;r=t^low
        C[t]=C[r]+edges[i].bit_count()-2
        bd[t]=bd[r]^edges[i]
    return C,bd

def check_forced(edges,S):
    C,bd=data(edges)
    assert all(C[Q]+(bd[S]^bd[Q]).bit_count()>C[S]
               for Q in range(len(C)) if Q!=S),(edges,S)

def random_cactus(rng):
    typ=[0]; adj=[[]]
    def vertex(t):
        v=len(typ);typ.append(t);adj.append([]);return v
    def join(v,w):adj[v].append(w);adj[w].append(v)
    for _ in range(rng.randrange(1,7)):
        v=rng.randrange(len(typ));p=v
        if rng.randrange(2):
            w=vertex(1-typ[v]);join(v,w)
        else:
            for i in range(rng.choice((3,5))):
                w=vertex(1-typ[p]);join(p,w);p=w
            join(p,v)
    hs=[v for v,t in enumerate(typ) if t==1]
    for h in hs:
        while len(adj[h])<3:join(h,vertex(0))
    edges=[sum(1<<v for v in adj[h]) for h in hs]
    assert len(set(edges))==len(edges)
    return edges

def main():
    rng=Random(5204)
    for _ in range(250):
        edges=random_cactus(rng); C,bd=data(edges); full=len(C)-1
        f=[all(C[Q]+(bd[S]^bd[Q]).bit_count()>C[S]
               for Q in range(len(C)) if Q!=S) for S in range(len(C))]
        assert any(f[S] and f[full^S] for S in range(len(C)))
    tests=0
    for _ in range(250):
        n=rng.randrange(4,11);r=rng.randrange(3,min(5,n)+1)
        all_edges=[sum(1<<v for v in e) for e in combinations(range(n),r)]
        edges=rng.sample(all_edges,min(len(all_edges),rng.randrange(1,11)))
        neigh=[sum(1<<j for j,f in enumerate(edges) if i!=j and e&f)
               for i,e in enumerate(edges)]
        for __ in range(5):
            order=list(range(len(edges)));rng.shuffle(order);S=0;bad=0
            for i in order:
                if bad>>i&1:continue
                S|=1<<i;bad|=(1<<i)|neigh[i]
                for j in range(len(edges)):
                    if neigh[i]>>j&1:bad|=neigh[j]
            check_forced(edges,S);tests+=1
    print('PASS 250 incidence cacti; %d distance-3 uniform forcing classes'%tests)
if __name__=='__main__':main()
