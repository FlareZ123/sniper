"""Polynomial local-cut repairs for cubic and bounded-codegree even-regular graphs."""
from itertools import combinations
from collections import defaultdict
from random import Random

def traces(A,c): return [frozenset(v for v in A[u] if c[v]!=c[u]) for u in range(len(A))]
def bad_pairs(A,c):
    bins=defaultdict(list)
    for u,T in enumerate(traces(A,c)): bins[c[u],T].append(u)
    return [tuple(p) for Q in bins.values() for p in combinations(Q,2)]
def verify(A,c): assert all(traces(A,c)) and not bad_pairs(A,c)
def gain(A,c,Q):
    S=set(Q)
    return sum(1 if c[u]==c[v] else -1 for u in S for v in A[u] if v not in S)
def flip(c,Q):
    for u in Q:c[u]^=1
def moves(A):
    n=len(A)
    return ([(u,) for u in range(n)] + [(u,v) for u in range(n) for v in sorted(A[u]) if u<v]
            + sorted({tuple(sorted((u,v,w))) for u in range(n) for v,w in combinations(sorted(A[u]),2)}))
def climb(A,c,M):
    count=0
    while True:
        for Q in M:
            if gain(A,c,Q)>0: flip(c,Q);count+=1;break
        else:return count

def cubic(A,c):
    assert all(len(N)==3 for N in A)
    assert all((A[u]-{v})!=(A[v]-{u}) for u in range(len(A)) for v in range(u))
    moves_up=climb(A,c,moves(A));T=traces(A,c);bad=bad_pairs(A,c);pairs={}
    for u,v in bad:
        assert len(T[u])==2 and all(len(T[a])==3 for a in T[u]) and v not in A[u]
        assert u not in pairs and v not in pairs
        pairs[u]=v;pairs[v]=u
    part={}
    for u in sorted(pairs):
        if u in part:continue
        part[u]=0;stack=[u]
        while stack:
            v=stack.pop()
            for w in {pairs[v]}|((A[v]-T[v])&pairs.keys()):
                if w not in part:part[w]=1-part[v];stack.append(w)
                else:assert part[w]!=part[v]
    chosen={u for u in part if part[u]==0}
    assert len(chosen)==len(bad)
    flip(c,chosen);verify(A,c)
    return moves_up,len(bad)

def even_regular(A,c):
    n=len(A);k=min(map(len,A))//2
    assert k>=2 and all(len(N)>=2*k for N in A)
    assert all(len(A[u]&A[v])<=k for u in range(n) for v in range(u))
    assert all(len(set.intersection(*(A[u] for u in Q)))<k for Q in combinations(range(n),3))
    M=moves(A);stats=[0,0,0,0,0];next_u=None;token_steps=0
    # strict gains, adjacent repairs, balanced-count decreases, transfers, eliminations
    while True:
        up=climb(A,c,M);stats[0]+=up
        if up:next_u=None;token_steps=0
        B=bad_pairs(A,c)
        if not B:verify(A,c);return stats
        T=traces(A,c);assert all(len(S)>=k for S in T)
        assert all(len(T[u])==k and len(T[v])==k and len(A[u])==len(A[v])==2*k for u,v in B)
        assert len({u for p in B for u in p})==2*len(B)
        adjacent=[(u,v) for u,v in B if v in A[u]]
        if adjacent:
            u,v=adjacent[0];before=len(B);next_u=None;token_steps=0
            for a in (u,v):
                assert gain(A,c,[a])==0;flip(c,[a]);BB=bad_pairs(A,c)
                if len(BB)<before:break
                assert len(BB)==before;flip(c,[a])
            else:
                flip(c,[u]);BB=bad_pairs(A,c);q=[p for p in BB if u in p];assert len(q)==1
                a=next(x for x in q[0] if x!=u);assert a in A[u] and gain(A,c,[a])==0
                flip(c,[a]);assert len(bad_pairs(A,c))<before
            stats[1]+=1;continue
        endpoints={u for p in B for u in p}
        decreasing=[u for u in sorted(endpoints) if any(len(T[w])==k for w in A[u]-T[u])]
        if decreasing:u=decreasing[0];next_u=None;token_steps=0
        elif next_u is not None:
            assert next_u in endpoints;u=next_u
        else:u=min(endpoints);token_steps=0
        b0=sum(len(S)==k for S in T);assert gain(A,c,[u])==0
        assert all(len(T[w])>=k+2 for w in T[u])
        flip(c,[u]);BB=bad_pairs(A,c);T2=traces(A,c);b1=sum(len(S)==k for S in T2)
        assert all(v not in A[w] for w,v in BB) and b1<=b0 and len(BB)<=len(B)
        if b1<b0:stats[2]+=1;next_u=None;token_steps=0
        elif len(BB)<len(B):stats[4]+=1;next_u=None;token_steps=0
        else:
            q=[p for p in BB if u in p];assert len(q)==1
            next_u=next(x for x in q[0] if x!=u);stats[3]+=1;token_steps+=1
            assert token_steps<=n

def run():
    import networkx as nx
    R=Random(54)
    for d in (3,4,6,8):
        sums=[0]*(2 if d==3 else 5);cases=0;rejects=0
        for i in range(500 if d<6 else 200):
            if d<6:
                n=R.randrange(d+1,36)
                if n*d%2:n+=1
                G=nx.random_regular_graph(d,n,seed=R.randrange(2**32))
            else:
                n0=R.randrange(d+3,22);n=5*n0;G=nx.Graph();G.add_nodes_from(range(n))
                for a in range(5):
                    P=list(range(n0));Q=list(range(n0));R.shuffle(P);R.shuffle(Q)
                    offsets=R.sample(range(n0),d//2)
                    for h in offsets:
                        G.add_edges_from((a*n0+P[j],((a+1)%5)*n0+Q[(j+h)%n0]) for j in range(n0))
            A=[set(G[u]) for u in range(n)];c=[R.randrange(2) for _ in A]
            if d==3: good=all((A[u]-{v})!=(A[v]-{u}) for u in range(n) for v in range(u))
            else:
                k=d//2;good=(all(len(A[u]&A[v])<=k for u in range(n) for v in range(u)) and
                  all(len(set.intersection(*(A[u] for u in Q)))<k for Q in combinations(range(n),3)))
            if not good:rejects+=1;continue
            S=cubic(A,c) if d==3 else even_regular(A,c)
            cases+=1;sums=[a+b for a,b in zip(sums,S)]
        print('degree',d,'accepted',cases,'rejected',rejects,'repair statistics',sums,flush=True)
if __name__=='__main__':run()
