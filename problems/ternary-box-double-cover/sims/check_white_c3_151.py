#!/usr/bin/env python3
"""Independent exact point-incidence verification of White C3 finite dependency.
No parity formula or imported author enumeration. Isomorphism uses full
coordinate and symbol permutation orbits, not the author's normalization.
"""
from itertools import product, permutations
from collections import Counter

P = tuple(product(range(3), repeat=3))
V = tuple(tuple(map(int, w)) for w in ('000', '011', '120', '112', '221', '202'))

def inside(t, x):
    return all(a != b for a, b in zip(t, x))

def is_skeleton(T):
    assert len(set(T)) == len(T)
    return all(sum(inside(t, x) for t in T) in (0, 2)
               for x in product(range(3), repeat=len(T[0])))

def caterpillar(d):
    p = d - 1
    return ((0,) + (0,)*p, (0,) + (1,)*p) + tuple(
        (1,) + (1,)*i + (2,) + (0,)*(p-i-1) for i in range(p)) + tuple(
        (2,) + (0,)*i + (2,) + (1,)*(p-i-1) for i in range(p))

def orbit(T):
    d = len(T[0])
    sigs = list(permutations(range(3)))
    out = set()
    for pos in permutations(range(d)):
        for sig in product(sigs, repeat=d):
            out.add(tuple(sorted(tuple(sig[i][t[pos[i]]] for i in range(d)) for t in T)))
    return out

def main():
    assert is_skeleton(V)
    assert tuple(sorted(V)) in orbit(caterpillar(3))
    C4 = caterpillar(4)
    Q = tuple((a,b,(a+b)%3,(a+2*b)%3) for a,b in product(range(3),repeat=2))
    assert is_skeleton(C4) and is_skeleton(Q)
    oc, oq = orbit(C4), orbit(Q)
    table = Counter()
    for rest in product(range(2),repeat=5):
        cut = (0,) + rest
        X = tuple(t for i,t in enumerate(V) if cut[i] == 0)
        Y = tuple(t for i,t in enumerate(V) if cut[i] == 1)
        a = {x:sum(inside(t,x) for t in X) for x in P}
        b = {x:sum(inside(t,x) for t in Y) for x in P}
        F = {x for x in P if (a[x],b[x]) in ((0,2),(2,0))}
        Z = tuple(z for z in P if not any(inside(z,x) for x in F))
        if not Z:
            table['empty'] += 1
            continue
        for x in P:
            c = sum(inside(z,x) for z in Z)
            assert all(i+j in (0,2) for i,j in ((a[x],b[x]),(a[x],c),(b[x],c)))
        ext = tuple(t+(cut[i],) for i,t in enumerate(V)) + tuple(z+(2,) for z in Z)
        assert is_skeleton(ext)
        if len(Z) == 1:
            assert min(len(X),len(Y)) == 1
            table['singleton'] += 1
        elif len(Z) == 2:
            assert len(X)==len(Y)==3 and tuple(sorted(ext)) in oc
            table['C4'] += 1
        elif len(Z) == 3:
            assert len(X)==len(Y)==3 and tuple(sorted(ext)) in oq
            table['Q'] += 1
        else:
            raise AssertionError((cut,Z))
    assert table == Counter({'empty':16,'singleton':6,'C4':9,'Q':1}),table
    print('All 32 normalized cuts, full point incidence, independent complete permutation orbits: PASS',dict(table))
    print('C4 orbit size:',len(oc),'Q orbit size:',len(oq))
if __name__ == '__main__':
    main()
