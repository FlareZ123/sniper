#!/usr/bin/env python3
"""Finite regressions and explicit subroutines for the unary-input theorem.
No finite regression is used as a proof of the unbounded theorem.
Run: python unary_periodic139.py (Python 3 + sympy).
"""
from dataclasses import dataclass
from functools import lru_cache
from itertools import product, permutations
from math import comb
from random import Random
import sympy as sp


def period(w, k):
    return next((p for p in range(1, min(k, len(w))+1)
                 if all(w[i] == w[i-p] for i in range(p, len(w)))), None)


def greedy(w, k):
    ans = []
    cur = ''
    for c in w:
        if cur and period(cur+c, k) is None:
            ans.append(cur)
            cur = ''
        cur += c
    if cur:
        ans.append(cur)
    return ans


def optimum(w, k):
    @lru_cache(None)
    def go(i):
        if i == len(w):
            return 0
        return 1 + min(go(j) for j in range(i+1, len(w)+1)
                       if period(w[i:j], k) is not None)
    return go(0)


@dataclass(frozen=True)
class Track:
    # z in [lo,hi], z % P == res; address (a*z+b)_coordinates; letter.
    lo: int
    hi: int
    res: int
    vec: tuple
    letter: str

    def points(self, P):
        return [z for z in range(self.lo, self.hi+1) if z % P == self.res]

    def address(self, z):
        return tuple(a*z+b for a,b in self.vec)


def explicit(tracks, P):
    pairs = [(t.address(z), t.letter) for t in tracks for z in t.points(P)]
    assert len({a for a,_ in pairs}) == len(pairs), 'address collision'
    return ''.join(c for _,c in sorted(pairs))


def merge(tracks, P):
    """Produce explicit periodic pieces via the proof's affine-track sweep.
    The test implementation expands each interval to make checking easy.
    A symbolic version keeps cycle word and repeat count instead.
    """
    tracks = [t for t in tracks if t.points(P)]
    if not tracks:
        return []
    if not tracks[0].vec:
        assert len(tracks) == 1 and len(tracks[0].points(P)) == 1
        return [tracks[0].letter]
    fixed = {}
    varying = []
    for t in tracks:
        a,b = t.vec[0]
        if a == 0:
            fixed.setdefault(b, []).append(Track(t.lo,t.hi,t.res,t.vec[1:],t.letter))
        else:
            # Reparametrize by first coordinate y=a*z+b.
            assert abs(a) == 1
            x0,x1 = sorted([a*t.lo+b, a*t.hi+b])
            tail = tuple((aa*a,bb-aa*a*b) for aa,bb in t.vec[1:])
            varying.append(Track(x0,x1,(a*t.res+b)%P,tail,t.letter))
    boundaries = set()
    for t in varying:
        boundaries.update([t.lo,t.hi+1])
    for y in fixed:
        boundaries.update([y,y+1])
    # All affine sign changes: split at floor(root), floor(root)+1.
    for i,t in enumerate(varying):
        for s in varying[i+1:]:
            for (a,b),(c,d) in zip(t.vec,s.vec):
                if a != c:
                    r = (d-b)//(a-c)
                    boundaries.update([r,r+1])
    B = sorted(boundaries)
    pieces = []
    for lo,hi1 in zip(B,B[1:]):
        hi = hi1-1
        if lo in fixed:
            assert hi == lo
            sub = list(fixed[lo])
            for t in varying:
                if t.lo <= lo <= t.hi and lo % P == t.res:
                    sub.append(Track(0,0,0,tuple((0,v) for v in t.address(lo)),t.letter))
            pieces.extend(merge(sub,P))
        else:
            w = ''
            for y in range(lo,hi+1):
                active = [(t.address(y),t.letter) for t in varying
                          if t.lo <= y <= t.hi and y % P == t.res]
                w += ''.join(c for _,c in sorted(active))
            if w:
                assert period(w,P*len(tracks)) is not None
                pieces.append(w)
    return pieces


def ordered_partitions(k):
    if k == 0:
        yield ()
        return
    # Every surjection from k labels to m ordered positions, m<=k.
    for m in range(1,k+1):
        for at in product(range(m), repeat=k):
            if len(set(at)) == m:
                yield tuple(sum(1<<j for j in range(k) if at[j]==i) for i in range(m))


def unary_period(delta):
    f = tuple(range(len(delta)))
    seen = {}
    i = 0
    while f not in seen:
        seen[f] = i
        f = tuple(delta[q][0] for q in f)
        i += 1
    return seen[f], i-seen[f]


def accepted_types(delta, finals, k, T, P):
    # Gap entry = (base, free), actual gap base+P*u if free.
    G = [(g,False) for g in range(T)] + [(T+r,True) for r in range(P)]
    for parts in ordered_partitions(k):
        for gaps in product(G,repeat=len(parts)+1):
            q = 0
            for i,(base,_) in enumerate(gaps):
                for _ in range(base):
                    q = delta[q][0]
                if i < len(parts):
                    q = delta[q][parts[i]]
            if q in finals:
                yield parts,gaps


def fiber_contribution(parts,gaps,kx):
    # x labels occupy low kx bits; return x ordered partition and per-gap C,h.
    mask = (1<<kx)-1
    xparts = []
    Cs,hs = [],[]
    c,h = gaps[0][0],int(gaps[0][1])
    for i,p in enumerate(parts):
        if p & mask:
            xparts.append(p & mask)
            Cs.append(c);hs.append(h)
            c,h = gaps[i+1][0],int(gaps[i+1][1])
        else:
            c += 1+gaps[i+1][0]
            h += int(gaps[i+1][1])
    Cs.append(c);hs.append(h)
    return tuple(xparts),tuple(Cs),tuple(hs)


def fiber_formula(contribs,xparts,xgaps,P):
    us = sp.symbols('u0:'+str(sum(f for _,f in xgaps)))
    j = 0
    gs = []
    for g,free in xgaps:
        gs.append((g+P*us[j],g,free) if free else (sp.Integer(g),g,False))
        j += int(free)
    total = 0
    for xp,Cs,hs in contribs:
        if xp != xparts:
            continue
        p = sp.Integer(1)
        for (g,b,free),C,h in zip(gs,Cs,hs):
            if h == 0:
                if free or b != C:
                    p = 0; break
            elif b < C or (b-C)%P:
                assert not free or b>=C
                p = 0; break
            elif free:
                q = (g-C)/P
                p *= sp.prod(q+j for j in range(1,h))/sp.factorial(h-1)
            else:
                p *= comb((b-C)//P+h-1,h-1)
        total += p
    return tuple(us),sp.expand(total)


def marked_word(n, xs):
    w = [0]*n
    for j,x in enumerate(xs):
        w[x] |= 1<<j
    return w


def accept(delta,finals,w):
    q = 0
    for a in w:
        q = delta[q][a]
    return q in finals


def actual_x_type(n,xs,T,P):
    uniq = sorted(set(xs))
    xp = tuple(sum(1<<j for j,x in enumerate(xs) if x==v) for v in uniq)
    g = [b-a-1 for a,b in zip([-1]+uniq,uniq+[n])]
    gg = [(a,False) if a<T else (T+(a-T)%P,True) for a in g]
    uu = [(a-b)//P for a,(b,f) in zip(g,gg) if f]
    return xp,tuple(gg),uu


def sum_only(expr,us):
    if len(us)<=1:
        return True
    s = sp.Symbol('S')
    q = sp.Poly(sp.expand(expr.subs(us[-1],s-sum(us[:-1]))),*us[:-1],s)
    return all(not any(mon[:-1]) for mon,coef in q.terms() if coef)


def run():
    rng = Random(13920261213)
    gcount = 0
    for n in range(11):
        for w in map(''.join,product('ab',repeat=n)):
            for k in range(1,5):
                blocks = greedy(w,k)
                assert ''.join(blocks)==w and len(blocks)==optimum(w,k)
                assert all(period(b,k) for b in blocks)
                gcount += 1
    print('greedy-optimal exhaustive:',gcount)
    tcount=0
    for _ in range(4000):
        P=rng.randint(1,5);M=rng.randint(1,10);H=rng.randint(1,5)
        tracks=[]
        for i in range(M):
            lo=rng.randint(-10,10);hi=lo+rng.randint(0,50)
            vec=tuple((rng.randint(-1,1),rng.randint(-30,30)) for _ in range(H))
            if all(a==0 for a,b in vec):
                hi=lo
            vec+=((0,i),) # distinguish tracks
            tracks.append(Track(lo,hi,rng.randrange(P),vec,chr(65+i)))
        parts=merge(tracks,P)
        assert ''.join(parts)==explicit(tracks,P)
        assert all(period(w,P*M) for w in parts)
        tcount+=1
    print('affine-track exact sorted-word comparisons:',tcount)
    fcount=0;pcount=0
    for kx,ky,reps in [(1,1,25),(2,1,12),(1,2,12)]:
        k=kx+ky
        for _ in range(reps):
            Q=rng.randint(1,3)
            delta=tuple(tuple(rng.randrange(Q) for a in range(1<<k)) for q in range(Q))
            finals={q for q in range(Q) if rng.getrandbits(1)}
            T,P=unary_period(delta)
            cs=[fiber_contribution(a,b,kx) for a,b in accepted_types(delta,finals,k,T,P)]
            TT=max([T]+[c+1 for _,C,_ in cs for c in C])
            cache={}
            # sample both small and beyond all threshold boundaries.
            for n in [1,2,3,4,5,TT+1,2*TT+P+1]:
                for _ in range(9):
                    xs=tuple(rng.randrange(n) for _ in range(kx))
                    xp,xg,uu=actual_x_type(n,xs,TT,P)
                    key=xp,xg
                    if key not in cache:
                        cache[key]=fiber_formula(cs,xp,xg,P);pcount+=1
                    us,expr=cache[key]
                    predicted=expr.subs(dict(zip(us,uu)))
                    brute=sum(accept(delta,finals,marked_word(n,xs+ys))
                              for ys in product(range(n),repeat=ky))
                    assert predicted==brute,(n,xs,predicted,brute,T,P,delta)
                    fcount+=1
    print('fiber-polynomial vs brute counts:',fcount,'formulas:',pcount)
    u,v,w=sp.symbols('u v w')
    assert sum_only((u+v+w)**3+2*(u+v+w)+1,(u,v,w))
    assert not sum_only(u*v+w,(u,v,w))
    print('all checks passed')

if __name__=='__main__':
    run()
