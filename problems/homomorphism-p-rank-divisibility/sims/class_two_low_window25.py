#!/usr/bin/env python3
"""Literal class-two central extensions and independent tuple/offset diagnostics.
No external dependencies.  Finite checks are not the all-parameter proof.
"""
from functools import lru_cache
from itertools import product, combinations_with_replacement
from math import prod


def vp(n, p):
    assert n > 0
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    return v


def span_poly(p, k, X):
    return prod(X - p**i for i in range(k))


def iso_num(p, m, k):
    num = prod(p**(2*m-i) - p**i for i in range(k))
    den = prod(p**k-p**i for i in range(k))
    assert num % den == 0
    return num // den


def symp(p, m, X):
    return sum(iso_num(p,m,k)*span_poly(p,k,X) for k in range(m+1))


def singular_nonzero(m, eps):
    return 0 if m == 0 else 2**(2*m-1) + eps*2**(m-1) - 1


def quad_num(m, eps, k):
    num = prod(2**i*singular_nonzero(m-i,eps) for i in range(k))
    den = prod(2**k-2**i for i in range(k))
    assert num % den == 0
    return num // den


def quad(m, eps, X):
    return sum(quad_num(m,eps,k)*span_poly(2,k,X) for k in range(m+1))


class CentralGroup:
    """Elements (central exponent, label); integer carry cocycle."""
    def __init__(self, p, c, planes, powers):
        self.p, self.c, self.planes, self.powers = p,c,tuple(planes),tuple(powers)
        self.zmod = p**c
        self.mods = tuple(p**a for a in planes for _ in range(2))
        self.vs = list(product(*(range(q) for q in self.mods)))
        self.zero = self.vs[0]
        self.N = len(self.vs)
        self.full = (1 << self.N)-1
        self.comm = []
        for v in self.vs:
            self.comm.append(sum(1 << i for i,w in enumerate(self.vs)
                                 if self.cocycle(v,w) == self.cocycle(w,v)))
        self.allowed = {}
        self.active = 0
        high = [i for i,a in enumerate(planes) if a >= 2]
        if len(high) == 1:
            a = planes[high[0]]
            for i,v in enumerate(self.vs):
                z,w = self.power((0,v),p**a)
                if w == self.zero and z % p:
                    self.active |= 1 << i

    def cocycle(self, v, w):
        carries = sum((x+y)//q*u for x,y,q,u in zip(v,w,self.mods,self.powers))
        cross = sum(-v[2*i+1]*w[2*i]*self.p**(self.c-a)
                    for i,a in enumerate(self.planes))
        return (carries+cross) % self.zmod

    def mul(self, A, B):
        z,v = A
        w,u = B
        return ((z+w+self.cocycle(v,u)) % self.zmod,
                tuple((x+y)%q for x,y,q in zip(v,u,self.mods)))

    def power(self, A, n):
        result = (0,self.zero)
        while n:
            if n & 1:
                result = self.mul(result,A)
            n >>= 1
            if n:
                A = self.mul(A,A)
        return result

    def rootmask(self, h):
        if h not in self.allowed:
            mask = 0
            for i,v in enumerate(self.vs):
                z,w = self.power((0,v),self.p**h)
                # Explicitly enumerate every central shift of this lift.
                roots = sum(w == self.zero and (z+r*self.p**h)%self.zmod == 0
                            for r in range(self.zmod))
                assert roots in (0,self.p**min(h,self.c))
                if roots:
                    mask |= 1 << i
            self.allowed[h] = mask
        return self.allowed[h]

    @lru_cache(maxsize=None)
    def count(self, masks, common):
        if not masks:
            return 1
        candidates = common & masks[0]
        if len(masks) == 1:
            return candidates.bit_count()
        total = 0
        while candidates:
            bit = candidates & -candidates
            i = bit.bit_length()-1
            candidates ^= bit
            total += self.count(masks[1:],common & self.comm[i])
        return total

    def norm(self, heights, inactive=False):
        masks = [self.rootmask(h) for h in heights]
        if inactive:
            masks = [x & ~self.active for x in masks]
        masks.sort(key=int.bit_count)
        return self.count(tuple(masks),self.full)


def predicted(G, hs):
    p,c,aa,uu = G.p,G.c,G.planes,G.powers
    d = len(hs)
    k = sum(h >= 2 for h in hs)
    q = sum(min(c,h)-1 for h in hs)
    X = p**d
    high = [a for a in aa if a >= 2]
    m = len(aa)
    if not high:
        if m == 0:
            return q, 1, None
        if p == 2 and c == 1:
            eps = (-1)**sum((uu[2*i]%2)*(uu[2*i+1]%2) for i in range(m))
            N = 2**(m-1)*(2**m-eps)
            F = quad(m,eps,X)+N*(2**k-1)*symp(2,m-1,2**(d-1))
            B = (2**m-eps)*2**k - 2**m
            off = None if B == 0 else q+m*(m-1)+vp(abs(B),2)
            return off,F,None
        nonzero = any(u%p for u in uu)
        K = sum(h >= c+1 for h in hs)
        if not nonzero:
            return q+m*m,symp(p,m,X),None
        F = X*symp(p,m-1,X)+p**(2*m-1)*(p**K-1)*symp(p,m-1,p**(d-1))
        return (q+m*m if K else None),F,None
    if q >= d:
        return None,None,None
    if len(high) >= 2:
        return None,None,0
    a = high[0]
    idx = aa.index(a)
    K = sum(h >= a+c for h in hs)
    if not K or not (uu[2*idx]%p or uu[2*idx+1]%p):
        return None,None,0
    L = sum(min(a+c,h)-min(c,h) for h in hs if h < a+c)
    B = 2*a+2*(m-1)-1+L+(a-1)*(K-1)
    A = p**B*(p**K-1)*symp(p,m-1,p**(d-1))
    return q+B+(m-1)**2,None,A


def run():
    # Independent ordered-basis Gaussian formulas, not the incidence recurrence.
    polys = 0
    for p in (2,3,5,7,11):
        for m in range(10):
            assert symp(p,m,0) == (-1)**m*p**(m*m)
            for d in range(1,12):
                X=p**d
                assert (symp(p,m,X)-symp(p,m,0)) % X == 0
                if m:
                    assert symp(p,m,p*X)-symp(p,m,X) == (p**(2*m)-1)*X*symp(p,m-1,X)
                polys += 1
    for m in range(1,10):
        for eps in (1,-1):
            assert quad(m,eps,0) == (-1)**m*eps*2**(m*(m-1))
            for d in range(1,12):
                for k in range(d+1):
                    F=quad(m,eps,2**d)+2**(m-1)*(2**m-eps)*(2**k-1)*symp(2,m-1,2**(d-1))
                    B=(2**m-eps)*2**k-2**m
                    assert (F-(-1)**(m-1)*2**(m*(m-1))*B) % (2**d) == 0
                    polys += 1
    cases = exact = active = strict = 0
    specs = [
        (2,1,(1,),(0,0)),(2,1,(1,),(1,1)),
        (2,1,(1,1),(0,0,0,0)),(2,1,(1,1),(1,1,0,0)),
        (2,1,(1,1,1),(0,)*6),(2,1,(1,1,1),(1,1,0,0,0,0)),
        (3,1,(1,),(0,0)),(3,1,(1,),(1,0)),
        (3,1,(1,1),(0,)*4),(3,1,(1,1),(1,0,0,0)),
        (5,1,(1,),(0,0)),(5,1,(1,),(1,0)),
        (2,2,(1,1),(0,)*4),(2,2,(1,1),(1,0,0,0)),
        (3,2,(1,),(0,0)),(3,2,(1,),(1,0)),
        (2,3,(1,),(2,0)),(2,3,(1,),(1,1)),
        (2,2,(2,),(0,0)),(2,2,(2,),(1,0)),(2,2,(2,),(1,1)),
        (2,3,(2,),(1,2)),(2,3,(3,),(1,0)),
        (3,2,(2,),(1,0)),(3,2,(2,),(0,0)),
        (2,2,(2,1),(1,0,0,0)),(2,2,(2,1),(1,0,1,1)),
        (2,3,(2,1),(0,0,1,0)),
        (2,2,(2,2),(1,0,1,0)),(2,3,(3,2),(1,0,0,0)),
    ]
    for p,c,aa,uu in specs:
        G=CentralGroup(p,c,aa,uu)
        e=c+max(aa)
        # All short sorted height profiles plus targeted many-low cases.
        prof=set()
        hs0=range(1,e+1)
        for d in range(1,5):
            prof.update(combinations_with_replacement(hs0,d))
        for low in range(1,13):
            for high in (0,1,2,3):
                for h in hs0:
                    prof.add((1,)*low+(h,)*high)
        for hs in sorted(prof):
            d=len(hs)
            s=sum(min(c,h) for h in hs)
            q=s-d
            F=G.norm(hs)
            v=q+vp(F,p)
            off,pred,act=predicted(G,hs)
            assert (v if v<d else None) == (off if off is not None and off<d else None),(p,c,aa,uu,hs,v,off)
            if pred is not None:
                assert F==pred,(p,c,aa,uu,hs,F,pred)
                exact += 1
            if act is not None and sum(a>=2 for a in aa)==1:
                fi=G.norm(hs,inactive=True)
                assert F-fi==act,(p,c,aa,uu,hs,F,fi,act)
                assert fi % p**hs.count(1)==0,(p,c,aa,uu,hs,fi)
                active += 1
            if v<d:
                strict += 1
            cases += 1
        G.count.cache_clear()
    print('Polynomial identities:',polys)
    print('Literal group height cases:',cases,'exact elementary-quotient counts:',exact,'active/inactive identities:',active,'low-window cases:',strict)
    print('PASS')


if __name__ == '__main__':
    run()
