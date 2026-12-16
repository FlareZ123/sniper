"""Binary-input polynomial cactus pebble stacking/clearing (Agent16).

A block message stores maxima in each residue mod 3.  A variable seam arm
uses polynomially many dyadic expressions; see companion manuscript.
The algorithm returns maximum positive final piles at every root/residue.
No external dependency in the solver.  --test uses NetworkX for graph atlas.
"""
from functools import lru_cache
from itertools import product
import argparse
import random

ZERO = (0, None, None)
NONE = (None, None, None)


def put_max(a, z):
    r = z % 3
    if a[r] is None or z > a[r]:
        a[r] = z


def singleton(z):
    a = [None] * 3
    a[z % 3] = z
    return tuple(a)


def convolution(a, b):
    out = [None] * 3
    for x in a:
        if x is None:
            continue
        for y in b:
            if y is not None:
                put_max(out, x + y)
    return tuple(out)


def merge(a, b):
    return tuple(y if x is None else x if y is None else max(x, y)
                 for x, y in zip(a, b))


def f(s):
    # Largest net delivery with positive forward edge and cleared source.
    return 2*s - 3 if s <= 1 else s//2 - s%2


def ordinary_arm(options, masses):
    """Endpoint toward root, omitting unused empty suffixes."""
    z = ZERO
    mass = 0
    for a, m in zip(options, masses):
        mass += m
        eff = convolution(z, a)
        z = [None] * 3
        for s in eff:
            if s is not None:
                put_max(z, f(s) if mass or s else 0)
        z = tuple(z)
    return z


def forced_arm(options, shift, return_pattern=False):
    """All edges inward active; signed seam shift at first vertex.

    If the arm is empty, the endpoint is the block root itself, so the
    shift is its direct contribution and there is no F update.
    """
    z = singleton(shift)
    pat = []
    for a in options:
        eff = convolution(z, a)
        if return_pattern:
            pat.extend(None if s is None else s <= 1 for s in eff)
        out = [None] * 3
        for s in eff:
            if s is not None:
                put_max(out, f(s))
        z = tuple(out)
    return (z, tuple(pat)) if return_pattern else z


# An expression (r,a,d,q,C) denotes actual signed message
# 3*(2**a * floor((p*t+q)/2**d) + C) + r, p=-2 or +1 fixed per arm.
# For a=0 normalize C=0 and retain maximum q by (r,d).  For a>0 retain
# maximum C for each (r,a,d,q); q cannot change until a becomes zero.

def insert(table, r, a, d, q, C):
    if a == 0:
        q += C * (1 << d)
        C = 0
        key = (r, a, d, None)
        old = table.get(key)
        if old is None or q > old[3]:
            table[key] = (r, a, d, q, C)
    else:
        key = (r, a, d, q)
        old = table.get(key)
        if old is None or C > old[4]:
            table[key] = (r, a, d, q, C)


def representatives(options, delta, pattern):
    """A polynomial-size pointwise maximum family on a fixed-pattern interval.

    The branch for an input residue is selected using its MAXIMUM effective
    input, not a particular history.  Both normalized branch formulas are
    monotone on all integers, so distributing that branch across the family
    gives the right maximum, even if some individual expressions are virtual.
    """
    table = {}
    insert(table, delta % 3, 0, 0, delta // 3, 0)
    for i, opts in enumerate(options):
        effective = {}
        for r, a, d, q, C in table.values():
            for b in opts:
                if b is None:
                    continue
                v = r + b
                insert(effective, v % 3, a, d, q, C + v//3)
        nxt = {}
        for r, a, d, q, C in effective.values():
            low = pattern[3*i+r]
            assert low is not None
            out = (-r) % 3
            if low:
                insert(nxt, out, a+1, d, q, 2*C - (r != 2))
            elif a:
                insert(nxt, out, a-1, d, q, (C-(r == 1))//2)
            else:
                assert C == 0
                insert(nxt, out, 0, d+1, q - (1 << d)*(r == 1), 0)
        table = nxt
    return tuple(table.values())


def evaluate(expr, p, t):
    r, a, d, q, C = expr
    return 3*((1 << a)*((p*t+q)//(1 << d)) + C) + r


def normalize(expr, p):
    """A floor staircase with positive or negative coefficient and +t slope."""
    r, a, d, q, C = expr
    A, D, C = 3*(1 << a), 1 << d, 3*C+r
    if p == 1:
        return A, q, D, C
    assert p == -2
    if D == 1:
        return -2*A, 0, 1, C+A*q
    P = D//2
    return -A, P-1-q//2, P, C


def max_pair(left, right, lo, hi):
    """Exact maximum of two opposite dyadic staircases on [lo,hi].

    This is the two-staircase maximization from Agent22, restated here.
    Returns a maximizing integer t as well as the value.
    """
    a, u, P, C = normalize(left, -2)
    b, v, Q, D = normalize(right, 1)
    assert a < 0 < b and lo <= hi
    L = max(P, Q)
    drift = a*(L//P) + b*(L//Q)
    if drift > 0:
        lo = max(lo, hi-L+1)
    else:
        hi = min(hi, lo+L-1)
    cand = {lo, hi}
    if P <= Q:
        jump = lo+1 + (-(lo+1+v)) % Q
        if jump <= hi:
            cand.add(jump)
    else:
        jump = lo+1 + (-(lo+1+u)) % P
        if jump <= hi:
            cand.add(jump-1)
    return max((a*((t+u)//P)+b*((t+v)//Q)+C+D, t) for t in cand)


def variable_seam(options, root, rho, M, audit=False):
    """Max root messages by residue with x=3t+rho >=1 one-way seam moves.

    The path order is fixed, seam direction first -> last.  The root options
    are included (for a block's parent articulation they are exactly ZERO).
    """
    lo = 1 if rho == 0 else 0
    hi = (M-1-rho)//3
    if hi < lo:
        return NONE
    left = options[:root]
    right = options[root+1:][::-1]
    L0, R0 = -2*rho, rho

    @lru_cache(None)
    def pats(t):
        return (forced_arm(left, L0-6*t, True)[1]
                + forced_arm(right, R0+3*t, True)[1])

    pl, ph = pats(lo), pats(hi)
    cuts = {lo, hi+1}
    for i, (a, b) in enumerate(zip(pl, ph)):
        if a == b:
            continue
        assert a is not None and b is not None
        l, h = lo, hi
        while h-l > 1:
            m = (l+h)//2
            if pats(m)[i] == a:
                l = m
            else:
                h = m
        cuts.add(h)
    best = [None]*3
    cuts = sorted(cuts)
    for l, end in zip(cuts, cuts[1:]):
        h = end-1
        pat = pats(l)
        L = representatives(left, L0, pat[:3*len(left)])
        R = representatives(right, R0, pat[3*len(left):])
        if audit:
            for t in set([l, h, (l+h)//2]):
                for exprs, p, a, delta in [(L,-2,left,L0),(R,1,right,R0)]:
                    vals = [None]*3
                    for e in exprs:
                        put_max(vals, evaluate(e,p,t))
                    assert tuple(vals)==forced_arm(a,delta+3*p*t)
            assert len(L) <= 3*(len(left)+1)+9*(len(left)+1)**3
            assert len(R) <= 3*(len(right)+1)+9*(len(right)+1)**3
        for e1 in L:
            for e2 in R:
                z, t = max_pair(e1,e2,l,h)
                if audit:
                    assert l <= t <= h
                    assert z == evaluate(e1,-2,t)+evaluate(e2,1,t)
                put_max(best,z)
    return convolution(best, options[root])


def cycle_block(options, masses, root, M):
    """All three maximum signed messages for a cycle block to its root."""
    k = len(options)
    best = NONE
    for cut in range(k):
        order = list(range(cut,k))+list(range(cut))
        a = [options[v] for v in order]
        m = [masses[v] for v in order]
        j = order.index(root)
        # No seam; empty subtrees may be inactive.
        z = convolution(ordinary_arm(a[:j],m[:j]),
                        ordinary_arm(a[j+1:][::-1],m[j+1:][::-1]))
        best = merge(best,convolution(z,a[j]))
        # Two directions positive only needs p=q=1 (see reduction proof).
        if M >= 3:
            z = convolution(forced_arm(a[:j],-1),
                            forced_arm(a[j+1:][::-1],-1))
            best = merge(best,convolution(z,a[j]))
        for d,r in [(a,j),(a[::-1],k-1-j)]:
            for rho in range(3):
                best = merge(best,variable_seam(d,r,rho,M))
    return best


def cactus_blocks(adj):
    """Tarjan biconnected edges, then check every block edge or simple cycle."""
    n = len(adj)
    if n == 0:
        raise ValueError('nonempty connected simple cactus required')
    g = [set(a) for a in adj]
    if any(v in a or any(w < 0 or w >= n or v not in g[w] for w in a)
           for v,a in enumerate(g)):
        raise ValueError('undirected simple graph required')
    disc = [-1]*n
    low = [0]*n
    stack = []
    raw = []
    clock = 0
    def dfs(v,p):
        nonlocal clock
        disc[v] = low[v] = clock
        clock += 1
        for w in sorted(g[v]):
            if w == p:
                continue
            if disc[w] == -1:
                stack.append((v,w))
                dfs(w,v)
                low[v] = min(low[v],low[w])
                if low[w] >= disc[v]:
                    es=[]
                    while True:
                        e=stack.pop();es.append(e)
                        if e == (v,w):
                            break
                    raw.append(es)
            elif disc[w] < disc[v]:
                stack.append((v,w))
                low[v]=min(low[v],disc[w])
    dfs(0,-1)
    if clock != n or stack:
        raise ValueError('connected graph required')
    B=[]
    for es in raw:
        if len(es)==1:
            B.append(es[0]);continue
        h={}
        for v,w in es:
            h.setdefault(v,[]).append(w);h.setdefault(w,[]).append(v)
        if len(h)!=len(es) or any(len(a)!=2 for a in h.values()):
            raise ValueError('not a cactus')
        v=min(h);p=-1;cyc=[v]
        while True:
            w=next(w for w in h[v] if w!=p)
            if w==cyc[0]:
                break
            cyc.append(w);p,v=v,w
        assert len(cyc)==len(h)
        B.append(tuple(cyc))
    return B


def best_cactus(adj,c):
    """Every root/residue maximum positive stack, -1 if impossible.

    Directed incidence messages are memoized; no enumeration of the global
    assignments of residues to odd blocks.
    """
    n=len(adj)
    assert len(c)==n and all(isinstance(x,int) and x>=0 for x in c)
    B=cactus_blocks(adj)
    at=[[] for _ in c]
    for j,b in enumerate(B):
        for v in b:
            at[v].append(j)
    M=sum(c)
    if M==0:
        return [[-1]*3 for _ in c]

    @lru_cache(None)
    def vertex(v,parent):
        z=singleton(c[v]);mass=c[v]
        for j in at[v]:
            if j != parent:
                a,m=block(j,v)
                z=convolution(z,a);mass+=m
        return z,mass

    @lru_cache(None)
    def block(j,r):
        b=B[j]
        opts=[];masses=[]
        for v in b:
            a,m=(ZERO,0) if v==r else vertex(v,j)
            opts.append(a);masses.append(m)
        if len(b)==2:
            i=1-b.index(r)
            z=ordinary_arm([opts[i]],[masses[i]])
        else:
            z=cycle_block(opts,masses,b.index(r),M)
        return z,sum(masses)

    out=[]
    for r in range(n):
        z,mass=vertex(r,-1)
        assert mass==M
        row=[a if a is not None and a>0 else -1 for a in z]
        assert all(a<=M for a in row)
        out.append(row)
    return out


def clearable(adj,c):
    if len(c)==1:
        return c[0]==1
    return any(row[1]>0 for row in best_cactus(adj,c))


def brute_variable(options,root,rho,M):
    best=NONE
    for x in range(rho,M,3):
        if x==0:
            continue
        z=convolution(forced_arm(options[:root],-2*x),
                      forced_arm(options[root+1:][::-1],x))
        best=merge(best,convolution(z,options[root]))
    return best


def compositions(m,n):
    if n==1:
        yield (m,);return
    for x in range(m+1):
        for a in compositions(m-x,n-1):
            yield (x,)+a


def literal_solver(adj):
    @lru_cache(None)
    def solve(c):
        z=[[-1]*3 for _ in c]
        if sum(x>0 for x in c)==1:
            i=next(i for i,x in enumerate(c) if x)
            z[i][c[i]%3]=c[i]
        for i,x in enumerate(c):
            if x>=2:
                for j in adj[i]:
                    d=list(c);d[i]-=2;d[j]+=1
                    child=solve(tuple(d))
                    z=[[max(a,b) for a,b in zip(u,v)] for u,v in zip(z,child)]
        return tuple(tuple(row) for row in z)
    return solve


def random_options(rng,k,bound):
    out=[]
    for i in range(k):
        a=tuple(3*rng.randint(-bound,bound)+r if rng.random()<0.8 else None
                for r in range(3))
        if all(x is None for x in a):
            r=rng.randrange(3);a=singleton(3*rng.randint(-bound,bound)+r)
        out.append(a)
    return out


def random_cactus(rng,n):
    g=[[] for _ in range(n)]
    def edge(v,w):
        g[v].append(w);g[w].append(v)
    size=1
    while size<n:
        v=rng.randrange(size)
        k=rng.randrange(1,min(5,n-size)+1)
        edge(v,size)
        for w in range(size,size+k-1):
            edge(w,w+1)
        if k>1:
            edge(size+k-1,v)
        size+=k
    return g


def test_seam(count=10000):
    rng=random.Random(161202)
    for it in range(count):
        k=rng.randrange(2,20);j=rng.randrange(k);rho=rng.randrange(3)
        M=rng.randrange(1,240)
        a=random_options(rng,k,70)
        b=brute_variable(a,j,rho,M)
        z=variable_seam(a,j,rho,M,audit=True)
        assert b==z,(a,j,rho,M,b,z)
    print('PASS',count,'independent variable-seam brute comparisons',flush=True)


def test_graphs():
    import networkx as nx
    count=0;gs=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or n>6 or not nx.is_connected(G):
            continue
        adj=[list(G[v]) for v in range(n)]
        try:
            cactus_blocks(adj)
        except ValueError:
            continue
        gs+=1;solve=literal_solver(adj)
        for m in range(1,5):
            for c in compositions(m,n):
                a=solve(c);b=best_cactus(adj,c)
                assert tuple(map(tuple,b))==a,(G.edges,c,a,b)
                count+=1
    print('PASS',gs,'atlas cacti,',count,'literal configurations',flush=True)
    rng=random.Random(161202);count=0
    for _ in range(60):
        adj=random_cactus(rng,9);solve=literal_solver(adj)
        for _ in range(20):
            c=[0]*9
            for _ in range(rng.randrange(1,9)):
                c[rng.randrange(9)]+=1
            c=tuple(c);a=solve(c);b=best_cactus(adj,c)
            assert tuple(map(tuple,b))==a,(adj,c,a,b)
            count+=1
    print('PASS',count,'random multiblock literal configurations',flush=True)
    # Many odd blocks; huge binary data.  For a sufficiently large pure stack
    # at the common articulation, the unmodified stack is its own maximum.
    q=40;n=2*q+1
    adj=[[] for _ in range(n)]
    for j in range(q):
        u,v=2*j+1,2*j+2
        for x,y in [(0,u),(u,v),(v,0)]:
            adj[x].append(y);adj[y].append(x)
    M=(1<<512)+17;c=[M]+[0]*(n-1)
    b=best_cactus(adj,c)
    assert b[0][M%3]==M and all(max(row)<=M for row in b)
    assert all(max(row)>0 for row in b)
    print('PASS 40 odd blocks, 513-bit mass, all roots',flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--test',action='store_true')
    ap.add_argument('--seam-tests',type=int,default=10000)
    ap.add_argument('--seam-only',action='store_true')
    args=ap.parse_args()
    if args.test or args.seam_only:
        test_seam(args.seam_tests)
    if args.test:
        test_graphs()
