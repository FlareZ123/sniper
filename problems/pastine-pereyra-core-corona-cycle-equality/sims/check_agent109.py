"""Finite diagnostics for the author-level proofs; not part of their logical dependency.
Requires Python 3 and NetworkX. Atlas checks all unlabeled graphs on <=7 vertices.
"""
import networkx as nx
from collections import Counter
from functools import lru_cache
from itertools import product
from random import Random

def analyze(G):
    n=len(G);N=1<<n
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    ind=[False]*N;ind[0]=True
    nb=[0]*N;alpha=[0]*N;mu=[0]*N
    for s in range(1,N):
        x=s&-s;i=x.bit_length()-1;r=s^x
        ind[s]=ind[r] and not(adj[i]&r);nb[s]=nb[r]|adj[i]
        alpha[s]=max(alpha[r],1+alpha[r&~adj[i]])
        mu[s]=mu[r];c=r&adj[i]
        while c:
            y=c&-c;c^=y;mu[s]=max(mu[s],1+mu[r^y])
    a=alpha[-1];core=N-1;corona=0;d=-1;diadem=0;nucleus=N-1;ac=-1
    for s in range(N):
        if not ind[s]:continue
        q=s.bit_count()
        if q==a:core&=s;corona|=s
        diff=q-nb[s].bit_count()
        if diff>d:d=diff;diadem=s;ac=q;nucleus=s
        elif diff==d:
            diadem|=s
            if q>ac:ac=q;nucleus=s
            elif q==ac:nucleus&=s
    oddsets=set()
    for i in range(n):
        def dfs(v,s):
            if s.bit_count()>=3 and s.bit_count()%2 and adj[v]>>i&1:oddsets.add(s)
            rem=adj[v]&~s&~((1<<i)-1)
            while rem:
                x=rem&-rem;rem^=x;dfs(x.bit_length()-1,s|x)
        dfs(i,1<<i)
    k=len(oddsets);sig=corona.bit_count()+core.bit_count()-2*a
    strict=(nucleus.bit_count()+diadem.bit_count()<2*a and 0<sig<k)
    assert nucleus.bit_count()+diadem.bit_count()==2*ac
    assert (ac==a)==(a+mu[-1]==n)
    H=corona&~core;o=0;disj=True
    for s in oddsets:
        if s&o:disj=False
        o|=s
    remainder=H&~o
    fac=disj and not(o&~H) and mu[remainder]*2==remainder.bit_count()
    assert (sig==k)==fac,(G.edges(),k,sig,fac)
    assert sig==H.bit_count()-2*alpha[H]
    # independent-transversal test for a fixed arbitrary perfect matching
    graphH=G.subgraph(i for i in range(n) if H>>i&1)
    M=list(nx.max_weight_matching(graphH,maxcardinality=True))
    transversal=(2*len(M)==H.bit_count() and
       any(ind[sum(1<<pair[b] for pair,b in zip(M,bits))]
           for bits in product(range(2),repeat=len(M))))
    assert strict==((not transversal) and (not fac)),(G.edges(),k,sig)
    # Check stronger optimal partition theorem on every graph of the block class.
    oddblocks=[];blockclass=True
    for block in nx.biconnected_components(G):
        L=G.subgraph(block)
        if not nx.is_bipartite(L):
            if len(L)%2!=1 or any(v!=2 for _,v in L.degree()):
                blockclass=False;break
            oddblocks.append(sum(1<<i for i in L))
    if blockclass:
        @lru_cache(None)
        def max_deficit(s):
            if not s:return 0
            x=s&-s;i=x.bit_length()-1
            q=-1+max_deficit(s^x)
            z=adj[i]&s
            while z:
                y=z&-z;z^=y;q=max(q,max_deficit(s^x^y))
            for z in oddblocks:
                if x&z and s&z==z:q=max(q,1+max_deficit(s^z))
            return q
        assert max_deficit(N-1)==n-2*a,(G.edges(),n,a)
    return strict,k,sig,blockclass

def atlas():
    count=0;blockcount=0;hist=Counter();examples=Counter()
    K4=nx.complete_graph(4)
    pent=nx.cycle_graph(5);pent.add_edge(0,2)
    pendant=nx.complete_graph(4);pendant.remove_edge(0,1);pendant.add_edge(0,4)
    shapes=[K4,pent,pendant]
    for G in nx.graph_atlas_g():
        strict,k,sig,bc=analyze(G);count+=1;blockcount+=bc
        if strict:
            m=G.number_of_edges();assert m>=6
            hist[len(G),m]+=1
            if m==6:
                noniso=G.subgraph(v for v in G if G.degree(v))
                matches=[i for i,L in enumerate(shapes) if nx.is_isomorphic(noniso,L)]
                assert len(matches)==1,(G.edges(),matches)
                examples[len(G),matches[0]]+=1
    for n in range(4,8):assert hist[n,6]>0
    print("Atlas graphs",count,"block-class graphs",blockcount,
          "six-edge extremizers",sorted(examples.items()))

def weights():
    rng=Random(109);total=positive=0
    for n in (3,5,7,9):
        I=[s for s in range(1<<n) if not(s&(s<<1)) and not(s&1 and s>>(n-1)&1)]
        def alpha(w):return max(sum(v for i,v in enumerate(w) if s>>i&1) for s in I)
        seq=product(range(4),repeat=n) if n<=7 else ([rng.randrange(20) for _ in range(n)] for _ in range(5000))
        for w in seq:
            a=alpha(w);z=max(0,sum(w)-2*a);assert z<=min(w)
            r=[x-z for x in w]
            assert n//2*z+max(alpha(r),(sum(r)+1)//2)==a,(w,a,z)
            total+=1;positive+=z>0
    print("Weighted odd-cycle vectors",total,"positive cycle multiplicities",positive)

if __name__=="__main__":
    atlas();weights()
