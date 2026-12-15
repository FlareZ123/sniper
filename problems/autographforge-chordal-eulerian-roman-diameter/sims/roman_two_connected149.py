#!/usr/bin/env python3
"""Independent exact regression for the 2-connected chordal Eulerian refinement.
No external dependencies. Exhausts n=12, diam=5, gamma_R=4 via forced groups.
"""
from itertools import combinations, product
from collections import Counter


def add(g, a, b):
    assert a != b
    g[a] |= 1 << b
    g[b] |= 1 << a


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def clique(g, mask):
    return all((mask ^ (1 << v)) & ~g[v] == 0 for v in bits(mask))


def chordal(g):
    rem = (1 << len(g)) - 1
    while rem:
        for v in bits(rem):
            if clique(g, g[v] & rem):
                rem ^= 1 << v
                break
        else:
            return False
    return True


def distances(g, start, forbidden=-1):
    allowed = ((1 << len(g)) - 1) & ~(1 << forbidden) if forbidden >= 0 else (1 << len(g)) - 1
    d = [-1] * len(g)
    front = 1 << start
    seen = 0
    k = 0
    while front:
        seen |= front
        nxt = 0
        for v in bits(front):
            d[v] = k
            nxt |= g[v]
        front = nxt & allowed & ~seen
        k += 1
    return d


def two_connected(g):
    return len(g) >= 3 and all(distances(g, int(v == 0), v).count(-1) == 1 for v in range(len(g)))


def check(g, r, d, centers, singles, exact=False):
    n = len(g)
    assert all(x.bit_count() % 2 == 0 for x in g)
    assert two_connected(g) and chordal(g)
    assert max(max(distances(g, v)) for v in range(n)) == d
    covered = sum(1 << v for v in singles)
    for v in centers:
        covered |= (1 << v) | g[v]
    assert covered == (1 << n) - 1 and 2 * len(centers) + len(singles) == r
    assert d + 1 == 3 * (r // 2) + r % 2
    if exact:
        assert roman(g) == r


def roman(g):
    n = len(g)
    best = n
    # Every optimum with 2-set S may label exactly the uncovered vertices 1.
    for mask in range(1 << n):
        k = mask.bit_count()
        if 2 * k >= best:
            continue
        covered = mask
        for v in bits(mask):
            covered |= g[v]
        best = min(best, 2 * k + n - covered.bit_count())
    return best


def construction(r):
    t, e = divmod(r, 2)
    if r == 2:
        # K2 join independent 3: two universal vertices and 3 tips.
        g = [0] * 5
        add(g, 0, 1)
        for a in range(2):
            for b in range(2, 5):
                add(g, a, b)
        return g, [0], []
    if e:
        sizes = [1] + [2, 2, 3] * (t - 1) + [2, 2, 1]
        centers_at = list(range(2, 3 * t, 3))
    else:
        sizes = [1, 2, 4] + [2, 2, 3] * (t - 2) + [2, 2, 1]
        centers_at = list(range(1, 3 * t, 3))
    layers = []
    n = 0
    for s in sizes:
        layers.append(list(range(n, n+s)))
        n += s
    g = [0] * n
    for layer in layers:
        for a, b in combinations(layer, 2):
            add(g, a, b)
    for i, (A, B) in enumerate(zip(layers, layers[1:])):
        a, b = len(A), len(B)
        if (a, b) == (2, 4):
            es = [(0,j) for j in range(4)] + [(1,1),(1,2)]
        elif (a,b) == (4,2):
            es = [(0,0),(0,1),(1,0),(2,0)]
        elif (a,b) == (2,3):
            es = [(0,j) for j in range(3)] + [(1,0)]
        elif (a,b) == (3,2):
            es = [(0,0),(0,1),(1,0),(2,0)]
        else:
            assert (a,b) in [(1,2),(2,2),(2,1)]
            es = list(product(range(a), range(b)))
        for x,y in es:
            add(g, A[x], B[y])
    centers = [layers[i][0] for i in centers_at]
    singles = [0] if e else []
    return g, centers, singles


def local_blocks(sizes, first):
    """All three-layer groups; fixed marked center in first middle position."""
    a,b,c = sizes
    n = sum(sizes)
    h = [0]*a + [1]*b + [2]*c
    center = a
    forced = [0]*n
    for v in range(n):
        if v != center:
            add(forced, center, v)
    optional = [(u,v) for u,v in combinations(range(n),2)
                if center not in (u,v) and abs(h[u]-h[v]) <= 1]
    assert len(optional) <= 15
    for mask in range(1 << len(optional)):
        g = forced.copy()
        for j in bits(mask):
            add(g,*optional[j])
        if any(not (g[v] & ((1 << a)-1)) for v in range(a,a+b)):
            continue
        if any(g[v].bit_count()%2 for v in range(a,a+b)):
            continue
        if first and any(g[v].bit_count()%2 for v in range(a)):
            continue
        if not first and any(g[v].bit_count()%2 for v in range(a+b,n)):
            continue
        if not chordal(g):
            continue
        yield g


def colors_pair(g,h):
    """Shared equitable refinement: necessary invariant, followed by exact search."""
    A = [x.bit_count() for x in g]
    B = [x.bit_count() for x in h]
    while True:
        if Counter(A) != Counter(B):
            return None
        sigs = [(A[v],tuple(sorted(A[u] for u in bits(g[v])))) for v in range(len(g))]
        sigt = [(B[v],tuple(sorted(B[u] for u in bits(h[v])))) for v in range(len(h))]
        ids = {x:i for i,x in enumerate(sorted(set(sigs+sigt)))}
        X,Y = [ids[x] for x in sigs],[ids[x] for x in sigt]
        if len(set(A+B)) == len(ids):
            return (X,Y) if Counter(X)==Counter(Y) else None
        A,B=X,Y


def iso(g,h):
    colors=colors_pair(g,h)
    if colors is None:
        return False
    A,B=colors
    n=len(g)
    mapping={}
    used=set()
    def dfs():
        if len(mapping)==n:
            return True
        best=None
        cand=None
        for v in range(n):
            if v in mapping:
                continue
            c=[w for w in range(n) if w not in used and A[v]==B[w]
               and all(bool(g[v] & (1<<u))==bool(h[w] & (1<<z)) for u,z in mapping.items())]
            if not c:
                return False
            if cand is None or len(c)<len(cand):
                best,cand=v,c
        for w in cand:
            mapping[best]=w
            used.add(w)
            if dfs():
                return True
            used.remove(w)
            del mapping[best]
        return False
    return dfs()


def graph6(g):
    n=len(g)
    assert n<63
    b=[int(bool(g[j]&(1<<i))) for j in range(1,n) for i in range(j)]
    b += [0]*((-len(b))%6)
    return chr(n+63)+''.join(chr(63+sum(b[i+j]<<(5-j) for j in range(6))) for i in range(0,len(b),6))


def census():
    reps=[]
    counts=Counter()
    pairs=0
    cross_masks=0
    seen=set()
    # First group root is a singleton, four internal height layers >=2.
    for a,b,c,d,e in product(range(2,7),range(2,7),range(2,7),range(2,7),range(1,7)):
        if 1+a+b+c+d+e!=12 or a%2 or (1+a+b)%2==0:
            continue
        S=(1,a,b)
        T=(c,d,e)
        if sum(S) not in (5,7) or sum(T) not in (5,7):
            continue
        G=list(local_blocks(S,True)); H=list(local_blocks(T,False))
        offset=sum(S)
        L=list(range(1+a,offset));R=list(range(offset,offset+c))
        for g,h in product(G,H):
            pairs+=1
            base=g+[z<<offset for z in h]
            for m in range(1 << (len(L)*len(R))):
                # even cut and every next-layer vertex has preceding neighbor
                if m.bit_count()%2 or m.bit_count()<2:
                    continue
                if any(not any(m&(1<<(i*len(R)+j)) for i in range(len(L))) for j in range(len(R))):
                    continue
                cross_masks+=1
                F=base.copy()
                for bit in bits(m):
                    i,j=divmod(bit,len(R)); add(F,L[i],R[j])
                if any(x.bit_count()%2 for x in F):
                    continue
                if not chordal(F) or not two_connected(F):
                    continue
                levels=[0]+[1]*a+[2]*b+[3]*c+[4]*d+[5]*e
                assert distances(F,0)==levels
                key=tuple(F)
                assert key not in seen
                seen.add(key)
                check(F,4,5,[1,offset+c],[],exact=True)
                counts[(S,T)]+=1
                if not any(iso(F,H) for H in reps):
                    reps.append(F)
    print('census local pairs',pairs,'cross masks',cross_masks,'marked patterns',len(seen),'isomorphism classes',len(reps))
    print('compositions',sorted(counts.items()))
    print('graph6 representatives',','.join(graph6(g) for g in reps))
    return len(seen),len(reps)


def main():
    for r in range(2,81):
        t,e=divmod(r,2)
        g,C,S=construction(r)
        expected=5 if r==2 else (7*t-1 if e else 7*t-2)
        assert len(g)==expected
        check(g,r,3*t+e-1,C,S,exact=r<=5)
    print('79 explicit arbitrary-order constructions checked (r=2..80)')
    assert census() == (269,7)
    print('PASS')

if __name__=='__main__':
    main()
