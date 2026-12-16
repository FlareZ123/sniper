"""One-arm palette parity-capacity construction; Python 3 + networkx."""
from itertools import combinations, product
from math import gcd
import random
import networkx as nx


def data(H,A,B,C,L):
    mixed={a for a in A if set(H[a]) & B}; pure=A-mixed
    bad={c for c in C if L[c]==1 and H.degree(c)%2==0 and set(H[c]) & mixed}
    q={}; choices={}
    for a in mixed:
        b=len(set(H[a]) & B); c=H.degree(a)-b
        choices[a]={t:next((s for s in range(b+1) if t+s>0 and
                             (L[a]>1 or gcd(t+s,H.degree(a))==1)),None)
                    for t in range(c+1)}
        q[a]=next((t-1 for t in range(c+1) if choices[a][t] is None),c)
    return mixed,pure,bad,q,choices


def construct(H,A,B,C,L):
    A,B,C=map(set,(A,B,C))
    assert A|B|C==set(H) and len(A)+len(B)+len(C)==len(H)
    assert all(not H.subgraph(S).edges for S in (A,B,C))
    assert all(H.degree(a) for a in A)
    M=nx.algorithms.matching.max_weight_matching(H.subgraph(B|C),maxcardinality=True)
    if 2*len(M)!=len(B)+len(C): return None
    mixed,pure,bad,q,choices=data(H,A,B,C,L)
    forced={a for a in pure if set(H[a])<=bad}
    Q=nx.Graph(); Q.add_nodes_from((a,-1) for a in pure)
    Q.add_nodes_from((a,j) for a in mixed for j in range(q[a]))
    for c in sorted(bad):
        p=sorted(set(H[c]) & pure); m=sorted(set(H[c]) & mixed)
        for a,b in combinations(p,2):
            Q.add_edge((a,-1),(b,-1),center=c,weight=int(a in forced)+int(b in forced))
        for a,b in product(p,m):
            for j in range(q[b]):
                Q.add_edge((a,-1),(b,j),center=c,weight=int(a in forced))
    P=nx.algorithms.matching.max_weight_matching(Q)
    assigned={}; repairs={}
    for x,y in P:
        c=Q[x][y]['center']
        if x[1]!=-1: x,y=y,x
        assert x[1]==-1
        assigned[x[0]]=c
        if y[1]==-1: assigned[y[0]]=c
        else: repairs.setdefault(c,[]).append(y[0])
    if not forced<=assigned.keys(): return None
    # Two pure-to-clone pairs at the same center can instead pair their pure endpoints.
    # Keep one mixed edge iff the number of clone pairs there was odd.
    needed={c:vs[0] for c,vs in repairs.items() if len(vs)%2}
    extra={a:[] for a in mixed}
    for c,a in needed.items(): extra[a].append(c)
    for a in sorted(pure-assigned.keys()): assigned[a]=min(set(H[a])-bad)
    color={frozenset(e):0 for e in H.edges}
    for e in M: color[frozenset(e)]=2
    for a,c in assigned.items(): color[frozenset((a,c))]=1
    first={a:2 for a in pure}; first.update({b:0 for b in B}); first.update({c:2 for c in C})
    for a in mixed:
        t=len(extra[a]); assert t<=q[a]
        s=choices[a][t]; assert s is not None
        for v in extra[a]+sorted(set(H[a]) & B)[:s]: color[frozenset((a,v))]=1
        first[a]=0 if (t+s)%2 else 1
    switched=set()
    for c in sorted(C):
        incoming=[a for a in assigned if assigned[a]==c]
        red=sum(color[frozenset((a,c))]==1 for a in H[c])
        if set(H[c]) & mixed and red%2:
            assert c not in bad and incoming
            a=min(incoming); color[frozenset((a,c))]=2
            first[a],first[c]=1,0; switched.add(c)
    G=H.copy()
    for v in H:
        core=[sum(color[frozenset((v,u))]==i for u in H[v]) for i in range(3)]
        prev=v; word=[first[v]]
        if L[v]>1:
            if v in switched or v in mixed: word.append(2)
            else:
                i=next(i for i in range(3) if core[i]==1)
                word.append((i+1)%3)
        while len(word)<L[v]: word.append((word[-2]+1)%3)
        for j,k in enumerate(word):
            u=(v,j); G.add_edge(prev,u); color[frozenset((prev,u))]=k; prev=u
    counts={v:[sum(color[frozenset((v,u))]==i for u in G[v]) for i in range(3)] for v in G}
    assert all(gcd(*(abs(x-y) for x,y in zip(counts[u],counts[v])))==1 for u,v in G.edges)
    return len(G.edges),len(switched),len(P),len(forced),max(map(len,extra.values()),default=0)


def brute(H,A,B,C,L):
    mixed,pure,bad,q,_=data(H,set(A),set(B),set(C),L)
    for xs in product(*(sorted(H[a]) for a in sorted(pure))):
        odd=[c for c in bad if xs.count(c)%2]
        for ys in product(*(sorted(set(H[c]) & mixed) for c in odd)):
            if all(ys.count(a)<=q[a] for a in mixed): return True
    return False


def witnesses():
    A=list(range(7)); B=[7,8]; C=[9,10]
    H=nx.Graph(); H.add_nodes_from(A+B+C)
    H.add_edges_from(product(B,C)); H.add_edges_from((0,v) for v in B+C)
    H.add_edges_from(product([1,2,3],B)); H.add_edges_from(product([4,5,6],C))
    out=construct(H,A,B,C,{v:1 for v in H}); assert out and out[3]==3
    A=[0,1,2,3]; B=[4,5,6]; C=[7,8,9]
    J=nx.Graph(); J.add_nodes_from(A+B+C)
    J.add_edges_from(zip(B,C)); J.add_edges_from((B[(i+1)%3],c) for i,c in enumerate(C))
    J.add_edges_from((0,c) for c in C); J.add_edge(0,B[0]); J.add_edges_from(zip(A[1:],C))
    out2=construct(J,A,B,C,{v:1 for v in J}); assert out2 and out2[4]==3
    # Three forced pure vertices share only one mixed partner, so capacity one fails;
    # the coprime quota q=3 succeeds even with every arm a direct leaf.
    assert data(J,set(A),set(B),set(C),{v:1 for v in J})[3][0]==3
    return out,out2


def main():
    rng=random.Random(62061206)
    accepted=edges=switches=pairs=forced=brutes=multi=0
    for _ in range(5000):
        n=rng.randrange(1,10); m=rng.randrange(1,21)
        A=list(range(m)); B=list(range(m,m+n)); C=list(range(m+n,m+2*n))
        H=nx.Graph(); H.add_nodes_from(A+B+C); H.add_edges_from(zip(B,C))
        for b,c in product(B,C):
            if rng.random()<.25: H.add_edge(b,c)
        for a in A:
            allowed=rng.choice([B,C,B+C]); chosen=[v for v in allowed if rng.random()<.4]
            for v in chosen or [rng.choice(allowed)]: H.add_edge(a,v)
        L={v:rng.choice([1,1,1,2,3,7]) for v in H}
        r=construct(H,A,B,C,L)
        if m<=5 and n<=4:
            assert (r is not None)==brute(H,A,B,C,L); brutes+=1
        if r is not None:
            accepted+=1; edges+=r[0]; switches+=r[1]; pairs+=r[2]; forced+=r[3]; multi+=r[4]>1
    print('strict all-direct witnesses:',witnesses())
    print('PASS',accepted,'constructions;',edges,'literal edge comparisons;',switches,'switches;',pairs,'pairs;',forced,'forced assignments;',multi,'multi-repair cases;',brutes,'brute equivalence checks')

if __name__=='__main__': main()
