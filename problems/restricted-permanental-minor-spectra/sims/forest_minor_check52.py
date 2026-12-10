"""Independent exact regression for the weighted-forest minor formula.

Python 3 standard library only.  The original bipartite graph's permanent
is computed directly by a sparse subset recursion, not through the quotient.
"""
from functools import lru_cache
from itertools import product, permutations
from random import Random


def binary_permanent(rows, cols):
    rows = tuple(rows)
    @lru_cache(None)
    def go(rs, cs):
        if not rs:
            return int(not cs)
        j = min(range(len(rs)), key=lambda k: (rs[k] & cs).bit_count())
        avail = rs[j] & cs
        rem = rs[:j] + rs[j+1:]
        ans = 0
        while avail:
            b = avail & -avail
            avail -= b
            ans += go(rem, cs ^ b)
        return ans
    return go(rows, cols)


def components(vertices, edges, cut=None):
    adj = {v: [] for v in vertices}
    for tag, x, y in edges:
        if tag != cut:
            adj[x].append(y)
            adj[y].append(x)
    out = []
    seen = set()
    for v in vertices:
        if v in seen:
            continue
        seen.add(v)
        comp = [v]
        for x in comp:
            for y in adj[x]:
                if y not in seen:
                    seen.add(y)
                    comp.append(y)
        out.append(frozenset(comp))
    return out


def weighted_permanent(a):
    k = len(a)
    assert all(len(row) == k for row in a)
    ans = 0
    for p in permutations(range(k)):
        term = 1
        for i, j in enumerate(p):
            term *= a[i][j]
        ans += term
    return ans


def strict_hall(rows, n):
    # Used only for n <= 5 in the complete binary census.
    neigh = [0] * (1 << n)
    for s in range(1, (1 << n)-1):
        b = s & -s
        neigh[s] = neigh[s ^ b] | rows[b.bit_length()-1]
        if neigh[s].bit_count() <= s.bit_count():
            return False
    return True


def analyze(rows):
    n = len(rows)
    R = set(range(n)); C = set(range(n, 2*n))
    adj = {v: set() for v in R|C}
    for i, row in enumerate(rows):
        for j in range(n):
            if row >> j & 1:
                adj[i].add(n+j); adj[n+j].add(i)
    if n <= 2 or any(len(adj[v]) < 2 for v in adj):
        return None
    high = {v for v in adj if len(adj[v]) >= 3}
    if not high:
        return None
    low = set(adj) - high
    # Noncontractibility and the low-pair matching property.
    for v in low:
        low_neigh = adj[v] & low
        if len(low_neigh) > 1:
            return None
        if low_neigh:
            u = next(iter(low_neigh))
            x, = adj[v] - {u}
            y, = adj[u] - {v}
            if y not in adj[x]:
                return None
    rf = []; cf = []; pairs = {}; ports = {}
    for v in sorted(low):
        l = adj[v] & low
        if not l:
            x,y = sorted(adj[v]); assert x in high and y in high
            (rf if v in C else cf).append((v,x,y))
        elif v in R:
            b, = l; x, = adj[b]-{v}; y, = adj[v]-{b}
            pairs[(v,b)] = (x,y)
            ports[v] = x; ports[b] = y
    rh = sorted(high & R); ch = sorted(high & C)
    rr = components(rh, rf); cc = components(ch, cf)
    if len(rf) != len(rh)-len(rr) or len(cf) != len(ch)-len(cc):
        return None
    assert len(rr) == len(cc)
    W = {(x,y): int(y in adj[x]) for x in rh for y in ch}
    for x,y in pairs.values():
        W[x,y] += 1
    def aggregate(rs,cs):
        return [[sum(W[x,y] for x in a for y in b) for b in cs] for a in rs]
    P = weighted_permanent(aggregate(rr,cc))
    assert P == binary_permanent(rows, (1<<n)-1)
    M = 0
    for i,j0 in product(range(n),repeat=2):
        j = n+j0
        if (i,j) in pairs:
            x,y = pairs[i,j]
            W[x,y] -= 1
            pred = weighted_permanent(aggregate(rr,cc))
            W[x,y] += 1
        else:
            r_cut = j if j in low and j not in ports else None
            c_cut = i if i in low and i not in ports else None
            r_omit = i if i in high else ports.get(i)
            c_omit = j if j in high else ports.get(j)
            rs = [a for a in components(rh,rf,r_cut) if r_omit not in a]
            cs = [b for b in components(ch,cf,c_cut) if c_omit not in b]
            pred = weighted_permanent(aggregate(rs,cs))
        actual = binary_permanent(rows[:i]+rows[i+1:], ((1<<n)-1) ^ (1<<j0))
        assert pred == actual, (rows,i,j,pred,actual)
        assert actual > 0
        M = max(M, actual)
    if len(rr) == 1 and not pairs:
        assert P <= M+2 and n+1 <= 2*M
    return n*n


def make_random(rng):
    k = rng.randint(1,3)
    # Trees on each shore, with randomly sized components.
    rf=[]; cf=[]; rh=[]; ch=[]
    for parts,edges in ((rh,rf),(ch,cf)):
        v=0
        for _ in range(k):
            size=rng.randint(1,3)
            comp=list(range(v,v+size)); parts.append(comp)
            for x in comp[1:]: edges.append((x,rng.randrange(v,x)))
            v+=size
    a=sum(map(len,rh)); b=sum(map(len,ch))
    # Force an allowed quotient support: for k>1 a cyclic pair of
    # permutations, then add random channels.  k=1 needs one channel.
    channels=set()
    for i in range(k):
        for j in {i,(i+1)%k}:
            channels.add((rng.choice(rh[i]),rng.choice(ch[j])))
    for x,y in product(range(a),range(b)):
        if rng.random()<0.27: channels.add((x,y))
    extra={xy: int(rng.random()<0.22) for xy in sorted(channels)}
    nr=a+len(cf)+sum(extra.values()); nc=b+len(rf)+sum(extra.values())
    assert nr==nc
    if not 3<=nr<=14: return None
    rows=[0]*nr
    def edge(x,y): rows[x] |= 1<<y
    for x,y in sorted(channels): edge(x,y)
    for t,(x,y) in enumerate(rf): edge(x,b+t); edge(y,b+t)
    for t,(x,y) in enumerate(cf): edge(a+t,x); edge(a+t,y)
    i=a+len(cf); j=b+len(rf)
    for (x,y),z in sorted(extra.items()):
        if z:
            edge(x,j); edge(i,j); edge(i,y); i+=1; j+=1
    if any(rows[x].bit_count()<3 for x in range(a)): return None
    if any(sum(row>>y&1 for row in rows)<3 for y in range(b)): return None
    return rows


def main():
    count=0; minors=0
    for n in (3,4):
        allowed=[r for r in range(1<<n) if r.bit_count()>=2]
        for rows in product(allowed,repeat=n):
            if not strict_hall(rows,n): continue
            m=analyze(rows)
            if m is not None: count+=1; minors+=m
    print('complete labeled orders 3,4:',count,'cores;',minors,'minors')
    rng=Random(5201026); count=0; minors=0
    for _ in range(100000):
        rows=make_random(rng)
        if rows is None: continue
        m=analyze(rows)
        assert m is not None
        count+=1; minors+=m
        if count==500: break
    assert count==500
    print('constructed random cores:',count,';',minors,'minors')
    print('PASS')

if __name__=='__main__': main()
