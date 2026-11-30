"""Exact finite cubic-spectrum search; NetworkX graph atlas (core order <=7)."""
import math
from collections import defaultdict
import networkx as nx

def compositions(s,n):
    if n==1:
        yield (s,)
        return
    for i in range(s+1):
        for v in compositions(s-i,n-1):
            yield (i,)+v

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return tuple(c)

def target(a,b,c,k):
    q=(c,b,a,1)
    p=(1,)
    for _ in range(k):
        p=mul(p,q)
    return (0,)*((a-3)*k)+p

def valid_leaf_counts(g,d):
    return all(g.degree(i)+d[i]>=2 for i in g)

def dom_pol(g,d):
    N=len(g);L=sum(d);n=N+L;full=(1<<N)-1
    S=0;closed=[]
    for i in range(N):
        if d[i]:
            S|=1<<i
        closed.append((1<<i)|sum(1<<j for j in g[i]))
    U=full^S
    D=[0]*(n+1)
    for A in range(1<<N):
        mask=0;k=0;leaves=0
        for i in range(N):
            if A>>i&1:
                mask|=closed[i];k+=1;leaves+=d[i]
        if mask&U!=U:
            continue
        base=k+L-leaves
        for j in range(leaves+1):
            D[base+j]+=math.comb(leaves,j)
    return tuple(D)

def brute_dom(g):
    n=len(g);full=(1<<n)-1
    N=[(1<<i)|sum(1<<j for j in g[i]) for i in range(n)]
    ans=[0]*(n+1)
    for mask in range(1<<n):
        cover=0
        for i in range(n):
            if mask>>i&1:
                cover|=N[i]
        if cover==full:
            ans[mask.bit_count()]+=1
    return tuple(ans)

def verify_witnesses():
    cases=[
        (4,"01,02,03,12,23",(0,2,6,4,1)),
        (5,"01,04,12,23,34",(0,0,5,10,5,1)),
        (5,"01,03,04,12,23,34",(0,0,7,10,5,1)),
        (5,"02,03,04,12,13,14,24",(0,0,9,10,5,1)),
        (7,"01,03,04,12,23,24,36,45,56",(0,0,0,20,32,21,7,1)),
        (4,"01,02,03,12,13,23",(0,4,6,4,1)),
        (8,"01,02,03,04,15,16,25,26,35,37,45,47,67",(0,0,0,32,64,56,28,8,1)),
        (4,"01,02,03",(0,1,3,4,1)),
        (4,"01,03,12,13",(0,1,5,4,1)),
        (5,"01,04,12,23",(0,0,3,8,5,1)),
        (5,"01,13,14,23,24",(0,0,4,9,5,1)),
    ]
    for n,edges,pol in cases:
        g=nx.Graph()
        g.add_nodes_from(range(n))
        g.add_edges_from(tuple(map(int,e)) for e in edges.split(","))
        assert brute_dom(g)==pol
    print("verified",len(cases),"pinned witness polynomials")

def verify_support_lemma(atlas):
    checked=0
    for g in atlas:
        n=len(g)
        if n<3 or not nx.is_connected(g):
            continue
        leaves=[i for i in g if g.degree(i)==1]
        if not leaves:
            continue
        supports={next(iter(g[i])) for i in leaves}
        s=len(supports);L=len(leaves);R=n-L-s
        pol=brute_dom(g)
        gamma=next(i for i,v in enumerate(pol) if v)
        assert 5*(gamma-s)<=2*R
        s1=sum(sum(g.degree(j)==1 for j in g[i])==1 for i in supports)
        assert pol[gamma]<=2**s1*math.comb(R,gamma-s)
        pairs={frozenset([i,next(iter(g[i]))]) for i in leaves}
        triples={frozenset([i,*g[i]]) for i in g if g.degree(i)==2}
        C=sum(not any(pair<=triple for pair in pairs) for triple in triples)
        A=sum(math.comb(sum(g.degree(j)==1 for j in g[i]),2) for i in supports)
        # Coefficient in D(y-1), exact binomial expansion.
        def shifted_coeff(j):
            return sum(pol[t]*math.comb(t,j)*(-1)**(t-j) for t in range(j,n+1))
        assert shifted_coeff(n-2)==-L
        assert shifted_coeff(n-3)==A-C
        assert C<=R
        checked+=1
    print("support/moment regression:",checked,"connected leaf-containing atlas graphs")

if __name__=="__main__":
    atlas=nx.graph_atlas_g()
    verify_witnesses()
    verify_support_lemma(atlas)
    found={}
    total=0
    for a,b,cs in [(4,4,[2,4,6]),(4,5,[1,3,5]),(5,8,[1,3,5,7,9,11,13,15,17]),(5,9,[2,4,8,10,12,14,16])]:
        ell=a*(a-1)//2-b
        for k in range(1,5):
            L=ell*k;N=a*k-L
            if N>7:
                continue
            targets={target(a,b,c,k):c for c in cs}
            checked=0;counts=defaultdict(int)
            ds=list(compositions(L,N))
            for g in atlas:
                if len(g)!=N or not nx.is_connected(g):
                    continue
                for d in ds:
                    if sum(x>0 for x in d)>(a-3)*k or not valid_leaf_counts(g,d):
                        continue
                    pol=dom_pol(g,d);checked+=1
                    if pol in targets:
                        c=targets[pol];counts[c]+=1
                        if (a,b,c) not in found:
                            found[a,b,c]=(k,list(g.edges()),d,pol)
                            print("WITNESS",a,b,c,found[a,b,c],flush=True)
            total+=checked
            print("DONE",a,b,k,"checked",checked,"counts",dict(counts),flush=True)
    print("all witnesses:",found)
    assert total==32682
