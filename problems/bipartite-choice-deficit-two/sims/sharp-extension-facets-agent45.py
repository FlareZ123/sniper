from itertools import combinations
from collections import Counter
from fractions import Fraction

def witness(s,d):
    if s==3:
        assert d==2
        n=8; groups=[range(4),range(4,8)]
        systems=[[(0,1),(2,3)],[(0,2),(1,3)],[(0,3),(1,2)]]
        systemsB=[systems[i] for i in [1,0,2]]
        R={frozenset(c):z for z,g in enumerate(groups) for c in combinations(g,2)}
        C={frozenset([x,*r]):0 for j,x in enumerate(groups[1]) for r in systems[[0,0,1,2][j]]}
        C.update({frozenset([x,*[4+i for i in r]]):1 for j,x in enumerate(groups[0]) for r in systemsB[[0,0,1,2][j]]})
    else:
        assert s==4
        n=18; systems=[
        '015 024 036 078 123 147 168 258 267 348 357 456',
        '012 034 058 067 135 146 178 237 248 256 368 457',
        '013 028 047 056 124 158 167 236 257 345 378 468',
        '017 023 045 068 125 136 148 246 278 347 358 567',
        '014 026 038 057 128 137 156 235 247 346 458 678',
        '016 025 037 048 127 138 145 234 268 356 467 578',
        '018 027 035 046 126 134 157 238 245 367 478 568']
        systems=[[tuple(map(int,t)) for t in line.split()] for line in systems]
        for sys in systems:
            assert Counter(p for t in sys for p in combinations(t,2))==Counter(combinations(range(9),2))
        assert Counter(t for sys in systems for t in sys)==Counter(combinations(range(9),3))
        R={frozenset(9*g+i for i in t):j%d for g in (0,1) for j,sys in enumerate(systems) for t in sys}
        C={}
        for g in (0,1):
            for j in range(9):
                for z in range(d):
                    pool=systems[z::d]
                    for t in pool[j%len(pool)]:
                        f=frozenset([9*(1-g)+j,*[9*g+i for i in t]])
                        assert f not in C; C[f]=z
    X=frozenset(range(n)); U={frozenset(t) for t in combinations(X,s-1)}-R.keys()
    incidence=Counter(); covered=set()
    for f,z in C.items():
        ridges={frozenset(t) for t in combinations(f,s-1)}
        assert len(ridges&R.keys())==1
        assert R[next(iter(ridges&R.keys()))]==z
        covered|=ridges
        for r in ridges&U:incidence[r,z]+=1
    assert covered==set(U)|R.keys()
    assert incidence==Counter({(r,z):1 for r in U for z in range(d)})
    for q in combinations(X,s+1):
        assert any(frozenset(f) not in C for f in combinations(q,s))
    for k in range(s-1):
        for t in combinations(X,k):
            assert any(frozenset(t)<=r for r in U)
    ratio=Fraction(len(C),len(C)+len(U)); assert ratio==Fraction(d,s+d-1)
    print('PASS',s,d,'selected',len(R),'pure minima',len(U),'mixed minima',len(C),'ratio',ratio)
    if n==8:
        D=frozenset(range(n,n+d)); V=sorted(X|D)
        F=[frozenset(t) for t in combinations(X,s) if frozenset(t) not in C]
        F += [r|{n+z} for r,z in R.items()]
        def minima(F):
            ans=set()
            for k in range(n+d+1):
                for t in combinations(V,k):
                    T=frozenset(t)
                    if all(T&e for e in F) and all(any(not (T-{i})&e for e in F) for i in T): ans.add(T)
            return ans
        old=minima(F); new=minima(F+[D]); assert new<=old
        assert len(old)==len(U)+len(C) and len(new)==len(C)
        assert all(len(t)==n-s+1 for t in old)
        print('literal transversal replay PASS')

witness(3,2)
for d in range(1,5):witness(4,d)
