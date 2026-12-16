#!/usr/bin/env python3
"""Exact piecewise-constant circular consensus, with at most R arcs.
Input A: nonnegative rational row masses, positive row totals, columns in
cyclic order. No floating point arithmetic is used. See accompanying proof.
"""
from fractions import Fraction as Q
from itertools import combinations, product
import json, sys

P = 2  # partial cell

def mincuts(code):
    n = len(code)
    fixed = [i for i, x in enumerate(code) if x != P]
    if not fixed:
        return n + n % 2
    cost = 0
    for j, a in enumerate(fixed):
        b = fixed[(j+1) % len(fixed)]
        k = (b-a-1) % n
        cost += k + ((code[a] ^ code[b]) ^ (k % 2))
    return cost


def patterns(n, cuts):
    """All ternary cell codes with minimum circular cuts <= cuts.
    Codes are unique, including all-partial, all-0, all-1.
    """
    for p in range(min(n, cuts)+1):
        for part in combinations(range(n), p):
            ps = set(part)
            fixed = [j for j in range(n) if j not in ps]
            if not fixed:
                if n+n%2 <= cuts:
                    yield part, (P,)*n
                continue
            gaps = [(fixed[(j+1)%len(fixed)]-a-1)%n
                    for j, a in enumerate(fixed)]
            for h in range(min(len(fixed), cuts-p)+1):
                if (p+h)%2:
                    continue
                for mismatch in combinations(range(len(fixed)), h):
                    ms = set(mismatch)
                    for first in (0, 1):
                        code = [P]*n
                        b = first
                        for j, a in enumerate(fixed):
                            code[a] = b
                            b ^= (gaps[j]%2) ^ int(j in ms)
                        assert b == first
                        yield part, tuple(code)


def left_inverse_rows(A, part):
    """Gauss-Jordan on selected columns; return row-operation matrix,
    or None if the columns are linearly dependent."""
    m, p = len(A), len(part)
    if p > m:
        return None
    aug = [[A[i][j] for j in part] + [Q(i==k) for k in range(m)]
           for i in range(m)]
    for j in range(p):
        pivot = next((i for i in range(j, m) if aug[i][j]), None)
        if pivot is None:
            return None
        aug[j], aug[pivot] = aug[pivot], aug[j]
        v = aug[j][j]
        aug[j] = [x/v for x in aug[j]]
        for i in range(m):
            if i != j and aug[i][j]:
                v = aug[i][j]
                aug[i] = [a-v*b for a,b in zip(aug[i], aug[j])]
    return [row[p:] for row in aug]


def feasible_vertices(A, alpha, R):
    """Enumerate all vertices of Ax = alpha*A*1 with <= R arcs.
    A may have dependent rows/columns, including zero columns. Vertices
    with degenerate basic variables are emitted at their actual free set.
    """
    A = [[Q(x) for x in row] for row in A]
    alpha = Q(alpha)
    assert A and A[0] and 0 < alpha < 1 and R >= 0
    m, n = len(A), len(A[0])
    assert all(len(row)==n and min(row)>=0 and sum(row)>0 for row in A)
    target = [alpha*sum(row) for row in A]
    prev, transform = None, None
    for part, code in patterns(n, 2*R):
        if part != prev:
            prev = part
            transform = left_inverse_rows(A, part)
        if transform is None:
            continue
        p = len(part)
        rhs = [t-sum(a for a,c in zip(row,code) if c==1)
               for t,row in zip(target,A)]
        z = [sum(a*b for a,b in zip(row,rhs)) for row in transform]
        if any(z[p:]) or any(not 0<x<1 for x in z[:p]):
            continue
        x = [Q(c) for c in code]
        for j,v in zip(part,z):
            x[j] = v
        assert all(sum(a*b for a,b in zip(row,x))==t
                   for row,t in zip(A,target))
        assert mincuts(code)<=2*R
        yield tuple(x), mincuts(code)


def first_solution(A, alpha, R):
    return next(feasible_vertices(A,alpha,R),None)


def brute_vertices(A,alpha,R):
    """Independent diagnostic by enumerating every ternary code."""
    A = [[Q(x) for x in row] for row in A]
    n=len(A[0]); target=[Q(alpha)*sum(row) for row in A]
    out=set()
    for code in product(range(3),repeat=n):
        c=mincuts(code)
        if c>2*R:continue
        part=tuple(j for j,v in enumerate(code) if v==P)
        tr=left_inverse_rows(A,part)
        if tr is None:continue
        rhs=[t-sum(a for a,b in zip(row,code) if b==1)
             for t,row in zip(target,A)]
        z=[sum(a*b for a,b in zip(row,rhs)) for row in tr];p=len(part)
        if any(z[p:]) or any(not 0<x<1 for x in z[:p]):continue
        x=list(map(Q,code))
        for j,v in zip(part,z):x[j]=v
        out.add((tuple(x),c))
    return out


def alternating(n,p,q):
    """Exact A28 alternating construction, no gaps needed for cell model."""
    a=pow(p,-1,q)
    if 2*a<q:p=q-p;a=q-a
    b=q-a;s=(b*n+q-1)//q;m=n-s;D=q*s-b*n
    assert s>=1 and m>=1 and 0<=D<q
    T=[i for i in range(s) for _ in range(a)]
    F=[i for i in range(s,n-1) for _ in range(b)]+[n-1]*(b+D)
    assert len(T)==len(F)
    A=[[int(i==j) for pair in zip(T,F) for j in pair] for i in range(n)]
    return A,Q(p,q)


def selftest():
    import random
    rng=random.Random(28)
    pattern_cases=0
    for n in range(1,9):
        codes=list(product(range(3),repeat=n))
        for k in range(0,n+2,2):
            a=[c for _,c in patterns(n,k)]
            b={c for c in codes if mincuts(c)<=k}
            assert len(a)==len(set(a)) and set(a)==b
            pattern_cases+=1
    matrix_cases=0
    for _ in range(80):
        n=rng.randrange(1,8);m=rng.randrange(1,5)
        A=[[rng.randrange(4) for _ in range(n)] for _ in range(m)]
        for row in A:
            if not sum(row):row[0]=1
        R=rng.randrange(0,4);a=Q(1,rng.randrange(2,6))
        assert set(feasible_vertices(A,a,R))==brute_vertices(A,a,R)
        matrix_cases+=1
    # Small sharp constructions, including dependent support rows and residues.
    for n,q in [(2,2),(3,2),(3,3),(4,2),(4,3),(4,4),(5,3),(5,4)]:
        A,a=alternating(n,1,q);B=(q-1)*n//q
        assert first_solution(A,a,B-1) is None
        assert first_solution(A,a,B) is not None
    print(f'PASS {pattern_cases} complete pattern comparisons, {matrix_cases} exact vertex comparisons, 8 alternating fixtures')

if __name__=='__main__':
    if len(sys.argv)==2 and sys.argv[1]=='--selftest':selftest()
    else:
        d=json.load(sys.stdin)
        ans=first_solution(d['A'],Q(d['alpha']),int(d['R']))
        print(json.dumps(None if ans is None else {'x':[str(v) for v in ans[0]],'cuts':ans[1]}))
