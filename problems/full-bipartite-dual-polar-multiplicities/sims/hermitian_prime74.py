#!/usr/bin/env python3
"""Exact prime coefficient pairings for Hermitian modular opposition.

No finite-field graph enumeration; computes R_{n,p}(i,j) via the determinant
translation matrix and its minor-power subspaces. Run: python ... --n 3 --p 3.
"""
from collections import defaultdict, deque
from functools import lru_cache
from itertools import permutations, product
from math import comb, factorial
import argparse
import time


def add(v, w, a, p):
    if not a:
        return
    for k, b in w.items():
        c = (v.get(k, 0) + a*b) % p
        if c:
            v[k] = c
        elif k in v:
            del v[k]


def scale(v, a, p):
    return {k: a*b % p for k, b in v.items() if a*b % p}


class Basis:
    def __init__(self, p, lifts=False):
        self.p = p
        self.rows = {}
        self.lifts = {} if lifts else None

    def insert(self, v, lift=None):
        v = dict(v)
        if self.lifts is not None:
            lift = dict(lift)
        while v:
            k = min(v)
            if k not in self.rows:
                inv = pow(v[k], -1, self.p)
                v = scale(v, inv, self.p)
                self.rows[k] = v
                if self.lifts is not None:
                    self.lifts[k] = scale(lift, inv, self.p)
                return v
            a = -v[k] % self.p
            add(v, self.rows[k], a, self.p)
            if self.lifts is not None:
                add(lift, self.lifts[k], a, self.p)
        return None

    def preimage(self, v):
        assert self.lifts is not None
        v = dict(v)
        lift = {}
        while v:
            k = min(v)
            assert k in self.rows, ('not in top image', k)
            a = v[k]
            add(v, self.rows[k], -a, self.p)
            add(lift, self.lifts[k], a, self.p)
        return lift


def det_power(n, p):
    h = p-1
    zero = (0,)*(n*n)
    terms = []
    for perm in permutations(range(n)):
        sign = (-1)**sum(perm[a] > perm[b] for a in range(n) for b in range(a+1,n))
        m = [0]*(n*n)
        for a,b in enumerate(perm):
            m[a*n+b] = 1
        terms.append((tuple(m),sign))
    f = {zero:1}
    for _ in range(h):
        g = {}
        for a,c in f.items():
            for b,d in terms:
                m = tuple(x+y for x,y in zip(a,b))
                g[m] = (g.get(m,0)+c*d)%p
        f = {k:v for k,v in g.items() if v}
    return f


def translation(n,p):
    # Column indexed by Y exponent, maps to X coefficient vector of det(X-Y)^h.
    cols = defaultdict(dict)
    for m,c in det_power(n,p).items():
        nz = [k for k,e in enumerate(m) if e]
        for a in product(*(range(m[k]+1) for k in nz)):
            y = [0]*(n*n)
            x = list(m)
            t = c
            for k,e in zip(nz,a):
                y[k] = e
                x[k] -= e
                t = t*comb(m[k],e)*((-1)**e)%p
            if t:
                cols[tuple(y)][tuple(x)] = t
    return cols


@lru_cache(maxsize=None)
def weight(n,m):
    return (tuple(sum(m[i*n+j] for j in range(n)) for i in range(n)),
            tuple(sum(m[i*n+j] for i in range(n)) for j in range(n)))


def complement(w,h):
    return tuple(tuple(h-x for x in a) for a in w)


def top_basis(n,p):
    out = {}
    for y,v in translation(n,p).items():
        w = weight(n,next(iter(v)))
        out.setdefault(w,Basis(p,True)).insert(v,{y:1})
    return out


def embedded(m,i,n):
    x = [0]*(n*n)
    for a in range(i):
        for b in range(i):
            x[a*n+b] = m[a*i+b]
    return tuple(x)


def root_coefficients(v,n,p,axis,src,dst):
    # X_{src,k} -> X_{src,k}+t X_{dst,k}; analogous on columns.
    ss = [src*n+k if axis==0 else k*n+src for k in range(n)]
    dd = [dst*n+k if axis==0 else k*n+dst for k in range(n)]
    out = defaultdict(dict)
    for m,c in v.items():
        for es in product(*(range(m[k]+1) for k in ss)):
            d = sum(es)
            if not d:
                continue
            x = list(m)
            a = c
            for k,l,e in zip(ss,dd,es):
                x[k] -= e
                x[l] += e
                a = a*comb(m[k],e)%p
            key=tuple(x)
            a=(out[d].get(key,0)+a)%p
            if a:
                out[d][key]=a
            elif key in out[d]:
                del out[d][key]
    return (w for w in out.values() if w)


def minor_space(n,i,p,top):
    # The span of all translates of i-minor powers under row/column GL_n.
    if i==n:
        return top
    out = {}
    queue = deque()
    def insert(v):
        if not v:
            return
        w=weight(n,next(iter(v)))
        assert max(w[0]+w[1],default=0)<=p-1, ('row cap',w)
        assert w in top
        # All rows are weight-homogeneous; top containment is independently tested.
        z=out.setdefault(w,Basis(p)).insert(v)
        if z is not None:
            top[w].preimage(z)
            queue.append((w,z))
    for v in translation(i,p).values():
        insert({embedded(m,i,n):c for m,c in v.items()})
    while queue:
        w,v=queue.popleft()
        for axis in (0,1):
            for src in range(n):
                if w[axis][src]==0:
                    continue
                for dst in range(n):
                    if src==dst or w[axis][dst]==p-1:
                        continue
                    for z in root_coefficients(v,n,p,axis,src,dst):
                        insert(z)
    return out


def dim(space):
    return sum(len(b.rows) for b in space.values())


def pair_rank(n,p,top,S,T):
    h=p-1
    total=0
    for w,B in S.items():
        wc=complement(w,h)
        if wc not in T:
            continue
        rows=list(T[wc].rows.values())
        rb=Basis(p)
        for v in B.rows.values():
            pre=top[w].preimage(v)
            row={}
            for k,u in enumerate(rows):
                c=sum(a*u.get(m,0) for m,a in pre.items())%p
                if c:
                    row[k]=c
            rb.insert(row)
        total+=len(rb.rows)
    return total


def coefficients(n,p):
    a=[1]
    for _ in range(n):
        b=[0]*(len(a)+p-1)
        for k,c in enumerate(a):
            for j in range(p):
                b[k+j]+=c
        a=b
    return a


def closed_table(n,p):
    d=coefficients(n,p)
    h=p-1
    return [[sum(d[k]**2 for k in range((n-j)*h,i*h+1))
             for j in range(n+1)] for i in range(n+1)]


def table(n,p):
    start=time.monotonic()
    top=top_basis(n,p)
    spaces=[minor_space(n,i,p,top) for i in range(n+1)]
    ds=[dim(s) for s in spaces]
    R=[[pair_rank(n,p,top,s,t) for t in spaces] for s in spaces]
    assert R==[list(x) for x in zip(*R)]
    assert R[-1]==ds
    assert R==closed_table(n,p)
    # Independently compare every determinant monomial with the top-degree
    # truncated-polynomial substitution formula.
    for m,c in det_power(n,p).items():
        expected=pow(factorial(p-1),n,p)
        for a in m:
            expected=expected*pow(factorial(a),-1,p)%p
        assert c==expected
    assert all(R[i][j]==0 for i in range(n+1) for j in range(n+1) if i+j<n)
    if p==2:
        assert ds==[sum(comb(n,k)**2 for k in range(i+1)) for i in range(n+1)]
        assert R==[[sum(comb(n,k)**2 for k in range(max(0,n-j),i+1)) for j in range(n+1)] for i in range(n+1)]
    print(f'n={n} p={p} dims={ds} R={R} seconds={time.monotonic()-start:.3f}',flush=True)
    return R


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--n',type=int,default=3)
    parser.add_argument('--p',type=int,default=3)
    parser.add_argument('--tests',action='store_true')
    a=parser.parse_args()
    if a.tests:
        for p in (2,3,5):
            for n in range(1,5 if p<5 else 4):
                table(n,p)
    else:
        table(a.n,a.p)
