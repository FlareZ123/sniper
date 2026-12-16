"""Exact direct modular elimination diagnostics for alternating module substitution."""
from itertools import product, combinations
from collections import Counter
from random import Random
import networkx as nx


def val(x,p,k):
    if x==0:return k
    a=0
    while a<k and x%p==0:x//=p;a+=1
    return a


def im_length(n,E,x,p,k):
    """Length of image over Z/p^k, by unit pivot / modular Smith elimination."""
    if k==0:return 0
    Q=p**k;m=len(E);A=[[0]*m for _ in range(n)]
    for t,(i,j) in enumerate(E): A[i][t]=x[j]%Q;A[j][t]=-x[i]%Q
    i=0;r=0
    while i<min(n,m):
        a,u,v=min((val(A[u][v],p,k),u,v) for u in range(i,n) for v in range(i,m))
        if a==k:break
        A[i],A[u]=A[u],A[i]
        for row in A:row[i],row[v]=row[v],row[i]
        D=p**a;unit=A[i][i]//D
        inv=pow(unit,-1,Q)
        for j in range(i,m):A[i][j]=(A[i][j]*inv)%Q
        assert A[i][i]==D
        for u in range(i+1,n):
            c=A[u][i]//D
            for j in range(i,m):A[u][j]=(A[u][j]-c*A[i][j])%Q
        # All lower entries in pivot column zero; use column operations to clear pivot row.
        for j in range(i+1,m):assert A[i][j]%D==0
        r+=k-a;i+=1
    return r


def substitute(S,modules):
    H=nx.Graph();blocks=[];at=0
    for G in modules:
        G=nx.convert_node_labels_to_integers(G);B=list(range(at,at+len(G)));blocks.append(B)
        H.add_nodes_from(B);H.add_edges_from((at+i,at+j) for i,j in G.edges);at+=len(G)
    for i,j in S.edges:H.add_edges_from(product(blocks[i],blocks[j]))
    return H,blocks


def predicted_rank(S,modules,blocks,x,p,k):
    a=[min(val(x[t],p,k) for t in B) for B in blocks]
    b=[min((a[j] for j in S.neighbors(i)),default=k) for i in S.nodes]
    base=im_length(len(S),list(S.edges),[(p**z)%(p**k) for z in a],p,k)
    base+=sum((len(B)-1)*(k-z) for B,z in zip(blocks,b))
    inner=sum(im_length(len(G),list(G.edges),[x[t]%(p**z) for t in B],p,z) for G,B,z in zip(modules,blocks,b))
    return base+inner


def dist(G,p,k):
    return Counter(im_length(len(G),list(G.edges),x,p,k) for x in product(range(p**k),repeat=len(G)))


def plus(A,B):
    return A+B


def mul(A,B):
    C=Counter()
    for i,x in A.items():
        for j,y in B.items():C[i+j]+=x*y
    return C


def dist_subst(S,modules,p,k):
    tables=[[dist(G,p,z) for z in range(k+1)] for G in modules]
    out=Counter()
    for a in product(range(k+1),repeat=len(S)):
        b=[min((a[j] for j in S.neighbors(i)),default=k) for i in S.nodes]
        r=im_length(len(S),list(S.edges),[(p**z)%(p**k) for z in a],p,k)
        r+=sum((len(G)-1)*(k-z) for G,z in zip(modules,b))
        f=Counter({r:1})
        for G,aa,bb,tab in zip(modules,a,b,tables):
            n=len(G)
            if aa<bb:
                g=Counter({i:x*p**(n*(k-bb)) for i,x in (tab[bb-aa]-tab[bb-aa-1]).items()})
            else:
                N=p**(n*(k-aa))-(p**(n*(k-aa-1)) if aa<k else 0)
                g=Counter({0:N})
            f=mul(f,g)
        out+=f
    return out


def graph(n,rng):
    G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from((i,j) for i,j in combinations(range(n),2) if rng.randrange(2));return G


def check():
    rng=Random(520102);cnt=0
    for t in range(2500):
        p=rng.choice([2,3,5]);k=rng.randrange(1,5);r=rng.randrange(1,6)
        S=graph(r,rng);mods=[graph(rng.randrange(1,5),rng) for _ in S.nodes]
        H,blocks=substitute(S,mods)
        x=[rng.randrange(p**k) if rng.randrange(3) else 0 for _ in H]
        got=im_length(len(H),list(H.edges),x,p,k)
        pred=predicted_rank(S,mods,blocks,x,p,k)
        assert got==pred,(S.edges,[list(G.edges) for G in mods],x,p,k,got,pred)
        cnt+=1
    print('random direct modular image lengths',cnt,flush=True)
    cnt=0;vectors=0
    for t in range(35):
        p=rng.choice([2,3]);k=rng.choice([1,2]);r=rng.randrange(1,4)
        S=graph(r,rng);mods=[graph(rng.randrange(1,3),rng) for _ in S]
        H,blocks=substitute(S,mods)
        if p**(k*len(H))>70000:continue
        got=dist(H,p,k);pred=dist_subst(S,mods,p,k)
        assert got==pred,(S.edges,[list(G.edges) for G in mods],p,k,got,pred)
        cnt+=1;vectors+=p**(k*len(H))
    print('exact full distribution checks',cnt,'literal vectors',vectors,flush=True)

if __name__=='__main__':check()
