"""Exact reductions for translation-invariant ternary length-six covers.

Run from repository root with Python 3.10+.
Weight four: compile rank1_lift4.cpp with g++ -O3 -std=c++17,
then pass the executable as the first argument.
"""
from itertools import combinations, permutations, product
from collections import Counter
import subprocess
import sys


def digits(x, d):
    return tuple(x // 3**i % 3 for i in range(d))


def encode(x):
    return sum(a * 3**i for i, a in enumerate(x))


def add(x, y, d):
    return encode((a+b) % 3 for a, b in zip(digits(x,d), digits(y,d)))


def neighbors(d):
    return [set(add(x, e * 3**i, d) for i in range(d) for e in (1,2))
            for x in range(3**d)]


def weight3():
    # 27 layers of H(3,3), each with nine internal symbols.
    nb = neighbors(3)
    for v in (1,4,13):
        pool = sorted((nb[0] | nb[v]) - {0,v})
        survivors = Counter()
        for bits in range(1 << len(pool)):
            E = {x for i,x in enumerate(pool) if bits >> i & 1}
            e = len(E)
            if e < 6:
                continue
            demand = {z:3+len(nb[z] & E) for z in E}
            D = sum(demand.values())
            if D > 6*(e-3) or max(demand.values()) > e-3:
                continue
            degree = {y:len(nb[y] & E) for y in range(27) if y not in E}
            if D > (e-3)*max(degree.values()):
                continue
            survivors[e] += 1
            # All survivors have a unique occupied vertex of degree six.
            best = [y for y,d in degree.items() if d == 6]
            assert len(best) == 1
            y = best[0]
            other = max(d for z,d in degree.items() if z != y)
            # A point outside N(y) demands >=3 extras, none at y.
            assert E - nb[y]
            assert 6*(e-3-3) + other*3 < D
        print("weight3",v,dict(survivors))
        assert survivors == (Counter({8:6,9:2,10:6}) if v==13 else Counter())


def compositions(n,k):
    if k==1:
        yield (n,)
    else:
        for x in range(1,n-k+2):
            for tail in compositions(n-x,k-1):
                yield (x,)+tail


def weight4():
    nb = neighbors(2)
    B = [{add(x,b,3) for b in (0,1,2,3,6,9,18,13,26)} for x in range(27)]
    c = [0] + [max(len(set.union(*(B[x] for x in a)))
                   for a in combinations(range(27),m)) for m in (1,2,3)]
    assert c == [0,9,16,22]
    def cap(m):
        return c[m] if m<4 else 27
    perms = list(permutations(range(3)))
    actions = []
    for a,b,s in product(perms,perms,(False,True)):
        actions.append(tuple(encode((a[y],b[x]) if s else (a[x],b[y]))
                             for x,y in map(lambda z:digits(z,2),range(9))))
    assert len(set(actions))==72
    def canonical(p):
        return min(tuple(p[i] for i in g) for g in actions)
    good = [p for p in compositions(24,9)
            if all(cap(p[z])+sum(p[y] for y in nb[z])>=27 for z in range(9))]
    assert len(good)==363
    profiles=sorted(set(map(canonical,good)))
    assert len(profiles)==11

    # S4 on the supported original coordinates, together with global negation.
    def orbit(d):
        v=(0,)+digits(d,3)
        return {encode((s*(v[i]-v[g[0]]))%3 for i in g[1:])
                for g in permutations(range(4)) for s in (1,2)}
    O=[orbit(d) for d in (5,1,4)]
    assert set.union(*O)==set(range(1,27)) and sum(map(len,O))==26
    assert [set(len(B[0]&B[x]) for x in o) for o in O]==[{2},{3},{4}]
    cases=[]
    for i,p in enumerate(profiles):
        z=min((z for z in range(9) if p[z]==2),
              key=lambda z:sum(p[y] for y in nb[z]))
        for d in (5,1,4):
            if len(B[0]|B[d])+sum(p[y] for y in nb[z])>=27:
                cases.append((i,z,d,p))
    assert len(cases)==14
    for i,z,d,p in cases:
        print("weight4",i,z,d,p,flush=True)
        if len(sys.argv)>1:
            r=subprocess.run([sys.argv[1],str(z),str(d),*map(str,p)],
                             check=True,capture_output=True,text=True)
            print(r.stdout,flush=True)
            assert "result=0" in r.stdout and "COVER" not in r.stdout


if __name__=="__main__":
    weight3()
    weight4()
