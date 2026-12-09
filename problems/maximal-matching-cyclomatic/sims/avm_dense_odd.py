"""Exact near-complete odd-graph mean via forbidden matchings.
Run with Python 3 and NetworkX for regression tests. All arithmetic exact.
"""
from functools import lru_cache
from fractions import Fraction as F
from math import comb
import random
import networkx as nx

def colex(k):
    q=1
    while comb(q+1,2)<=k:q+=1
    s=k-comb(q,2)
    H=nx.complete_graph(q);H.add_node(q)
    H.add_edges_from((q,j) for j in range(s))
    return H,q,s

def deficit(n,H):
    """H represents missing edges; isolated vertices may be implicit."""
    H=nx.convert_node_labels_to_integers(H)
    p=len(H);assert n%2==1 and p<=n
    adj=tuple(sum(1<<j for j in H[i]) for i in range(p));full=(1<<p)-1
    @lru_cache(None)
    def poly(S):
        if not S:return (1,)
        v=(S&-S).bit_length()-1;R=S^(1<<v);out=list(poly(R))
        W=adj[v]&R
        while W:
            b=W&-W;W^=b;a=poly(R^b)
            if len(out)<=len(a):out += [0]*(len(a)+1-len(out))
            for i,c in enumerate(a):out[i+1]+=c
        return tuple(out)
    rat=[F(1)]
    for i in range((n-1)//2):rat.append(rat[-1]/(n-2-2*i))
    def pm(S,j):
        return sum((-1)**i*c*rat[i+j] for i,c in enumerate(poly(S)) if i+j<len(rat))
    N=[sum(pm(full^(1<<i),0) for i in range(p))+(n-p)*pm(full,0)]
    def cliques(S,c,l):
        if l>=3 and l%2:
            j=(l-1)//2
            while len(N)<=j:N.append(F(0))
            N[j]+=pm(full^c,j)
        while S:
            b=S&-S;S^=b;v=b.bit_length()-1
            cliques(S&adj[v],c|b,l+1)
    cliques(full,0,0)
    return sum(i*c for i,c in enumerate(N))/sum(N),tuple(N)

def colex_counts(n,k):
    """Counts divided by (n-2)!!; formula requires n>=2q+1."""
    H,q,s=colex(k);assert n>=2*q+1 and n%2
    rat=[F(1)]
    for i in range((n-1)//2):rat.append(rat[-1]/(n-2-2*i))
    def P(j,a):
        return sum((-1)**i*comb(a,2*i)*df(2*i-1)*rat[i+j] for i in range(a//2+1))
    def Q(j,a,b):return P(j,a)-(b*P(j+1,a-1) if b else 0)
    def df(x):
        v=1
        while x>0:v*=x;x-=2
        return v
    N=[(s*Q(0,q-1,s-1) if s else 0)+(q-s)*Q(0,q-1,s)+P(0,q)+(n-q-1)*Q(0,q,s)]
    for l in range(3,q+2,2):
        j=(l-1)//2
        v=sum(comb(s,h)*comb(q-s,l-h)*Q(j,q-l,s-h) for h in range(s+1) if 0<=l-h<=q-s)
        if l-1<=s:v+=comb(s,l-1)*P(j,q-l+1)
        N.append(v)
    while len(N)>1 and N[-1]==0:N.pop()
    return tuple(N)

if __name__=='__main__':
    from check_extrema import maximal_matchings
    from collections import Counter
    checked=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if not n or n%2==0:continue
        c=Counter(map(len,maximal_matchings(G)))
        a=F(sum(j*v for j,v in c.items()),sum(c.values()))
        D,N=deficit(n,nx.complement(G));assert D==n//2-a,(n,G.edges(),D,a)
        checked+=1
    print('atlas odd tests',checked)
    rng=random.Random(243104)
    for k in range(0,31):
        H,q,s=colex(k)
        for n in [2*q+1,2*q+3,4*k+5]:
            assert deficit(n,H)[1]==colex_counts(n,k),(n,k,deficit(n,H)[1],colex_counts(n,k))
    print('colex formula tests 93')
    checked=0
    for k in range(3,17):
        H,q,s=colex(k);T=comb(q,3)+comb(s,2);n=30*k*T+1;D=deficit(n,H)[0]
        for i in range(30):
            p=rng.randint(q+1,2*k);G=nx.gnm_random_graph(p,k,seed=rng.randrange(2**32));G.remove_nodes_from(list(nx.isolates(G)))
            d=deficit(n,G)[0]; H0=H.copy();H0.remove_nodes_from(list(nx.isolates(H0)))
            assert d<=D and (d==D)==nx.is_isomorphic(G,H0),(n,k,d,D)
            checked+=1
    print('random threshold tests',checked)
