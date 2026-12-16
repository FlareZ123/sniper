#!/usr/bin/env python3
"""Finite diagnostics for the split-majority lemmas (Python 3 + scipy).
All certificates returned by the floating LP solver are checked using Fractions.
The theorems are analytic, not dependent on numerical output.
"""
from fractions import Fraction
from itertools import combinations
from functools import reduce
from math import lcm
import random
from scipy.optimize import linprog


def incompatible(a, b, full):
    return bool(a & b and a & ~b and b & ~a and full & ~(a | b))


def weak_triple(a, b, c, full):
    return not all((a & b & c, a & ~b & ~c, ~a & b & ~c, ~a & ~b & c)) and not all((full & ~(a | b | c), a & b & ~c, a & ~b & c, ~a & b & c))


def cliques(rows, full):
    yield ()
    for i, a in enumerate(rows):
        for k in cliques([b for b in rows[i+1:] if incompatible(a, b, full)], full):
            yield (a,) + k


def orientations(rows, full):
    # All rows avoid a fixed root. Minimal chosen rooted shores form a clique.
    for k in cliques(rows, full):
        forbidden = tuple(full ^ a if any(a & b == b for b in k) else a for a in rows)
        assert all(a | b != full for a, b in combinations(forbidden, 2))
        yield forbidden


def weight(row, w):
    return sum(x for i, x in enumerate(w) if row >> i & 1)


def check_decider(F, w):
    return all(2 * weight(f, w) < sum(w) for f in F)


def rounding(F, w):
    """Batch pair deletion. Input integer vector of odd total and strict margins."""
    w = list(w)
    assert sum(w) % 2 and check_decider(F, w)
    steps = 0
    while max(w) > 1:
        x = max(range(len(w)), key=w.__getitem__)
        T = sum(w)
        support = sum(1 << i for i, z in enumerate(w) if z)
        if support == 1 << x:
            w[x] = 1
            break
        heavy = [f for f in F if not f >> x & 1 and 2 * weight(f, w) > T - w[x]]
        common = reduce(int.__and__, heavy, support & ~(1 << x))
        assert common, (F, w, x, heavy)
        y = (common & -common).bit_length() - 1
        delta = min(w[x] // 2, w[y])
        assert delta > 0
        w[x] -= delta
        w[y] -= delta
        steps += 1
        assert sum(w) % 2 and check_decider(F, w)
    return tuple(w), steps


def maximal(F):
    return [f for f in F if not any(f != g and f & g == f for g in F)]


def lp_certificate(F, n):
    """Solve finite primal/dual games; verify exact rational certificates."""
    # Maximize epsilon with w>=0, sum w=1 and w(F)+epsilon<=1/2.
    rows = [[int(f >> i & 1) for i in range(n)] + [1] for f in F]
    if not F:
        return [Fraction(1)]+[Fraction(0)]*(n-1), None
    res = linprog([0]*n+[-1], A_ub=rows, b_ub=[.5]*len(F), A_eq=[[1]*n+[0]], b_eq=[1], bounds=[(0,None)]*n+[(None,None)], method='highs')
    assert res.success
    w = [Fraction(float(x)).limit_denominator(10**7) for x in res.x[:n]]
    if res.x[-1] > 1e-8:
        assert sum(w)==1 and min(w)>=0 and check_decider(F,w)
        return w, None
    # Nonweightability: positive dual weights with membership >=1/2 everywhere.
    y = [Fraction(float(-x)).limit_denominator(10**7) for x in res.ineqlin.marginals]
    assert min(y)>=0 and sum(y)==1 and all(2*sum(v for f,v in zip(F,y) if f>>i&1)>=1 for i in range(n))
    return None, y


def clique_cancel(F, y, n):
    M = maximal(F)
    z = {m:Fraction(0) for m in M}
    for f, v in zip(F, y):
        z[next(m for m in M if f & m == f)] += v
    while True:
        pair = next(((f,g) for f,g in combinations(z,2) if z[f]>0 and z[g]>0 and not f&g), None)
        if not pair:
            break
        f,g=pair; delta=min(z[f],z[g]); z[f]-=delta; z[g]-=delta
    K = [f for f in z if z[f]>0]
    assert K
    assert all(incompatible(f,g,(1<<n)-1) for f,g in combinations(K,2))
    total = sum(z.values())
    assert all(2*sum(z[f] for f in K if f>>i&1)>=total for i in range(n))
    return K


def circular(n):
    full=(1<<n)-1
    S=set()
    for i in range(n):
        a=0
        for j in range(1,n):
            a |= 1<<((i+j-1)%n)
            S.add(full^a if a>>(n-1)&1 else a)
    rows=sorted(S)
    # Compute independently all strict majority orientations of odd subsets.
    expect={}
    for marks in range(1,full+1):
        m=marks.bit_count()
        if m%2:
            F=tuple(a if 2*(a&marks).bit_count()<m else full^a for a in rows)
            assert F not in expect
            expect[F]=marks
    seen=0
    for F in orientations(rows,full):
        marks=expect.pop(F)
        # Reconstruct the marks by the lifted right endpoints of forbidden arcs.
        FS=set(F)
        right=[]
        for i in range(n):
            a=0; end=i
            for j in range(i+1,i+n):
                a|=1<<(j-1)%n
                if a in FS: end=j
                else: break
            right.append(end)
        assert all(right[i]<=right[i+1] for i in range(n-1))
        assert right[-1]<=right[0]+n
        recon=sum(1<<i for i in range(n) if (right[(i+1)%n]+(n if i==n-1 else 0))>right[i])
        assert recon==marks,(n,F,right,recon,marks)
        seen+=1
    assert not expect and seen==1<<(n-1)
    return seen


def octa_bad(F,n):
    return any(all(sum(bool(f>>i&1) for f in Q)==2 for i in range(n)) for Q in combinations(F,4))


def main():
    rng=random.Random(2920261203)
    print('full-circle consistent orientations',sum(circular(n) for n in range(2,13)),flush=True)
    totals=[0]*7
    # 2,500 sampled orientations of arbitrary, weak, and 2-compatible systems.
    for mode in ('arbitrary','weak','two'):
        for it in range(850):
            n=rng.randrange(4,11); full=(1<<n)-1
            pool=list(range(1,1<<(n-1))); rng.shuffle(pool); rows=[]
            target=rng.randrange(4,20)
            for a in pool:
                nei=[b for b in rows if incompatible(a,b,full)]
                if mode=='weak' and any(not weak_triple(a,b,c,full) for b,c in combinations(nei,2)):
                    continue
                if mode=='two' and any(incompatible(b,c,full) for b,c in combinations(nei,2)):
                    continue
                rows.append(a)
                if len(rows)>=target:break
            if mode!='arbitrary':
                assert all(weak_triple(a,b,c,full) for a,b,c in combinations(rows,3))
            # Uniform sampled rooted-minima clique (all cliques for small split list).
            K=rng.choice(list(cliques(rows,full)))
            F=tuple(full^a if any(a&b==b for b in K) else a for a in rows)
            assert all(a|b!=full for a,b in combinations(F,2))
            w,y=lp_certificate(F,n);totals[0]+=1
            if y is not None:
                support=clique_cancel(F,y,n);totals[1]+=1
                if mode!='arbitrary':
                    assert octa_bad(F,n) and len(support)==4
                    totals[2]+=1
            elif mode!='arbitrary':
                assert not octa_bad(F,n)
                factor=lcm(*(x.denominator for x in w))
                z=[int(x*factor)*2*(1<<100) for x in w]
                z[next(i for i,v in enumerate(z) if v)]+=1
                m,steps=rounding(F,z)
                assert check_decider(F,m) and all(x in (0,1) for x in m)
                totals[3]+=1;totals[4]+=steps
                if mode=='two':
                    assert any(check_decider(F,[int(i in S) for i in range(n)]) for k in (1,3,5) if k<=n for S in combinations(range(n),k))
                    totals[5]+=1
            if mode!='arbitrary':totals[6]+=1
        print(mode,totals,flush=True)
    # All 16 orientations of the exact 6-atom octahedron.
    rows=[7,14,28,21];full=63
    rows=[full^a if a&32 else a for a in rows]
    bad=0
    for F in orientations(rows,full):
        w,y=lp_certificate(F,6)
        assert (y is not None)==octa_bad(F,6)
        if y is not None:bad+=1
        else:
            assert any(check_decider(F,[int(i in S) for i in range(6)]) for k in (1,3,5) for S in combinations(range(6),k))
    assert bad==2
    print('octahedron bad orientations',bad,'PASS')


if __name__=='__main__':main()
