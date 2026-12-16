#!/usr/bin/env python3
"""Exact certificate verifier, no numerical optimizer or third-party dependency.
Usage: python verify_cyclic_sextic_agent35.py [path-to-json]
Option --lean emits matching integer Lean cubatures to stdout.
"""
import itertools as it
import json
import math
import sys
from fractions import Fraction as Q
from pathlib import Path


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def dist(m, i):
    return min(i % m, (-i) % m)


def mult(m, d):
    return 1 if 2*d == m else 2


def solve(a, b):
    """Unique rational solution, or None for singular square system."""
    n = len(b)
    t = [list(map(Q, row)) + [Q(v)] for row, v in zip(a, b)]
    for i in range(n):
        p = next((j for j in range(i, n) if t[j][i]), None)
        if p is None:
            return None
        t[i], t[p] = t[p], t[i]
        v = t[i][i]
        t[i] = [x/v for x in t[i]]
        for j in range(n):
            if j != i and t[j][i]:
                v = t[j][i]
                t[j] = [x-v*y for x, y in zip(t[j], t[i])]
    return tuple(row[-1] for row in t)


def sets(m):
    return (s for k in range(1, m+1) for s in it.combinations(range(m), k))


def dihedral(m):
    return [tuple((e*i+j) % m for i in range(m)) for e in (1, -1) for j in range(m)]


def clique_number(m, ds):
    return max(len(s) for s in sets(m) if all(dist(m, i-j) in ds for i,j in it.combinations(s,2)))


def copositive(m, a, b):
    """Prove t^T B t >= 0 for t >= 0: exact minimum-support stationary test.
    B_ii=b, B_ij=-a_distance/multiplicity.  Symmetry reduces supports.
    A singular bordered stationarity matrix cannot be a minimum with
    inclusion-minimal support: a null direction preserves the value and
    reaches a proper face.  See manuscript.
    """
    pp = dihedral(m)
    tested = 0
    for s in sets(m):
        if s != min(tuple(sorted(p[i] for i in s)) for p in pp):
            continue
        n = len(s)
        def B(i,j):
            return Q(b) if i == j else -Q(a[dist(m,i-j)-1], mult(m,dist(m,i-j)))
        ans = solve([[B(i,j) for j in s]+[-1] for i in s]+[[1]*n+[0]], [0]*n+[1])
        require(ans is None or min(ans[:-1]) <= 0 or ans[-1] >= 0,
                f'noncopositive inequality {m} {a} <= {b}, support {s}')
        tested += 1
    return tested


def constraints(E):
    m = E['m']; d = m//2; rows = set(); tested = 0
    def add(a,b):
        g = math.gcd(*(abs(x) for x in a), abs(b))
        require(g > 0, 'zero constraint')
        rows.add((tuple(x//g for x in a), b//g))
    for i in range(d):
        a = [int(i==j) for j in range(d)]
        add(a,1); add([-x for x in a],0)
    for v in E['vectors']:
        require(len(v)==m and all(type(x) is int for x in v), 'bad vector')
        add([-mult(m,k)*sum(v[i]*v[(i+k)%m] for i in range(m)) for k in range(1,d+1)], sum(x*x for x in v))
    for mask in range(1,1<<d):
        ds = [k+1 for k in range(d) if mask>>k&1]
        w = clique_number(m,ds)
        add([mult(m,k)*(w*(k in ds)-(w-1)) for k in range(1,d+1)], w-1)
    for a,b in E['cuts']:
        require(len(a)==d and all(type(x) is int for x in a+[b]),'bad cut')
        tested += copositive(m,a,b)
        add(a,b)
    return sorted(rows),tested


def vertices(rows,d):
    out=set()
    for subset in it.combinations(rows,d):
        a,b=zip(*subset);v=solve(a,b)
        if v is not None and all(sum(x*y for x,y in zip(row,v))<=rhs for row,rhs in rows):
            out.add(v)
    return out


def verify(E):
    m=E['m'];d=m//2;pp=dihedral(m);rows,ns=constraints(E)
    vv=vertices(rows,d); require(len(vv)==E['vertices'],'vertex count mismatch')
    covered=set();checks=0
    for D,c,atoms in E['certs']:
        require(type(D) is int and D>0 and len(c)==d and all(type(x) is int and 0<=x<=D for x in c),'invalid scale/correlation')
        v=tuple(Q(x,D) for x in c)
        for u in range(1,m):
            if math.gcd(m,u)==1:
                covered.add(tuple(v[dist(m,k*u)-1] for k in range(1,d+1)))
        aa=[]
        for w,t in atoms:
            require(type(w) is int and w>0 and len(t)==m and all('0'<=z<='9' for z in t),'invalid atom')
            y=tuple(map(int,t)); require(any(y),'zero atom')
            aa.append((w,y))
        # Every monomial, not just selected representatives.  Integer
        # cubature weights are D times the genuine positive weights.
        for i,j,k in it.combinations_with_replacement(range(m),3):
            if i==k: expected=30*D
            elif i==j or j==k: expected=2*D+12*c[dist(m,i-k)-1]
            else: expected=2*sum(c[dist(m,x-y)-1] for x,y in ((i,j),(i,k),(j,k)))
            actual=sum(w*sum(y[p[i]]*y[p[j]]*y[p[k]] for p in pp) for w,y in aa)
            require(actual==expected, f'moment failed m={m}, v={v}, {(i,j,k)}: {actual} != {expected}')
            checks+=1
    require(covered==vv, f'coverage mismatch m={m}: missing {vv-covered}, extra {covered-vv}')
    return len(rows),len(vv),len(E['certs']),ns,checks


def lean_data(data):
    """Emit Lean literal certificates, all positive integers."""
    for E in data:
        m=E['m']
        for i,(D,c,aa) in enumerate(E['certs']):
            atoms=','.join(f'({w}, [{",".join(t)}])' for w,t in aa)
            cc=','.join(map(str,c))
            print(f'theorem m{m}_v{i} : valid {m} {D} [{cc}] [{atoms}] = true := by decide')


def main():
    args=[x for x in sys.argv[1:] if x!='--lean']
    p=Path(args[0]) if args else Path(__file__).with_name('CyclicSexticMomentsAgent35.json')
    data=json.loads(p.read_text())
    require([E['m'] for E in data]==[6,7,8,9],'wrong dimensions')
    if '--lean' in sys.argv:
        lean_data(data)
        return
    for E in data:
        a,b,c,d,e=verify(E)
        print(f"m={E['m']}: {a} exact inequalities; {b} vertices; {c} unit orbits; {d} copositivity support tests; {e} exact monomial checks; PASS",flush=True)

if __name__=='__main__':
    main()
