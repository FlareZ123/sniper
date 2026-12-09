#!/usr/bin/env python3
"""Targeted exact replay of two-anchor pure and three-trail crossing inverses.

This is NOT an exhaustive proof of the counting theorem. Each accepted
repair is replayed from its output and only its bounded descriptor.
No external dependencies. Python >= 3.9.
"""
from collections import Counter
from itertools import combinations
import random


def pair(a, b):
    return (a, b) if a < b else (b, a)


class State:
    def __init__(self, successor, reciprocal, sides):
        self.s = dict(successor)
        self.r = set(reciprocal)
        self.A = tuple(sides)

    def copy(self):
        return State(self.s, self.r, self.A)

    def p(self):
        return {v:k for k,v in self.s.items()}

    def trail(self, e):
        result = [e]
        f = self.s[e]
        while f != e:
            result.append(f)
            f = self.s[f]
        return result

    def trails(self):
        unused = set(self.s)
        ans = []
        while unused:
            t = self.trail(min(unused))
            ans.append(t)
            unused.difference_update(t)
        return ans

    def mark(self, e):
        return self.A[e[0]] == self.A[e[1]]

    def single_pairs(self):
        return {pair(*e) for e in self.s}

    def bit(self, a, b):
        assert a != b
        p = pair(a,b)
        if p in self.single_pairs():
            return None
        return int(p in self.r)

    def defects(self):
        s = self.single_pairs()
        return {p for p in combinations(range(len(self.A)), 2)
                if self.mark(p) and (p in s or int(p in self.r) != self.A[p[0]])}

    def dirty(self):
        return {x for p in self.defects() for x in p}

    def double(self, e):
        return self.mark(e) and pair(*e) in self.defects() and self.bit(*e) is not None

    def signature(self):
        # Degree vector, single degree vector, and directed defect count.
        out = Counter(a for a,b in self.s)
        inc = Counter(b for a,b in self.s)
        assert out == inc
        for a,b in self.r:
            out[a] += 1
            out[b] += 1
        single = Counter(a for a,b in self.s)
        defects = sum(1 if p in self.single_pairs() else 2 for p in self.defects())
        return tuple(out[i] for i in range(len(self.A))), tuple(single[i] for i in range(len(self.A))), defects

    def validate(self):
        assert set(self.s) == set(self.s.values())
        assert all(e[1] == f[0] and e[0] != e[1] for e,f in self.s.items())
        sp = self.single_pairs()
        assert len(sp) == len(self.s) and not sp & self.r
        self.signature()

    def odd(self):
        return sum(len(t) % 2 for t in self.trails())

    def splice(self, e, f):
        assert e != f and e[1] == f[1]
        self.s[e], self.s[f] = self.s[f], self.s[e]

    def anchor(self, e, x):
        assert x in e
        return e if e[1] == x else self.p()[e]

    def nearest(self, F, x, forward):
        move = self.s if forward else self.p()
        e = F if forward else move[F]
        for _ in range(len(self.s)):
            if e[1] == x:
                return e
            e = move[e]
        raise AssertionError('no cut')

    def contact(self, e, F, x):
        self.splice(self.anchor(e,x), self.nearest(F,x,e[1] == x))

    def reverse(self, e):
        t = self.trail(e)
        for f in t:
            del self.s[f]
        rev = [f[::-1] for f in t[::-1]]
        self.s.update(zip(rev, rev[1:] + rev[:1]))
        return e[::-1]

    def pure_switch(self, e, f, beta):
        a,b = e; c,d = f
        assert len({a,b,c,d}) == 4
        g,h = (a,d),(c,b)
        assert self.bit(*g) == self.bit(*h) == beta
        p = self.p(); pe,pf = p[e],p[f]
        se,sf = self.s[e],self.s[f]
        assert pe not in (e,f) and pf not in (e,f)
        assert se not in (e,f) and sf not in (e,f)
        del self.s[e]; del self.s[f]
        self.s[pe],self.s[pf] = g,h
        self.s[g],self.s[h] = sf,se
        if beta:
            self.r.difference_update({pair(*g),pair(*h)})
            self.r.update({pair(*e),pair(*f)})
        return g,h

    def scan(self, e, forward, predicate):
        move = self.s if forward else self.p()
        f = e
        for _ in range(len(self.s)):
            if predicate(f):
                return f
            f = move[f]
        raise AssertionError('no scan target')


def check_same(src,dst,desc,kind):
    """Independent output-only inverse; no old trail lists are supplied."""
    out = dst.copy()
    if kind == 'cross-anchor2':
        # new mark, retained endpoint, lost endpoint, bit, U reversed
        g,keep,lost,beta,rev = desc
        assert lost in out.dirty()
        if keep == g[0]:
            h = out.scan(g,True,lambda q:q[1] == lost)
        else:
            h = g
            g = out.scan(h,False,lambda q:q[0] == lost)
        e,f = out.pure_switch(g,h,beta)
        if rev: out.reverse(f)
    elif kind == 'opposite-f-double':
        f,a,rev = desc
        assert out.double(f) and a in out.dirty()
        c,d = f
        beta = out.bit(c,d)
        g = (a,d)
        h = out.scan(g,False,lambda q:q[0] == c)
        assert h != g
        e,f2 = out.pure_switch(g,h,beta)
        assert f2 == f
        if rev: out.reverse(f2)
    elif kind == 'opposite-E-double':
        E,F,rev = desc
        assert out.double(E) and out.mark(F)
        a,b = E
        beta = out.bit(a,b)
        g = out.scan(F,False,lambda q:q[0] in E)
        h = out.scan(F,True,lambda q:q[1] in E)
        e,f = out.pure_switch(g,h,beta)
        assert e == E
        if rev: out.reverse(f)
    elif kind == 'three-cross':
        e,F,x,enters_y,rev = desc
        # Traversing away from the unchanged F first meets x via c.
        if enters_y:
            c = out.scan(F,False,lambda q:q[0] == x)
            y = c[1]
        else:
            c = out.scan(F,True,lambda q:q[1] == x)
            y = c[0]
        out.contact(c,F,y)
        assert (e[1] == x) == (c[1] == x)
        out.splice(out.anchor(e,x),out.anchor(c,x))
        if rev: out.reverse(c)
    else:
        raise AssertionError(kind)
    out.validate(); dst.validate()
    assert src.s == out.s and src.r == out.r
    assert src.signature() == dst.signature()
    assert src.odd() == dst.odd() + 2


def cases(src, counts):
    trails = src.trails()
    odd = [t for t in trails if len(t)%2]
    for T,U in combinations(odd,2):
        for T,U in ((T,U),(U,T)):
            mt = [e for e in T if src.mark(e)]
            mu = [f for f in U if src.mark(f)]
            vt = {e[0] for e in T}; vu = {f[0] for f in U}
            if any(set(e)&vu for e in mt) or any(set(f)&vt for f in mu):
                continue
            # Test the third-trail case independently of pure eligibility.
            for e in mt:
                for F in mu:
                    if src.A[e[0]] != src.A[F[0]]: continue
                    for x in e:
                        for c in src.s:
                            if x not in c or c in T or c in U: continue
                            y = c[1] if c[0] == x else c[0]
                            if y not in vu: continue
                            W = src.trail(c)
                            dst = src.copy()
                            rev = (e[1] == x) != (c[1] == x)
                            if rev: c = dst.reverse(c)
                            dst.splice(dst.anchor(e,x),dst.anchor(c,x))
                            dst.contact(c,F,y)
                            desc = (e,F,x,c[1]==y,rev)
                            check_same(src,dst,desc,'three-cross')
                            counts['third_odd' if len(W)%2 else 'third_even'] += 1
            # In the pure regime both directions from every marked endpoint
            # to the opposite trail must be pure.
            if any(src.bit(x,y) is None for e in mt for x in e for y in vu): continue
            if any(src.bit(x,y) is None for f in mu for x in f for y in vt): continue
            for E in mt:
                a,b=E
                for F in mu:
                    if src.A[a] != src.A[F[0]]: continue
                    c,d=F
                    X=[[src.bit(v,w) for w in F] for v in E]
                    if X[0][0] == X[1][1] or X[0][1] == X[1][0]: continue
                    baseline=src.A[a]
                    # E must have both endpoints dirty from a common F endpoint.
                    if not any(X[0][j]==X[1][j]==1-baseline for j in (0,1)): continue
                    for f0 in U:
                        for rev in (False,True):
                            dst=src.copy(); f=dst.reverse(f0) if rev else f0
                            FF=F[::-1] if rev else F
                            c,d=f
                            beta=dst.bit(a,d)
                            if beta is None or beta != dst.bit(c,b): continue
                            g,h=dst.pure_switch(E,f,beta)
                            if src.mark(f) and src.A[c] == baseline:
                                continue # old two-new-marks rule, not new
                            if not src.mark(f):
                                if dst.mark(g): desc=(g,a,b,beta,rev)
                                else: assert dst.mark(h); desc=(h,b,a,beta,rev)
                                check_same(src,dst,desc,'cross-anchor2')
                                counts['cross_anchor2']+=1
                            elif beta==baseline:
                                check_same(src,dst,(f,a,rev),'opposite-f-double')
                                counts['opposite_f_double']+=1
                            else:
                                check_same(src,dst,(E,FF,rev),'opposite-E-double')
                                counts['opposite_E_double']+=1


def random_state(rng, trial):
    n=rng.randrange(9,24)
    occupied=set(); trails=[]
    # Mix disjoint, intersecting and long trails. First four trials odd,
    # so the third-odd merge is exercised without odd total degree sum.
    lengths=[3,3,3,3] if trial%3==0 else [5,3,4,4] if trial%3==1 else [5,5,3,3,4]
    if trial%5==0 and n>=sum(lengths):
        vertices=list(range(n)); rng.shuffle(vertices)
        pos=0
        for k in lengths:
            v=vertices[pos:pos+k];pos+=k
            t=list(zip(v,v[1:]+v[:1]));trails.append(t);occupied.update(pair(*e) for e in t)
    else:
        for k in lengths:
            for _ in range(100):
                v=rng.sample(range(n),k)
                t=list(zip(v,v[1:]+v[:1])); p={pair(*e) for e in t}
                if not p&occupied:
                    trails.append(t);occupied.update(p);break
    if sum(len(t)%2 for t in trails)%2 or len(trails)<2:
        return None
    s={e:f for t in trails for e,f in zip(t,t[1:]+t[:1])}
    A=tuple(rng.randrange(2) for _ in range(n))
    # Some almost-pure, some maximally mixed bit regimes.
    r=set()
    for a,b in combinations(range(n),2):
        if (a,b) in occupied: continue
        p = (0.85 if A[a] else 0.15) if A[a]==A[b] and trial%2 else 0.5
        if rng.random()<p:r.add((a,b))
    st=State(s,r,A)
    # Randomly fuse two vertex-intersecting trails to exercise repeated cuts.
    if trial%7==0:
        for e,f in combinations(list(st.s),2):
            if e[1]==f[1] and f not in st.trail(e) and len(st.trail(e))%2 != len(st.trail(f))%2:
                st.splice(e,f);break
    st.validate();return st


def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--trials',type=int,default=2000);p.add_argument('--seed',type=int,default=131204)
    args=p.parse_args(); rng=random.Random(args.seed); counts=Counter();states=0
    for trial in range(args.trials):
        st=random_state(rng,trial)
        if st is not None:
            cases(st,counts);states+=1
    assert all(counts[k]>0 for k in ('cross_anchor2','opposite_f_double','opposite_E_double','third_odd','third_even')),counts
    print(f'PASS {states} states, {sum(counts.values())} exact new inverse replays; seed {args.seed}')
    print(dict(sorted(counts.items())))

if __name__=='__main__':main()
