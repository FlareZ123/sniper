"""Finite diagnostics for the fixed-cycle extremal construction; not the all-order proof.
Requires Python 3 and NetworkX (Graph Atlas)."""
import itertools as it
import math
import random
import networkx as nx


def counts(g, root=None):
    n = len(g)
    vertices = list(g)
    adj = [sum(1 << vertices.index(w) for w in g[v]) for v in vertices]
    rbit = 0 if root is None else 1 << vertices.index(root)
    total = rooted = 0
    for s in range(1, 1 << n):
        reach = s & -s
        while True:
            nr = reach
            x = reach
            while x:
                b = x & -x
                x -= b
                nr |= adj[b.bit_length()-1] & s
            if nr == reach:
                break
            reach = nr
        if reach == s:
            total += 1
            rooted += bool(s & rbit)
    return total, rooted


def cycles(g):
    """Simple undirected cycles, counted once by minimum vertex and direction."""
    c = 0
    for s in g:
        def visit(path, seen):
            nonlocal c
            v = path[-1]
            for w in g[v]:
                if w == s:
                    if len(path) >= 3 and path[1] < path[-1]:
                        c += 1
                elif w > s and w not in seen:
                    visit(path+[w], seen | {w})
        visit([s], {s})
    return c


def paths(g):
    return sum(sum(1 for _ in nx.all_simple_paths(g, s, t))
               for s,t in it.combinations(g, 2))


def subdivision(g, lengths):
    h = g.copy()
    v = max(h) + 1
    for (a,b), x in lengths.items():
        h.remove_edge(a,b)
        chain = [a]+list(range(v,v+x))+[b]
        v += x
        h.add_edges_from(zip(chain, chain[1:]))
    return h


def greedy(d):
    out = 0
    while d:
        k = (math.isqrt(8*d+1)-1)//2
        out += (1 << k)-1
        d -= k*(k+1)//2
    return out


def bounds(d):
    h = 2*d+1
    a,b = d//2,(d+1)//2
    alpha = 3*((1 << a)+(1 << b))-2*d-6
    beta = 9*(1 << d)-3*d-8-h*(h+1)//2
    A = max(1, alpha, (beta+h-4)//(h-3))
    K = 2*A+2+2*d
    E = K+d-1
    # Largest permitted cycle length, exact integer arithmetic.
    gmax = (3+math.isqrt(1+8*A*E))//2
    assert (gmax-1)*(gmax-2)//2 <= A*E
    assert gmax*(gmax-1)//2 > A*E
    return A,K,E,8*A*E*E,K+E*(gmax-1)


def main():
    atlas=[g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g)]
    triples=path_cost=univ=univ_bound=0
    for g in atlas:
        n=len(g)
        N,_=counts(g)
        d=cycles(g)
        if nx.is_tree(g) and n>=3:
            l=sum(g.degree(v)==1 for v in g)
            assert N>=n*(n+1)//2+(n-3)*(l-2)
            triples+=1
        if d:
            assert paths(g)>=n*(n+1)//2
            path_cost+=1
        # Any universal graph with sufficient padding satisfies the eventual formula.
        for r in g:
            if g.degree(r)!=n-1:
                continue
            f=g.copy(); f.remove_node(r)
            assert cycles(g)==paths(f)+cycles(f)
            assert N==2**(n-1)+counts(f)[0]
            univ+=1
            if n>=2*d+1:
                assert N<=2**(n-1)+n-1+greedy(d)
                univ_bound+=1
    # Exact greedy comparison through d=5000, independently by dynamic programming.
    D=5000
    vals=[0]*(D+1)
    for d in range(1,D+1):
        vals[d]=max((1<<k)-1+vals[d-k*(k+1)//2]
                    for k in range(1,(math.isqrt(8*d+1)-1)//2+1))
        assert vals[d]==greedy(d)
    # Bridge subdivision polynomial: strict concavity iff the middle rooted-pair
    # count exceeds one. Compare direct subset counts at all fixed-sum choices.
    pairs=polynomials=strict=single=0
    rng=random.Random(461204)
    bases=[g for g in atlas if len(g)<=5]
    bases+=rng.sample([g for g in atlas if 6<=len(g)<=7],100)
    for g in bases:
        n=len(g)
        for e in nx.bridges(g):
            a,b=e
            h=g.copy();h.remove_edge(a,b)
            c1=nx.node_connected_component(h,a);c2=nx.node_connected_component(h,b)
            N1,h1=counts(h.subgraph(c1),a);N2,h2=counts(h.subgraph(c2),b)
            for t in (0,1,2,3):
                assert counts(subdivision(g,{e:t}))[0]==N1+N2+h1*h2+t*(h1+h2)+t*(t+1)//2
                single+=1
        for e,f in it.combinations(nx.bridges(g),2):
            h=g.copy();h.remove_edges_from([e,f]);mid=next(c for c in nx.connected_components(h) if set(e)&c and set(f)&c)
            u=next(v for v in e if v in mid);v=next(v for v in f if v in mid)
            sub=h.subgraph(mid)
            a=sum(nx.is_connected(sub.subgraph(s)) for k in range(1,len(mid)+1)
                  for s in it.combinations(mid,k) if u in s and v in s)
            n00=counts(g)[0];n10=counts(subdivision(g,{e:1}))[0];n01=counts(subdivision(g,{f:1}))[0]
            c=n10-n00-1;b=n01-n00-1
            for x,y in it.product(range(3),repeat=2):
                pred=n00+x*(x+1)//2+y*(y+1)//2+a*x*y+c*x+b*y
                assert counts(subdivision(g,{e:x,f:y}))[0]==pred
                polynomials+=1
                if x>0 and y>0 and a>1:
                    assert pred>min(counts(subdivision(g,{e:x+y}))[0],counts(subdivision(g,{f:x+y}))[0])
                    strict+=1
            if all(g.degree(w)!=2 for w in set(e+f)):
                assert a>=2
            pairs+=1
    print('atlas connected orders 2..7:',len(atlas))
    print('tripod tree bounds:',triples,'cyclic-component path bounds:',path_cost)
    print('universal cycle identities:',univ,'padded greedy bounds:',univ_bound,'DP budget checks:',D)
    print('one-bridge formula:',single,'bridge pairs:',pairs,'two-bridge polynomial:',polynomials,'strict comparisons:',strict)
    print('sample d=4..10 bounds:',[(d,bounds(d)) for d in range(4,11)])
    print('PASS')


if __name__=='__main__': main()
