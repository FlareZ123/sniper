"""Verify compressed binary-length core instances without expansion."""
from itertools import combinations
from collections import Counter
from random import Random
from geodetic_core84 import distances, core, threads, compressed, coverage, literal


def site_graph(b,T,R):
    """T=(branch endpoint,branch endpoint,length); R=(thread,coord) or (-1,branch)."""
    E=[];ids={(-1,v):v for v in range(b)};n=b
    for j,(a,z,L) in enumerate(T):
        x=sorted({p for i,p in R if i==j})
        assert all(0<p<L for p in x)
        loc=[(0,a)]
        for p in x:ids[j,p]=n;loc.append((p,n));n+=1
        loc.append((L,z))
        for (p,u),(q,v) in zip(loc,loc[1:]):E.append((u,v,q-p))
    return n,E,{ids[r] for r in R}


def verify(b,T,R,variant):
    n,E,S=site_graph(b,T,R);D=distances(n,E)
    P=list(combinations(S,2));V=set(S);U=set()
    for s,t in P:
        V.update(v for v in range(n) if D[s][v]+D[v][t]==D[s][t])
        U.update(i for i,(u,v,w) in enumerate(E) if min(D[s][u]+w+D[v][t],D[s][v]+w+D[u][t])==D[s][t])
    if variant=='vertex':return len(V)==n and all(w==1 or i in U for i,(u,v,w) in enumerate(E))
    if variant=='edge':return len(U)==len(E)
    if variant=='monitor':
        return all(any(X[s][t]>D[s][t] for s,t in P) for X in (distances(n,E,i) for i in range(len(E))))
    raise ValueError(variant)


def test(n,E,rng,C):
    if float('inf') in distances(n,E)[0]:return
    Z=core(n,E)
    if Z is None:return
    V,H,root,leaves=Z;m=len(V);B,T,loc=threads(m,H);idx={v:i for i,v in enumerate(sorted(B))};K=[(idx[p[0]],idx[p[-1]],xs[-1]) for p,e,xs in T]
    _,P=literal(m,H);_,F=literal(n,E);P0={root[v] for v in leaves};R=compressed(P0,B,T)
    def coord(v):
        if v in B:return (-1,idx[v])
        j,i=loc[v];return (j,T[j][2][i])
    for _ in range(25):
        X={v for v in range(m) if rng.random()<rng.random()};marks={coord(v) for v in R|X};U,I,W=coverage(set(leaves)|{V[v] for v in X},F)
        expected=[len(W)==n,len(U)==len(E),len(I)==len(E)]
        for a,b in zip(('vertex','edge','monitor'),expected):
            assert verify(len(B),K,marks,a)==b,(n,E,X,R,K,marks,a,b);C['variant_checks']+=1
    C['graphs']+=1


if __name__=='__main__':
    C=Counter();rng=Random(841216)
    for n in range(3,6):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            test(n,[(*p,1) for i,p in enumerate(pairs) if mask>>i&1],rng,C)
    for _ in range(300):
        n=rng.randrange(3,10);pairs=list(combinations(range(n),2));rng.shuffle(pairs);test(n,[(*p,1) for p in pairs[:rng.randrange(n-1,min(len(pairs),n+4)+1)]],rng,C)
    L=2**100
    # Even cycle: two antipodal marks cover vertices/edges but monitor no edge.
    K=[(0,0,L)];R={(-1,0),(0,L//2)}
    assert verify(1,K,R,'vertex') and verify(1,K,R,'edge') and not verify(1,K,R,'monitor')
    # Three equally spaced marks on an enormous cycle monitor every edge.
    L=3*2**100;K=[(0,0,L)];R={(-1,0),(0,L//3),(0,2*L//3)}
    assert all(verify(1,K,R,a) for a in ('vertex','edge','monitor'))
    C['huge_implicit_cycles']=2
    print(dict(C));print('PASS: binary-length site-graph verifier versus original unweighted instances')
