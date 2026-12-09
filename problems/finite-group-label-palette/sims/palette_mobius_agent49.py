"""Independent exact partition-lattice palette enumerator and literal checks."""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import gcd, factorial, prod
import networkx as nx
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form

def partitions(n):
    if n == 0:
        yield ()
        return
    def rec(a, k):
        if len(a) == n:
            yield tuple(a)
        else:
            for i in range(k + 1):
                yield from rec(a+[i], max(k, i+1))
    yield from rec([0], 1)

@lru_cache(None)
def stirling(n,k):
    if n == 0: return int(k == 0)
    if k <= 0 or k > n: return 0
    return k*stirling(n-1,k)+stirling(n-1,k-1)

def poly_mul(a,b):
    c = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j] += x*y
    return c

def weight(p):
    w = [1]
    for n in Counter(p).values():
        w = poly_mul(w,[0]+[stirling(n,k)*(-1)**(k-1)*factorial(k-1) for k in range(1,n+1)])
    return w

def smith_counts(rows, k):
    """Signed multiplicities of diagonal SNF signatures; independent of group."""
    ans = Counter()
    m = len(rows)
    for mask in range(1<<m):
        sub = [rows[i] for i in range(m) if mask>>i&1]
        if sub:
            s = smith_normal_form(Matrix(sub),domain=ZZ)
            diag = tuple(abs(int(s[i,i])) for i in range(min(s.shape)) if s[i,i])
        else: diag = ()
        ans[diag] += (-1)**mask.bit_count()
    return ans

def count_table(g, groups):
    edges = list(g.edges()); m = len(edges)
    out = [[0]*(m+1) for _ in groups]
    for p in partitions(m):
        k = max(p,default=-1)+1
        incidence = {v:[0]*k for v in g}
        for (u,v),i in zip(edges,p):
            incidence[u][i] += 1; incidence[v][i] += 1
        rows = [tuple(x-y for x,y in zip(incidence[u],incidence[v])) for u,v in edges]
        sig = smith_counts(rows,k)
        w = weight(p)
        for i,grp in enumerate(groups):
            s=prod(grp)
            f=sum(c*s**(k-len(d))*prod(gcd(a,x) for a in grp for x in d) for d,c in sig.items())
            for j,a in enumerate(w): out[i][j] += a*f
    return out

def literal(g, grp):
    edges = list(g.edges()); m = len(edges); vs=list(g)
    ids = {v:[i for i,e in enumerate(edges) if v in e] for v in vs}
    elems=list(product(*(range(a) for a in grp)))
    ans=[0]*(m+1)
    for vals in product(elems, repeat=m):
        w={v:tuple(sum(vals[i][j] for i in ids[v])%a for j,a in enumerate(grp)) for v in vs}
        if all(w[u]!=w[v] for u,v in edges): ans[len(set(vals))]+=1
    return ans

def main():
    groups=[(),(2,),(3,),(4,),(2,2),(5,),(6,),(2,3),(7,),(8,),(4,2),(2,2,2),(9,),(3,3)]
    graphs=[nx.Graph(),nx.empty_graph(1),nx.path_graph(2),nx.path_graph(3),nx.path_graph(4),nx.star_graph(3),nx.cycle_graph(3),nx.cycle_graph(4)]
    g=nx.Graph([(0,1),(1,2),(2,0),(2,3),(3,4)])
    graphs += [g,nx.Graph([(0,1),(1,2),(2,0),(0,3),(1,3)])]
    n=0
    for g in graphs:
        got=count_table(g,groups)
        for h,a in zip(groups,got):
            b=literal(g,h)
            assert a==b,(list(g.edges()),h,a,b)
            n+=1
    print(f'PASS: {n} full palette distributions (including empty graph, isolates, single edge, nonadmissible groups and multiple group types); every coefficient equals literal enumeration.')
if __name__=='__main__': main()
