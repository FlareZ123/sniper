#!/usr/bin/env python3
"""Independent exact diagnostic for Agent 70's weighted ideal-flag inequality.
Enumerate connected normalized skew shapes; compute their literal weak-map
polynomial by ideal multichains and, separately, positive connected flags.
No solver or floating point. The all-orders theorem is in the manuscript.
"""
from fractions import Fraction as Q
from math import comb, factorial
import argparse


def compositions(n):
    if n == 0:
        yield ()
    for first in range(1, n+1):
        for rest in compositions(n-first):
            yield (first,)+rest


def shapes(n):
    for widths in compositions(n):
        h = len(widths)
        def go(i, starts):
            if i < 0:
                yield tuple((r,c) for r in range(h)
                            for c in range(starts[r], starts[r]+widths[r]))
                return
            for d in range(max(0,widths[i+1]-widths[i]), widths[i+1]):
                yield from go(i-1, (starts[0]+d,)+starts)
        yield from go(h-2, (0,))


def multiply_linear(p, a):
    q = [0]*(len(p)+1)
    for j,c in enumerate(p):
        q[j] += a*c
        q[j+1] += c
    return q


def normalized_polynomial(values):
    n = len(values)-1
    p = [0]*(n+1)
    base = [1]
    diff = list(values)
    for k in range(n+1):
        coeff = factorial(n)//factorial(k)*diff[0]
        for j,c in enumerate(base):
            p[j] += coeff*c
        diff = [b-a for a,b in zip(diff,diff[1:])]
        base = multiply_linear(base, -k)
    return p


def check(cells):
    n = len(cells)
    full = (1<<n)-1
    pred = []
    adj = []
    for i,(r,c) in enumerate(cells):
        pred.append(sum(1<<j for j,(s,d) in enumerate(cells)
                        if j!=i and s<=r and d<=c))
        adj.append(sum(1<<j for j,(s,d) in enumerate(cells)
                       if abs(s-r)+abs(d-c)==1))
    ideals = [I for I in range(full+1)
              if all(not (I>>i&1) or pred[i]&I==pred[i] for i in range(n))]
    sub = [[J for J in ideals if J&I==J] for I in ideals]
    # Literal weak map counting: nested sublevel ideals, no determinant.
    f = {I: int(I==0) for I in ideals}
    vals = [f[full]]
    for _ in range(n):
        f = {I: sum(f[J] for J in js) for I,js in zip(ideals,sub)}
        vals.append(f[full])
    C = normalized_polynomial(vals)
    assert C[0] == 0 and sum(C)==factorial(n)

    cache = {0:Q(0)}
    def b(B):
        if B in cache:
            return cache[B]
        seen = B&-B
        while True:
            grown = seen
            for i in range(n):
                if seen>>i&1:
                    grown |= adj[i]&B
            if grown==seen:
                break
            seen=grown
        if seen!=B:
            cache[B]=Q(0)
        else:
            rows=[r for i,(r,c) in enumerate(cells) if B>>i&1]
            cols=[c for i,(r,c) in enumerate(cells) if B>>i&1]
            h=max(rows)-min(rows)+1
            w=max(cols)-min(cols)+1
            cache[B]=Q(factorial(w-1)*factorial(h-1),factorial(w+h-1))
        return cache[B]

    S = {I:Q(I==0) for I in ideals}
    connected_intervals = set()
    for k in range(1,n+1):
        Snew = {}
        for I,js in zip(ideals,sub):
            value = Q(0)
            for J in js:
                if J != I and S[J]:
                    value += S[J]*b(I^J)
                    if b(I^J): connected_intervals.add(I^J)
            Snew[I] = value
        S=Snew
        assert S[full]*factorial(n)==factorial(k)*C[k]
    # Check every connected interval's exact weighted singleton split bound.
    for B in connected_intervals:
        if B.bit_count()<2: continue
        outgoing=set()
        for i in range(n):
            if not (B>>i&1): continue
            E=1<<i
            R=B^E
            if not b(R): continue
            if not pred[i]&B:
                outgoing.add((E,R))
            if not any((B>>j&1) and pred[j]&E for j in range(n)):
                outgoing.add((R,E))
        assert sum(b(I)*b(J) for I,J in outgoing)>=2*b(B)
    eq=0
    for k in range(1,n):
        lhs=2*(n-k)*C[k]
        rhs=(k+1)*(2*n-k-2)*C[k+1]
        assert 0<=lhs<=rhs
        eq+=lhs==rhs
    A=comb(n,2)
    if A:
        H=[sum((-1)**(r-j)*comb(n-j,r-j)*A**j*C[j]
               for j in range(r+1)) for r in range(n+1)]
        assert min(H)>=0
    return len(connected_intervals),eq


def main(max_n):
    total=intervals=equalities=0
    for n in range(1,max_n+1):
        count=local=eq=0
        for cells in shapes(n):
            a,b=check(cells)
            count+=1;local+=a;eq+=b
        print(f'n={n}: {count} connected normalized shapes; {local} connected interval masks; {eq} ratio equalities',flush=True)
        total+=count;intervals+=local;equalities+=eq
    # Disjoint union checks (separated northeast/southwest components).
    pairs=0
    for a in range(1,max_n//2+1):
        for b in range(1,max_n-a+1):
            if a+b>min(max_n,8): continue
            for X in shapes(a):
                for Y in shapes(b):
                    W=max(c for _,c in Y)+2
                    H=max(r for r,_ in X)+2
                    cells=tuple((r,c+W) for r,c in X)+tuple((r+H,c) for r,c in Y)
                    check(cells);pairs+=1
    print(f'PASS {total} connected shapes, {pairs} disconnected two-component shapes, {intervals} connected interval checks, {equalities} equality cases')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-n',type=int,default=10)
    main(ap.parse_args().max_n)
