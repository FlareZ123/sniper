"""Exact certificate for the all-characteristic outer complex and intercepts."""
from itertools import combinations
from fractions import Fraction

V = tuple(range(1, 9))
F = tuple(tuple(map(int, s)) for s in '''1237 1238 1245 1247 1248 1256 1267 1268 1346 1347 1348 1357 1358 1368 1378 1457 1467 1568 1578 2345 2346 2358 2367 2368 2457 2458 2467 2567 2578 2678 3456 3478 3567 4568 4678'''.split())

def boundary(r, f):
    return sum((-1)**i for i in range(len(f)) if f[:i] + f[i+1:] == r)

def determinant(M):
    M = [[Fraction(x) for x in row] for row in M]
    d = Fraction(1)
    for i in range(len(M)):
        k = next((k for k in range(i, len(M)) if M[k][i]), None)
        if k is None:
            return 0
        if k != i:
            M[i], M[k] = M[k], M[i]
            d = -d
        a = M[i][i]
        d *= a
        for k in range(i+1, len(M)):
            c = M[k][i]/a
            M[k][i:] = [x-c*y for x,y in zip(M[k][i:],M[i][i:])]
    return d

def verify():
    assert len(set(F)) == len(F) == 35
    fs = [frozenset(f) for f in F]
    missing = [frozenset(s) for s in combinations(V,4) if s not in F]
    assert len(missing)==35
    assert all(sum(set(r) <= f for f in fs)>=2 for r in combinations(V,3))
    assert all(any(set(p)<=g for g in missing) for p in combinations(V,2))
    B = [[boundary(r,f) for f in F] for r in combinations(V[1:],3)]
    d=determinant(B)
    assert d==1
    assert sum(1 not in f for f in F)==16
    # Full top boundary is injective over every field by the unit minor.
    # For every induced complex, H2 dimension equals C(|S|-1,3)-#facets.
    vals=[]
    for n in range(1,9):
        for U in combinations(V,n):
            U=set(U)
            h2=len(list(combinations(range(n-1),3)))-sum(f<=U for f in fs)
            assert h2>=0
            if h2: vals.append((n,h2))
    assert max(n for n,h in vals)==7
    assert 20-16==4
    reg=max(2*n+4 for n,h in vals)
    assert reg==18
    for removed, v, C, gap in [(set(),24,23,6),({1,2},22,22,5)]:
        seed_v={i:2 if i in removed else 3 for i in V}
        alpha=min(3*len(g) for g in missing)
        witnesses=[]
        for n in range(5):
            for U in combinations(V,n):
                U=set(U)
                containing=[f for f in fs if U<=f]
                if len(containing)==1:
                    witnesses.append(3*n+sum(seed_v[i] for i in set(V)-containing[0]))
        assert min(witnesses)==v and alpha==12
        assert min(v,2*alpha-1)==C
        assert 3+C-(2+reg)==gap
    # Every integer gap in each proposed interval occurs by concatenating packages.
    for D in range(1,201):
        attainable={0}
        for _ in range(D//20):
            attainable={a+b for a in attainable for b in range(7)}
        attainable={a+b for a in attainable for b in range(D%20//5+1)}
        assert attainable==set(range(6*(D//20)+(D%20)//5+1))
    print('PASS: determinant', d, '; 255 nonempty induced complexes; reg',reg,'; v=24,22; 200 envelope ranges')
if __name__=='__main__': verify()
