"""Independent exact enumeration of short capped alternating-matching strips.
Python 3.10+; networkx is optional for the additional planarity check.
All vertices are integers: rows first, then top caps, then bottom caps.
"""
from itertools import combinations, product
from math import comb


def graph(w, height, top=0, bottom=0):
    assert w >= 6 and w % 6 == 0 and height >= 2
    k = w // 3
    n = w * height + 2 * k
    edges = set()
    def add(a, b):
        assert a != b
        edges.add(tuple(sorted((a, b))))
    for r in range(height):
        for c in range(w):
            if r + 1 < height:
                add(r*w+c, (r+1)*w+c)
        for c in range(r % 2, w, 2):
            add(r*w+c, r*w+(c+1) % w)
    for j in range(k):
        for c in range(3):
            add(w*height+j, (3*j+c+top) % w)
            add(w*height+k+j, (height-1)*w+(3*j+c+bottom) % w)
    return n, sorted(edges)


def adjacency(n, edges):
    a = [0]*n
    for u, v in edges:
        a[u] |= 1 << v
        a[v] |= 1 << u
    return a


def components(a, deleted):
    todo = ((1 << len(a))-1) & ~deleted
    sizes = []
    while todo:
        front = todo & -todo
        todo ^= front
        size = 1
        while front:
            v = front & -front
            front ^= v
            nb = a[v.bit_length()-1] & todo
            todo ^= nb
            size += nb.bit_count()
            front |= nb
        sizes.append(size)
    return sizes


def force(a, seeds, power=False):
    blue = seeds
    if power:
        for j in range(len(a)):
            if seeds >> j & 1:
                blue |= a[j]
    while True:
        new = blue
        for j in range(len(a)):
            if blue >> j & 1:
                white = a[j] & ~blue
                if white.bit_count() == 1:
                    new |= white
        if new == blue:
            return blue == (1 << len(a))-1
        blue = new


def direct_table(w, h, top, bottom, maxq=5, stop=False):
    n, e = graph(w,h,top,bottom)
    a = adjacency(n,e)
    assert all(x.bit_count() == 3 for x in a)
    assert components(a,0) == [n]
    bits = [1 << j for j in range(n)]
    out = []
    for q in range(maxq+1):
        minimum = n
        example = None
        count = 0
        for s in combinations(bits,q):
            count += 1
            mx = max(components(a,sum(s)),default=0)
            if mx < minimum:
                minimum = mx
                example = tuple(b.bit_length()-1 for b in s)
            if stop and mx <= (n-q+1)//2:
                return q, example, mx
        assert count == comb(n,q)
        out.append((q,minimum,count,example))
    return out


def row_states(w,j,r):
    # 0: C (component containing intact column j); 1: T (other survivors);
    # 2: S (deleted vertices). No C--T edge is allowed.
    for vals in product(range(3),repeat=w):
        if vals[j] != 0:
            continue
        if any({vals[c],vals[(c+1)%w]} == {0,1} for c in range(r%2,w,2)):
            continue
        yield (sum(1<<i for i,v in enumerate(vals) if v==0),
               sum(1<<i for i,v in enumerate(vals) if v==1),
               vals.count(2), vals.count(0), vals)


def cap_states(vals,shift):
    w = len(vals)
    vals = vals[shift:]+vals[:shift]
    out = {(0,0)}
    for i in range(0,w,3):
        choices = [x for x in range(3) if all({x,y}!={0,1} for y in vals[i:i+3])]
        out = {(q+(x==2),c+(x==0)) for q,c in out for x in choices}
    return out


def dp_table(w,h,j,top,bottom,maxq=5):
    S = [list(row_states(w,j,p)) for p in (0,1)]
    transitions = [[[(k,z[2],z[3]) for k,z in enumerate(S[1-p])
                     if not (u[0]&z[1] or u[1]&z[0])]
                    for u in S[p]] for p in (0,1)]
    dp = {}
    def upd(D,key,value):
        D[key] = min(D.get(key,10**9),value)
    for i,u in enumerate(S[0]):
        for q,c in cap_states(u[4],top):
            if q+u[2] <= maxq:
                upd(dp,(i,q+u[2]),c+u[3])
    for r in range(1,h):
        nd = {}
        for (i,q),c in dp.items():
            for k,qs,cs in transitions[(r-1)%2][i]:
                if q+qs <= maxq:
                    upd(nd,(k,q+qs),c+cs)
        dp = nd
    best = [10**9]*(maxq+1)
    for (i,q),c in dp.items():
        for qs,cs in cap_states(S[(h-1)%2][i][4],bottom):
            if q+qs <= maxq:
                best[q+qs] = min(best[q+qs],c+cs)
    return best


def main():
    n,e = graph(6,5,0,1)
    a = adjacency(n,e)
    tab = direct_table(6,5,0,1)
    minima = [r[1] for r in tab]
    counts = [r[2] for r in tab]
    print('34-vertex graph direct minima',minima,'counts',counts,'total',sum(counts))
    assert minima == [34,33,32,28,24,20]
    assert all(m>(n-q+1)//2 for q,m,_,_ in tab)
    dp = [dp_table(6,5,j,0,1) for j in range(6)]
    vals = [min(v[q] for v in dp) for q in range(6)]
    print('independent row-state DP minima',vals)
    assert vals == minima
    top = (1<<30)|(1<<31)
    assert force(a,top,True)
    assert force(a,top|(1<<0)|(1<<1)|(1<<3)|(1<<4))
    assert all(not force(a,1<<i,True) for i in range(n))
    assert max(components(a,sum(1<<v for v in range(12,18)))) == 14
    try:
        import networkx as nx
        assert nx.check_planarity(nx.Graph(e))[0]
    except ImportError:
        pass
    # The finite width-six strip family with heights 2--4 cannot give s=6.
    # Test all distinct offsets modulo 3, not just one top offset.
    for h in range(2,5):
        for t,b in product(range(3),repeat=2):
            q,example,mx = direct_table(6,h,t,b,stop=True)
            assert q<=5
            print('short strip obstruction',h,t,b,q,example,mx)
    print('PASS')

if __name__ == '__main__':
    main()
