"""Near-serial high-overlap construction and component-count diagnostics.
Run from the sims directory. NetworkX is needed only for --atlas.
Proofs are analytical; these checks do not prove the asymptotics.
"""
from itertools import combinations
from fractions import Fraction
from psd_overlap_capacity_agent10 import graph, components, run
from psd_fixed_time_overlap_agent10 import F, pivots, add


def delayed_tail(k, t, e):
    """e>=1 delayed tails, all but one seed shared; excess exactly e."""
    assert 1 <= e <= k-3 and t >= 1
    S = set(range(k))
    s, w = k-1, k-2
    H = range(e+1, k-2)
    gates = set(range(e))
    blocked = S - gates - {s}
    # The proof chooses the Gram support among the shared blue roots.
    a = graph(k, list(combinations(range(k-1), 2)) + [(s,h) for h in blocked])
    order, tails = [], set()
    for i in range(e):
        Q = add(a, [e if i==0 else i-1, *pivots(H,t), [i,s], [w,s]])
        order.extend(Q[:-1])
        tails.add(Q[-1])
    x = order.pop(0)
    v = add(a, [[e-1,s]])[0]
    y = add(a, [[*sorted(blocked),s]])[0]
    order.extend([v,s])
    tails.add(y)
    return a, S, (S-{s}) | {x}, [{v} for v in order]+[tails]


def identical(k,t,e):
    assert k>=1 and t>=1 and e>=0
    a = graph(k+t+e, list(combinations(range(k+1),2)) + [(i,i+1) for i in range(k,k+t-1)] + [(0,i) for i in range(k+t,k+t+e)])
    S = set(range(k))
    return a,S,S


def solve(A,b):
    """Exact Gaussian elimination, used only for modest Gram examples."""
    M = [[Fraction(x) for x in row]+[Fraction(y)] for row,y in zip(A,b)]
    n = len(M)
    for j in range(n):
        i = next(i for i in range(j,n) if M[i][j])
        M[i],M[j] = M[j],M[i]
        v = M[j][j]
        M[j] = [x/v for x in M[j]]
        for i in range(n):
            if i==j or not M[i][j]: continue
            v=M[i][j]
            M[i] = [x-v*y for x,y in zip(M[i],M[j])]
    return [row[-1] for row in M]


def gram_graph(a,S,e):
    """Construct the exact rational attachment Gram matrix from the proof."""
    k=len(S); s=k-1; R=sorted(set(a)-S)
    A=[[4 if u==v else -int(v in a[u]) for v in R] for u in R]
    b={h:[Fraction(int(h in a[v])) for v in R] for h in S}
    u=solve(A,b[s])
    assert all(v>0 for v in u)
    for h in range(e):
        i,j=[i for i,v in enumerate(b[h]) if v]
        b[h][j]=-u[i]/u[j]
    X={h:solve(A,b[h]) for h in S}
    c={v:set(a[v]) for v in a}
    for i,j in combinations(S,2):
        cross=sum(x*y for x,y in zip(b[i],X[j]))
        if j==s:
            assert bool(cross)==(i>=e)
        c[i].discard(j); c[j].discard(i)
        if cross: c[i].add(j); c[j].add(i)
    return c


def check(a,S,T,k,t,e,expected=None):
    assert len(S)==len(T)==k
    assert len(list(components(a,a)))==1
    fast=run(a,S); slow=run(a,T)
    assert fast and len(fast)<=t
    assert slow and len(slow)==len(a)-k-e
    if expected is not None:
        assert slow==expected, (k,t,e,slow,expected)


def atlas():
    import networkx as nx
    graphs=pairs=component_checks=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or not nx.is_connected(G): continue
        a=graph(n,G.edges()); graphs+=1
        for k in range(1,n):
            seeds=[]
            for S in combinations(a,k):
                S=set(S); r=run(a,S)
                if r: seeds.append((S,r))
            if seeds: break
        for S,fast in seeds:
            t=len(fast)
            C=list(components(a,set(a)-S))
            for T,slow in seeds:
                if len(S&T)!=k-1: continue
                e=n-k-len(slow)
                c=sum(bool(D-T) for D in C)
                assert c<=e+2,(a,S,T,e,c)
                # Build ordinary replay by precoloring multivertex targets.
                X=set().union(*(r for r in slow if len(r)>1)); B=T|X
                source={}; targets=set()
                for r in slow:
                    if len(r)>1: continue
                    v=next(iter(r)); W=set(a)-B
                    u=next(u for u in B if a[u]&W=={v})
                    assert u not in source; source[u]=v;targets.add(v); B.add(v)
                assert B==set(a)
                # Every ordinary lane fragment starts after deletion of S or at an ordinary root.
                l={v:0 for v in a}
                predecessor={v:u for u,v in source.items()}
                for D in C:
                    m=sum(predecessor.get(v) not in D for v in D)
                    assert m>=1
                    # Explicit inherited whole-component estimate.
                    bound=F(k,t)-1+(m-1)*(F(k,t-1)-1 if t>1 else 0)
                    if t>1: bound+=4*(t-1)*m*(k+m)*(k+1)**(t-2)
                    assert len(D)<=bound
                    component_checks+=1
                pairs+=1
    return graphs,pairs,component_checks


def main():
    import sys
    family=gram=ident=0
    for t in range(1,5):
        for k in range(4,16 if t<=2 else 11):
            for e in range(1,k-2):
                a,S,T,expected=delayed_tail(k,t,e)
                assert len(a)==k+2+e*(F(k-e-3,t)+2)
                assert len(S&T)==k-1
                check(a,S,T,k,t,e,expected);family+=1
                if len(a)<=24 and k<=8:
                    b=gram_graph(a,S,e)
                    check(b,S,T,k,t,e,expected);gram+=1
    for k in range(1,9):
        for t in range(1,6):
            for e in range(0,8):
                a,S,T=identical(k,t,e)
                check(a,S,T,k,t,e)
                assert len(run(a,S))==t
                assert len(a)==k+t+e;ident+=1
    print('PASS delayed-tail families, rational Gram checks, identical seeds:',family,gram,ident,flush=True)
    if '--atlas' in sys.argv:
        print('PASS atlas graphs, ordered high-overlap minimum-seed pairs, component bounds:',*atlas(),flush=True)


if __name__=='__main__':
    main()
