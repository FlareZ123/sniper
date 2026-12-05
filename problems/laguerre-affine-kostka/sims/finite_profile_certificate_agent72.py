#!/usr/bin/env python3
"""Finite exact certificates for unbounded Laguerre mark profiles (Agent72).

No finite bound on the number of affine factors is assumed. The proof of the
orthant test and completeness is in finite-profile-and-separation-agent72.md.
Python >=3.10; NumPy is optional (integer-only accelerated lower bounds).
"""
import argparse
import functools as ft
import itertools as it
import math
from collections import Counter, deque
from fractions import Fraction


@ft.cache
def subsets(w, r):
    return tuple(it.combinations(range(w), r))


def multinomial(k):
    """N! / prod k_i!, with nonnegative integral k_i."""
    ans = 1
    n = sum(k)
    for x in k:
        ans *= math.comb(n, x)
        n -= x
    return ans


def shapes(n, w, cap=None):
    """Exactly all positive nonincreasing w-vectors of total n."""
    if w == 0:
        if n == 0:
            yield ()
        return
    if cap is None:
        cap = n
    for a in range(min(cap, n-w+1), (n+w-1)//w-1, -1):
        for b in shapes(n-a, w-1, a):
            yield (a,)+b


def contents(a):
    """All content multiplicity-count vectors of degree N, max letter multiplicity
    <=w, and number of distinct letters >=a[0]. The latter conditions are
    necessary for a nonzero leading allocation count. No support lost.
    m[r-1] is the number of letters with multiplicity r.
    """
    N, w, surplus = sum(a), len(a), sum(a[1:])
    def rec(r, ex, mass):
        if r == 1:
            if mass <= N:
                yield (N-mass,)
            return
        for m in range(min(ex//(r-1), (N-mass)//r)+1):
            for low in rec(r-1, ex-(r-1)*m, mass+r*m):
                yield low+(m,)
    yield from rec(w, surplus, 0)


@ft.lru_cache(maxsize=400000)
def count(m, k):
    """Coefficient of a specified x^mu in product e_{k_i}, k sorted.
    Equivalently zero-one matrices with column sums k and m[r-1] rows of sum r.
    The rows are distinguished, so there is no division by repeated row types.
    """
    assert len(m) == len(k)
    if min(k, default=0) < 0 or sum(k) != sum((i+1)*v for i,v in enumerate(m)):
        return 0
    if not any(m):
        return int(not any(k))
    if k[0] > sum(m):
        return 0
    r = max(i+1 for i,v in enumerate(m) if v)
    if r > sum(v>0 for v in k):
        return 0
    if r == 1:
        return multinomial(k)
    mm = m[:r-1]+(m[r-1]-1,)+m[r:]
    if r == len(k):
        return count(mm, tuple(v-1 for v in k))
    options = Counter()
    for S in subsets(len(k), r):
        if any(k[i] == 0 for i in S):
            continue
        v = list(k)
        for i in S:
            v[i] -= 1
        options[tuple(sorted(v, reverse=True))] += 1
    return sum(c*count(mm, v) for v,c in options.items())


@ft.lru_cache(maxsize=5000)
def terms(a):
    """Grouped signed dual-Jacobi--Trudi terms: (sorted degree vector, sign sum).
    This DP is a determinant expansion; partial permutation sign gains one
    inversion for each previously chosen column greater than the new column.
    """
    w = len(a)
    partial = {(0, ()): 1}
    for i,ai in enumerate(a):
        nxt = Counter()
        for (used,k),c in partial.items():
            for j in range(w):
                if used>>j&1 or ai+j-i < 0:
                    continue
                sign = (-1)**((used>>(j+1)).bit_count())
                v = tuple(sorted(k+(ai+j-i,), reverse=True))
                nxt[(used|1<<j, v)] += c*sign
        partial = {u:v for u,v in nxt.items() if v}
    assert partial.get(((1<<w)-1, a)) == 1
    return tuple(sorted(((k,s) for (_,k),s in partial.items()), reverse=True))


@ft.lru_cache(maxsize=20000)
def elem(k):
    """Numeric elementary symmetric polynomial vector of k."""
    e = [1]+[0]*len(k)
    for x in k:
        for r in range(len(k),0,-1):
            e[r] += x*e[r-1]
    return tuple(e)


def certify_shape(a, use_numpy=True):
    """Unbounded-profile proof for one shape, via exact monotone orthant cover.
    Returns tested profiles, tail frontier, content count, coefficient-profile
    comparisons, exact fallback count, maximum explicitly tested mark total.
    A failure is an exact negative coefficient.
    """
    w = len(a)
    assert w >= 3 and a[-1] > 0 and tuple(sorted(a,reverse=True)) == a
    rs = tuple(range(3,w+1))
    ts = terms(a)
    vs, ss = [k for k,s in ts], [s for k,s in ts]
    lead = vs.index(a)
    assert ss[lead] == 1
    e = [elem(k) for k in vs]
    f = [multinomial(k) for k in vs]
    neg = [i for i,s in enumerate(ss) if s < 0]
    assert all(0 <= e[i][r] < e[lead][r] for i in range(len(vs)) if i!=lead for r in rs)
    mus = [m for m in contents(a) if count(m,a)>0]
    counts = [[count(m,k) for k in vs] for m in mus]
    for row in counts:
        assert row[lead] > 0
        assert all(row[i]*f[lead] <= row[lead]*f[i] for i in range(len(vs)))
    if use_numpy:
        try:
            import numpy as np
        except ImportError:
            use_numpy = False
    if use_numpy:
        # All directed-rounding bounds and products are exact integers.
        # Choose B with provably no signed int64 overflow, even mid-dot-product.
        mass = sum(abs(s) for s in ss)
        B = 1 << max(1,(60-mass.bit_length())//2)
        assert B*B*mass < 2**63
        mat = np.array([[(s*B*c//row[lead]) if s>=0 else -((-s*B*c+row[lead]-1)//row[lead])
                         for c,s in zip(row,ss)] for row in counts],dtype=np.int64)
    zero = (0,)*len(rs)
    todo, seen = deque([zero]), {zero}
    safe = checked = exact = mx = 0
    while todo:
        m = todo.popleft()
        ww = [math.prod(ei[r]**p for r,p in zip(rs,m)) for ei in e]
        W = ww[lead]
        # Bound all negative terms by the leading allocation using multinomials.
        # Every coordinatewise successor has at most these relative weights.
        if sum(-ss[i]*f[i]*ww[i] for i in neg) <= f[lead]*W:
            safe += 1
            continue
        checked += 1
        mx = max(mx,sum(m))
        if use_numpy:
            v = np.array([(B*z//W) if s>=0 else ((B*z+W-1)//W) for z,s in zip(ww,ss)],dtype=np.int64)
            ids = np.flatnonzero(mat@v<0)
        else:
            ids = range(len(mus))
        for j in ids:
            exact += 1
            value = sum(s*c*z for s,c,z in zip(ss,counts[j],ww))
            if value < 0:
                raise AssertionError(('COUNTEREXAMPLE',a,mus[j],m,value))
        for i in range(len(rs)):
            mm = m[:i]+(m[i]+1,)+m[i+1:]
            if mm not in seen:
                seen.add(mm)
                todo.append(mm)
    return checked,safe,len(mus),checked*len(mus),exact,mx


def ratio(b):
    """Exact min K_{nu,mu}/C_mu(b) over nonzero leading allocations, nu'=b."""
    ts = terms(b)
    vals = []
    for m in contents(b):
        cb = count(m,b)
        if cb:
            K = sum(s*count(m,k) for k,s in ts)
            vals.append(Fraction(K,cb))
    assert vals and min(vals)>0
    return min(vals)


def cross(A,b):
    """Sum of negative cross-block factorial ratios, first column not fixed."""
    a = (A,)+b
    w = len(a)
    z = Fraction()
    for p in it.permutations(range(w)):
        if p[0]==0 or sum(p[i]>p[j] for i in range(w) for j in range(i+1,w))%2==0:
            continue
        k = tuple(a[i]+p[i]-i for i in range(w))
        if min(k)<0:
            continue
        z += Fraction(multinomial(k),multinomial(a))
    return z


def threshold(b):
    """Smallest A>=b[0] with cross(A,b)<=rho(b); valid for all larger A."""
    rr = ratio(b)
    low, high = b[0]-1, b[0]
    while cross(high,b)>rr:
        high *= 2
    while low+1<high:
        mid = (low+high)//2
        if cross(mid,b)<=rr:
            high = mid
        else:
            low = mid
    assert cross(high,b)<=rr and (high==b[0] or cross(high-1,b)>rr)
    return high,rr


def certify_width(w,nmin,nmax,use_numpy):
    total=[0]*5; mx=0; ns=0
    for n in range(nmin,nmax+1):
        row=[0]*5; local=0; lm=0
        for a in shapes(n,w):
            v=certify_shape(a,use_numpy)
            for i in range(5):row[i]+=v[i];total[i]+=v[i]
            mx=max(mx,v[5]);lm=max(lm,v[5]);ns+=1;local+=1
        print('degree',n,'width',w,'shapes',local,'stats',row,'max marks',lm,flush=True)
    print('CERTIFICATE PASS',w,nmin,nmax,'shapes',ns,'stats',total,'max marks',mx,flush=True)


def certify_stabilization(hmin,hmax,use_numpy):
    """All width-four shapes a=(A,b,c,d), b in [hmin,hmax], any A>=b.
    The analytic stabilization theorem uses the width-three lower moments and
    quadratic bound. For A below threshold every profile is covered exactly.
    """
    total=[0]*5; mx=0; ns=0; nt=0
    for h in range(hmin,hmax+1):
        for c in range(1,h+1):
            for d in range(1,c+1):
                b=(h,c,d)
                t,rr=threshold(b)
                row=[0]*5;lm=0;nt+=1
                for A in range(h,t):
                    v=certify_shape((A,)+b,use_numpy)
                    for i in range(5):row[i]+=v[i];total[i]+=v[i]
                    mx=max(mx,v[5]);lm=max(lm,v[5]);ns+=1
                print('tail',b,'threshold',t,'rho',str(rr),'shapes',t-h,'stats',row,'max marks',lm,flush=True)
    print('STABILIZATION PASS',hmin,hmax,'tails',nt,'finite shapes',ns,'stats',total,'max marks',mx,flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--no-numpy',action='store_true')
    sub=p.add_subparsers(dest='mode',required=True)
    q=sub.add_parser('width');q.add_argument('w',type=int);q.add_argument('nmin',type=int);q.add_argument('nmax',type=int)
    q=sub.add_parser('stabilize');q.add_argument('hmin',type=int);q.add_argument('hmax',type=int)
    a=p.parse_args()
    if a.mode=='width':certify_width(a.w,a.nmin,a.nmax,not a.no_numpy)
    else:certify_stabilization(a.hmin,a.hmax,not a.no_numpy)
