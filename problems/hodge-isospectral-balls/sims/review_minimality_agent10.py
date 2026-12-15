"""Independent exact replay of Agent65's seven-vertex direct-sum witness.

This checker deliberately rebuilds the simplicial boundary matrices from the
facet lists, then checks the signed-Gram exchange and Newton power sums.
The separate minimal_balls65.py performs the exhaustive lower-bound census.
"""
from itertools import combinations

A = [(0,1,3,5),(1,2,3,5),(0,3,4,5),(0,2,4,6),(1,2,4,6),
     (0,3,4,6),(1,2,5,6),(2,3,5,6),(1,4,5,6),(3,4,5,6)]
B = [(1,2,3,4),(0,1,3,5),(1,3,4,5),(0,2,4,6),(2,3,4,6),
     (0,1,5,6),(0,2,5,6),(2,3,5,6),(1,4,5,6),(3,4,5,6)]
ORDER_A = [0,1,2,5,9,7,6,8,4,3]
ORDER_B = [0,2,1,4,9,7,8,5,6,3]
P_AB = [9,8,2,7,4,0,5,1,6,3]
S_AB = [1,-1,1,-1,1,-1,1,1,-1,-1]
P_BA = [9,8,7,6,1,4,5,2,0,3]
S_BA = [1,-1,-1,1,1,1,-1,1,1,-1]

def faces(facets, size):
    return sorted({tuple(c) for t in facets for c in combinations(t, size)})

def boundary(lower, upper):
    index = {s:i for i,s in enumerate(lower)}
    out = [[0 for _ in upper] for _ in lower]
    for j, simplex in enumerate(upper):
        for i in range(len(simplex)):
            face = simplex[:i] + simplex[i+1:]
            out[index[face]][j] = (-1)**i
    return out

def transpose(a):
    return [list(row) for row in zip(*a)]

def mm(a,b):
    bt = transpose(b)
    return [[sum(x*y for x,y in zip(row,col)) for col in bt] for row in a]

def add(a,b):
    return [[x+y for x,y in zip(ar,br)] for ar,br in zip(a,b)]

def scale_identity(n,c):
    return [[c if i==j else 0 for j in range(n)] for i in range(n)]

def sub(a,b):
    return [[x-y for x,y in zip(ar,br)] for ar,br in zip(a,b)]

def powers_trace(a, upto):
    p = a
    result = []
    for _ in range(upto):
        result.append(sum(p[i][i] for i in range(len(p))))
        p = mm(p,a)
    return result

def charpoly_from_power_sums(p):
    n = len(p)
    e = [1]
    for k in range(1,n+1):
        v = sum((1 if i%2 else -1)*e[k-i]*p[i-1] for i in range(1,k+1))
        assert v % k == 0, (k,v)
        e.append(v//k)
    return [((-1)**k)*e[k] for k in range(n+1)]

def shelling_check(facets, order):
    old = []
    for step, ix in enumerate(order):
        t = facets[ix]
        if not old:
            old.append(t)
            continue
        shared = [f for f in combinations(t,3)
                  if any(set(f).issubset(u) for u in old)]
        assert 1 <= len(shared) <= 3, (step,shared)
        for f in shared:
            assert sum(set(f).issubset(u) for u in old) == 1
        for u in old:
            inter = set(t).intersection(u)
            if inter:
                assert any(inter.issubset(f) for f in shared), (step,t,u,inter,shared)
        old.append(t)

def boundary_data(facets):
    fs = [faces(facets,k) for k in range(1,4)] + [list(facets)]
    assert list(map(len,fs)) == [7,21,25,10]
    ds = [None]
    for k in range(1,4):
        ds.append(boundary(fs[k-1],fs[k]))
    assert all(not any(any(row) for row in mm(ds[k],ds[k+1])) for k in (1,2))
    laps = []
    for k in range(4):
        n = len(fs[k])
        down = mm(transpose(ds[k]),ds[k]) if k else scale_identity(n,0)
        up = mm(ds[k+1],transpose(ds[k+1])) if k<3 else scale_identity(n,0)
        laps.append(add(down,up))
    return fs,ds,laps

def check_exchange():
    all_edges = list(combinations(range(7),2))
    all_triangles = list(combinations(range(7),3))
    d1 = boundary(list(combinations(range(7),1)),all_edges)
    d2 = boundary(all_edges,all_triangles)
    assert add(mm(transpose(d1),d1),mm(d2,transpose(d2))) == scale_identity(21,7)
    fsA,dsA,lapsA = boundary_data(A)
    fsB,dsB,lapsB = boundary_data(B)
    missA = [t for t in all_triangles if t not in set(fsA[2])]
    missB = [t for t in all_triangles if t not in set(fsB[2])]
    assert len(missA)==len(missB)==10
    # The pair is Alexander dual up to swapping vertices 5 and 6.
    swap56 = lambda v: 6 if v == 5 else (5 if v == 6 else v)
    dualA = {tuple(sorted(swap56(v) for v in set(range(7))-set(t))) for t in missA}
    dualB = {tuple(sorted(swap56(v) for v in set(range(7))-set(t))) for t in missB}
    assert dualA == set(B) and dualB == set(A)
    # Verify the full Alexander dual face definition, not just its facet candidates.
    for facets, expected in ((set(A),set(B)),(set(B),set(A))):
        complex_faces = {s for f in facets for k in range(5) for s in combinations(f,k)}
        dual_faces = {s for k in range(8) for s in combinations(range(7),k)
                      if tuple(sorted(set(range(7))-set(s))) not in complex_faces}
        dual_facets = {s for s in dual_faces
                       if not any(set(s) < set(t) for t in dual_faces)}
        assert {tuple(sorted(swap56(v) for v in t)) for t in dual_facets} == expected
    # No absent tetrahedron is a minimal nonface: it contains an absent triangle.
    for facets, missing in ((set(A),set(missA)),(set(B),set(missB))):
        for tet in combinations(range(7),4):
            if tet not in facets:
                assert any(set(t) <= set(tet) for t in missing)
    mA = [[row[j] for j,t in enumerate(all_triangles) if t in set(missA)]
          for row in d2]
    mB = [[row[j] for j,t in enumerate(all_triangles) if t in set(missB)]
          for row in d2]
    qA = mm(transpose(dsA[3]),dsA[3])
    qB = mm(transpose(dsB[3]),dsB[3])
    lhsAB = sub(scale_identity(10,7),mm(transpose(mA),mA))
    lhsBA = sub(scale_identity(10,7),mm(transpose(mB),mB))
    for i in range(10):
        for j in range(10):
            assert lhsAB[i][j] == S_AB[i]*S_AB[j]*qB[P_AB[i]][P_AB[j]]
            assert lhsBA[i][j] == S_BA[i]*S_BA[j]*qA[P_BA[i]][P_BA[j]]
    return fsA,fsB,lapsA,lapsB,qA,qB

def main():
    shelling_check(A,ORDER_A)
    shelling_check(B,ORDER_B)
    fsA,fsB,lapsA,lapsB,qA,qB = check_exchange()
    assert [len(x) for x in fsA] == [7,21,25,10]
    assert [len(x) for x in fsB] == [7,21,25,10]
    # Compare characteristic polynomials, not floating-point eigenvalues.
    for k in range(4):
        ca = charpoly_from_power_sums(powers_trace(lapsA[k],len(lapsA[k])))
        cb = charpoly_from_power_sums(powers_trace(lapsB[k],len(lapsB[k])))
        if k in (1,3):
            assert ca != cb, (k,ca,cb)
        else:
            assert ca == cb, (k,ca,cb)
    dim = sum(len(x) for x in fsA)
    assert dim == 63
    pa = [0]*dim
    pb = [0]*dim
    for la,lb in zip(lapsA,lapsB):
        ta = powers_trace(la,dim)
        tb = powers_trace(lb,dim)
        pa = [x+y for x,y in zip(pa,ta)]
        pb = [x+y for x,y in zip(pb,tb)]
    assert charpoly_from_power_sums(pa) == charpoly_from_power_sums(pb)
    # Duval-Reiner Alexander duality: all non-7 eigenvalues pair across
    # degrees 1 and 3; the 11 exceptional 7s balance in the direct sum.
    t1a = powers_trace(lapsA[1],21); t1b = powers_trace(lapsB[1],21)
    t3a = powers_trace(lapsA[3],21); t3b = powers_trace(lapsB[3],21)
    for r in range(1,22):
        assert t1a[r-1] == 11*(7**r) + t3b[r-1]
        assert t1b[r-1] == 11*(7**r) + t3a[r-1]
    # The dual cube traces differ, so the top-degree spectra really differ.
    assert powers_trace(qA,3)[2] != powers_trace(qB,3)[2]
    print("PASS: shellings, f-vectors, d^2=0, complete-skeleton identity,")
    print("      both signed-Gram exchanges, equal combined characteristic polynomial,")
    print("      and unequal top-degree characteristic polynomials.")

if __name__ == "__main__":
    main()

# Trigger exact replay after registering the branch-filtered workflow on main.
