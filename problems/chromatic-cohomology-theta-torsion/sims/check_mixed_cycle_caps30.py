#!/usr/bin/env python3
"""Independent exact integer presentations for heterogeneous capped cycles.

Every edge column is obtained from actual multiplied h_m terms.  The default
fast generator groups monomials by outside exponents and endpoint sum; since
both endpoint caps are <= m, any multiplied h_m column with nonzero terms
contains the whole capped diagonal. literal_columns independently checks that
identity on bounded boxes. Integral unit pivots, then exact Smith normal form
of the remaining connected blocks, do not use the proposed cap formula.

Run: python3 check_mixed_cycle_caps30.py [--extended] [--large]
Requires sympy (exact integer domains only).
"""
from collections import Counter, defaultdict, deque
from functools import lru_cache
from itertools import product
import argparse
import math
import random
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form


def cycle_edges(n):
    return [(i, (i + 1) % n) for i in range(n)]


def diagonal_columns(m, caps, scaled=None, edges=None):
    """Return grade -> (number of generators, literal relation columns)."""
    n = len(caps)
    if edges is None:
        edges = cycle_edges(n)
    by_grade = defaultdict(list)
    for a in product(*(range(c) for c in caps)):
        by_grade[sum(a)].append(a)
    ans = {}
    for grade, rows in by_grade.items():
        groups = defaultdict(list)
        scalars = []
        for idx, a in enumerate(rows):
            for i, j in edges:
                k = a[i] + a[j]
                if k >= m - 1:
                    groups[i, j, k, a[:i]+a[i+1:j]+a[j+1:] if i < j
                           else a[:j]+a[j+1:i]+a[i+1:]].append(idx)
            if scaled is not None and any(x >= c for x, c in zip(a, scaled)):
                scalars.append({idx: m})
        cols = [{r: 1 for r in col} for col in set(map(tuple, groups.values()))]
        ans[grade] = (len(rows), cols + scalars)
    return ans


def literal_columns(m, caps, edges=None):
    """Directly multiply every h_m by every box monomial, no diagonal shortcut."""
    n = len(caps)
    if edges is None:
        edges = cycle_edges(n)
    rows = list(product(*(range(c) for c in caps)))
    by_grade = defaultdict(list)
    for a in rows:
        by_grade[sum(a)].append(a)
    ix = {a: i for vs in by_grade.values() for i, a in enumerate(vs)}
    out = defaultdict(set)
    for p in rows:
        g = sum(p) + m - 1
        for i, j in edges:
            col = []
            for r in range(m):
                s = m - 1 - r
                if p[i]+r < caps[i] and p[j]+s < caps[j]:
                    q = list(p)
                    q[i] += r
                    q[j] += s
                    col.append(ix[tuple(q)])
            if col:
                out[g].add(tuple(sorted(col)))
    return {g: (len(vs), out[g]) for g, vs in by_grade.items()}


def check_column_identity(m, caps):
    a = diagonal_columns(m, caps)
    b = literal_columns(m, caps)
    assert {g: (n, set(tuple(sorted(c)) for c in cols)) for g, (n, cols) in a.items()} == b, (m,caps)


def unit_smith(n, columns):
    """Exact unit pivots over Z, then SNF on each residual incidence block.

    Return free rank and a (possibly unordered/nondivisibility) list of
    nontrivial cyclic direct-summand orders. The primary signature of this
    list determines the finite abelian group, even across incidence blocks.
    """
    cols = {j: dict(c) for j,c in enumerate(columns) if c}
    inc = defaultdict(set)
    todo = deque()
    for j,c in cols.items():
        for i,x in c.items():
            inc[i].add(j)
            if abs(x) == 1:
                todo.append((i,j))
    pivots = 0
    while todo:
        i,j = todo.popleft()
        p = cols.get(j)
        if p is None or abs(p.get(i,0)) != 1:
            continue
        s = p[i]
        others = list(inc[i] - {j})
        for r in p:
            inc[r].discard(j)
        del cols[j]
        for k in others:
            c = cols[k]
            z = c.pop(i)*s
            inc[i].discard(k)
            for r,x in p.items():
                if r == i:
                    continue
                v = c.get(r,0)-z*x
                if v:
                    c[r] = v
                    inc[r].add(k)
                    if abs(v) == 1:
                        todo.append((r,k))
                elif r in c:
                    del c[r]
                    inc[r].discard(k)
            if not c:
                del cols[k]
        assert not inc[i]
        pivots += 1
    cyclic = []
    rank = pivots
    unseen = set(cols)
    while unseen:
        j = unseen.pop()
        cset = {j}
        rset = set()
        stack = [j]
        while stack:
            k = stack.pop()
            for r in cols[k]:
                if r in rset:
                    continue
                rset.add(r)
                for ell in inc[r]:
                    if ell not in cset:
                        cset.add(ell)
                        unseen.discard(ell)
                        stack.append(ell)
        if len(rset)==1:
            r=next(iter(rset))
            d=math.gcd(*(cols[k][r] for k in cset))
            ds=[d]
        elif len(cset)==1:
            ds=[math.gcd(*cols[j].values())]
        else:
            rs=list(rset); cs=list(cset)
            mat=Matrix([[cols[k].get(r,0) for k in cs] for r in rs])
            snf=smith_normal_form(mat,domain=ZZ)
            ds=[abs(int(snf[i,i])) for i in range(min(snf.shape)) if snf[i,i]]
        rank+=len(ds)
        cyclic.extend(d for d in ds if d>1)
    assert rank<=n
    return n-rank,tuple(sorted(cyclic))


def profile(m, caps, scaled=None, edges=None):
    return {g:unit_smith(n,c) for g,(n,c) in diagonal_columns(m,caps,scaled,edges).items()}


def primary(orders):
    ans=Counter()
    for d in orders:
        p=2
        while p*p<=d:
            a=0
            while d%p==0:
                a+=1; d//=p
            if a:
                ans[p,a]+=1
            p+=1
        if d>1:
            ans[d,1]+=1
    return ans


def predicted_unscaled(m,caps):
    """The proposed closed theorem; not used in constructing the matrices."""
    n=len(caps)
    a=min(caps)
    b=2*a-m
    if n%2==0 or b<2:
        return None
    loc=[i for i,c in enumerate(caps) if c==a]
    gaps=[j-i for i,j in zip(loc,loc[1:]+[loc[0]+n])]
    if sum(g%2 for g in gaps)<3:
        return None
    D=m-a
    grade=(m-1)+((n-1)//2)*(m-2)-D
    return grade,b


def assert_unscaled(m,caps,actual):
    expected=predicted_unscaled(m,caps)
    nonempty={g:orders for g,(_,orders) in actual.items() if orders}
    assert nonempty==({} if expected is None else {expected[0]:(expected[1],)}), (m,caps,expected,nonempty)


def assert_scaled(m,caps,actual,orig,unscaled):
    """Compare every free rank and primary factor, including order-m counts."""
    D=m-min(caps)
    exceptional=predicted_unscaled(m,caps) if D else None
    if D==0:
        assert actual==orig
        return
    for g in set(actual)|set(orig)|set(unscaled):
        f0,t0=orig.get(g,(0,()))
        f1,t1=unscaled.get(g,(0,()))
        n_m=f0-f1+len(t0)-len(t1)
        assert n_m>=0,(m,caps,g,n_m)
        expected=[m]*n_m
        if exceptional and g==exceptional[0]:
            expected.append(m*exceptional[1])
        free,orders=actual.get(g,(0,()))
        assert free==f1 and primary(orders)==primary(expected),(m,caps,g,free,orders,f1,expected)


def dihedral_min(c):
    n=len(c); z=c[::-1]
    return min(*(c[i:]+c[:i] for i in range(n)),*(z[i:]+z[:i] for i in range(n)))


def cap_cases(m,n):
    for c in product(range(1,m+1),repeat=n):
        if c==dihedral_min(c):
            yield c


@lru_cache(maxsize=None)
def ordinary(m,n):
    return profile(m,(m,)*n)


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--extended',action='store_true'); ap.add_argument('--large',action='store_true'); a=ap.parse_args()
    rng=random.Random(301215)
    cnt=Counter()
    bounds={3:9 if a.extended else 7,4:7 if a.extended else 5,5:6 if a.extended else 4}
    for n,hi in bounds.items():
        for m in range(2,hi+1):
            orig=ordinary(m,n)
            for caps in cap_cases(m,n):
                if n<=4 and m<=4:
                    check_column_identity(m,caps);cnt['literal column identities']+=1
                unscaled=profile(m,caps)
                assert_unscaled(m,caps,unscaled)
                cnt['unscaled cap vectors']+=1;cnt['unscaled grades']+=len(unscaled)
                if n==3 or (n==4 and m<=4) or (n==5 and m<=3) or rng.randrange(8)==0:
                    scaled=profile(m,(m,)*n,caps)
                    assert_scaled(m,caps,scaled,orig,unscaled)
                    cnt['scaled cap vectors']+=1;cnt['scaled grades']+=len(scaled)
            print('PASS n,m',n,m,dict(cnt),flush=True)
    cases=[]
    for m,n in [(4,6),(4,7),(5,5),(6,5),(6,7),(7,5),(8,5)]:
        for _ in range(5 if a.extended else 2):
            caps=tuple(rng.randint(max(1,m-3),m) for _ in range(n))
            cases.append((m,n,caps))
        if n%2:
            for D in range(1,(m-2)//2+1):
                c=[m]*n
                for i in (0,1,2):c[i]=m-D
                cases.append((m,n,tuple(c)))
                c=[m]*n
                for i in (0,2,4):c[i]=m-D
                cases.append((m,n,tuple(c)))
    for m,n,caps in cases if a.large else []:
        if math.prod(caps)>60000:
            continue
        unscaled=profile(m,caps)
        assert_unscaled(m,caps,unscaled)
        cnt['unscaled cap vectors']+=1;cnt['unscaled grades']+=len(unscaled)
        if m**n<=20000:
            scaled=profile(m,(m,)*n,caps)
            assert_scaled(m,caps,scaled,ordinary(m,n),unscaled)
            cnt['scaled cap vectors']+=1;cnt['scaled grades']+=len(scaled)
    for m,n in [(2,3),(3,3),(4,4),(4,5)]:
        caps=(0,)+(m,)*(n-1)
        assert_unscaled(m,caps,{})
        scaled=profile(m,(m,)*n,caps)
        assert_scaled(m,caps,scaled,ordinary(m,n),{})
        cnt['scaled cap vectors']+=1;cnt['scaled grades']+=len(scaled)
    print('FINAL PASS',dict(cnt),flush=True)


if __name__=='__main__':
    main()
