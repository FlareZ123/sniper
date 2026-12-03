#!/usr/bin/env python3
"""Exact tripod certificates and seeded contact-coloring regression (standard library)."""
from itertools import combinations, product
from random import Random


def mst(atoms, weights):
    p = list(range(len(atoms)))
    def root(i):
        while p[i] != i:
            i = p[i]
        return i
    cost = 0
    for w, i, j in sorted((sum(w for k, w in enumerate(weights)
                               if (a ^ b) >> k & 1), i, j)
                          for i, a in enumerate(atoms)
                          for j, b in enumerate(atoms) if i < j):
        x, y = root(i), root(j)
        if x != y:
            p[x] = y
            cost += w
    return cost


def tripod():
    survivors = set()
    tested = 0
    weights = [w for w in product(range(3), repeat=4) if sum(w)]
    for private in (0, 1):
        for n in range(2, 5-private+1):
            for ext in combinations(range(8), n):
                inside = (9, 10, 12) + ((8,) if private else ())
                if len(inside)+len(ext) > 7:
                    continue
                if any(len({v >> k & 1 for v in ext}) != 2 for k in range(3)):
                    continue
                tested += 1
                if all(3*mst(inside+ext, w) <= 5*sum(w) for w in weights):
                    survivors.add((private, ext))
    assert survivors == {(1, (1, 6)), (1, (2, 5)), (1, (3, 4))}, survivors
    # M has bit 3, P1/P2/P3 have bits 0/1/2. Internal R0--R1,
    # fixed spokes, then D attaches to one arm uniformly.
    fixed = [(8, 12), (8, 9), (8, 10), (12, 4)]
    trees = [fixed + [(3, x)] for x in (9, 10, 4)]
    # R1 and U3 are the same signature vertex 12; 8 is the private center.
    # Each edge list is connected: check it independently.
    loads = []
    for edges in trees:
        seen = {8}
        for _ in range(6):
            seen |= {v for a,b in edges for u,v in ((a,b),(b,a)) if u in seen}
        assert len(edges) == 5 and len(seen) == 6
        loads.append([sum((a ^ b) >> k & 1 for a,b in edges) for k in range(4)])
    assert all(sum(x[k] for x in loads) <= 5 for k in range(4))
    print('tripod projected signatures:', tested, 'tested; survivors:', sorted(survivors), 'loads:', loads)


def supports(lengths):
    # v=0, each arm consists of vertices (i,k), k=1..L_i.
    central = [tuple(x) for x in product(*(range(n+1) for n in lengths)) if any(x)]
    out = []
    for lens in central:
        E = frozenset((i,k) for i,L in enumerate(lens) for k in range(1,L+1))
        V = frozenset({(-1,0)} | set(E))
        out.append((E,V,lens,None))
    for i,n in enumerate(lengths):
        for a,b in combinations(range(1,n+1),2):
            E = frozenset((i,k) for k in range(a+1,b+1))
            V = frozenset((i,k) for k in range(a,b+1))
            out.append((E,V,None,(i,a,b)))
    return out


def color_family(F,lengths):
    central = [i for i,f in enumerate(F) if f[2] is not None]
    act = {i:frozenset(j for j,L in enumerate(F[i][2]) if L) for i in central}
    sets = set(act.values()) | {frozenset({i}) for i in range(3)} | {frozenset(range(3))}
    assert all(not A&B or A<=B or B<=A for A,B in combinations(sets,2))
    rep = {}
    for A in sorted(sets,key=lambda a:(len(a),sorted(a))):
        if len(A)==1:
            rep[A] = next(iter(A))
        else:
            ch = [B for B in sets if B<A and not any(B<C<A for C in sets)]
            heavy = min(ch,key=lambda a:(-len(a),sorted(a)))
            rep[A] = rep[heavy]
    color = {i:rep[act[i]] for i in central}
    for arm,N in enumerate(lengths):
        forbidden = {x:set() for x in range(N+1)}
        for i in central:
            L=F[i][2][arm]
            if L:
                forbidden[L].add(color[i])
        assert max(map(len,forbidden.values())) <= 2
        assert sum(len(s)==2 for s in forbidden.values()) <= 1
        br = sorted({0,N} | {k for k,s in forbidden.items() if s})
        lists = {k:set(range(3))-forbidden[k] for k in br}
        fixed = next((i for i,k in enumerate(br) if len(lists[k])==1),0)
        vertex = {br[fixed]:min(lists[br[fixed]])}
        for direction in (-1,1):
            j=fixed+direction
            while 0<=j<len(br):
                vertex[br[j]]=min(lists[br[j]]-{vertex[br[j-direction]]})
                j+=direction
        for l,r in zip(br,br[1:]):
            edges = {(l,r)}
            inds = []
            for i,f in enumerate(F):
                if f[3] is None or f[3][0]!=arm:
                    continue
                _,a,b = f[3]
                assert not any(a<k<b for k in br)
                if l<=a<b<=r:
                    edges.add((a,b)); inds.append(i)
            # Independently solve the small endpoint graph with fixed ends.
            nodes = sorted(set(x for e in edges for x in e)-{l,r})
            for vals in product(range(3),repeat=len(nodes)):
                trial={l:vertex[l],r:vertex[r],**dict(zip(nodes,vals))}
                if all(trial[a]!=trial[b] for a,b in edges):
                    break
            else:
                raise AssertionError('precolored outerplanar graph not colorable')
            for i in inds:
                color[i]=trial[F[i][3][1]]
    assert len(color)==len(F)
    for i,j in combinations(range(len(F)),2):
        A,U,_,_=F[i]; B,V,_,_=F[j]
        if U&V and not A&B:
            assert color[i]!=color[j], (F[i],F[j],color)
    return len(F)


def diagnostic(seed=2902658, trials=3000):
    rng=Random(seed); cases=0; members=0
    for _ in range(trials):
        lengths=tuple(rng.randrange(1,7) for _ in range(3))
        candidates=supports(lengths); rng.shuffle(candidates); F=[]
        for f in candidates:
            A=f[0]
            if all(not A&g[0] or A<=g[0] or g[0]<=A for g in F):
                F.append(f)
        members+=color_family(F,lengths); cases+=1
    print('Y-contact coloring:', cases, 'seeded maximal laminar families,',members,'subtrees PASS')

if __name__=='__main__':
    tripod(); diagnostic()
