#!/usr/bin/env python3
"""Exact position-specific forbidden-word compiler for ordered binary CSPs.
A forbidden pair is (i,c,j,d), i<j.  All computations are deterministic.
Direct compilation costs output size; the second compiler enumerates only
minimal conflicting intervals, with polynomial delay in accumulated output.
"""
from collections import defaultdict
from itertools import product
import random


class DFA:
    def __init__(self, m, q, patterns):
        self.m, self.q = m, q
        self.active = [{()} for _ in range(m+1)]
        self.finish = [set() for _ in range(m+1)]
        self.delta = []
        for i, w in patterns:
            assert w and 0 <= i < i+len(w) <= m
            self.finish[i+len(w)].add(w)
            for k in range(1,len(w)):
                self.active[i+k].add(w[:k])
        for t in range(m):
            dt = {}
            for s in self.active[t]:
                for c in range(q):
                    p = s+(c,)
                    if any(p[i:] in self.finish[t+1] for i in range(len(p))):
                        dt[s,c] = None
                    else:
                        dt[s,c] = next(p[i:] for i in range(len(p)+1)
                                       if p[i:] in self.active[t+1])
            self.delta.append(dt)

    @property
    def width(self):
        return max(map(len,self.active))

    def accepts(self, w):
        assert len(w)==self.m
        s=()
        for t,c in enumerate(w):
            s=self.delta[t][s,c]
            if s is None:
                return False
        return True

    def aggregate(self, weights, zero, one, add, mul, lists=None):
        """Sum of ordered products in any explicitly represented semiring."""
        if lists is None:
            lists=[range(self.q)]*self.m
        dp={():one}
        for t in range(self.m):
            nxt={}
            for s,v in dp.items():
                for c in lists[t]:
                    u=self.delta[t][s,c]
                    if u is not None:
                        nxt[u]=add(nxt.get(u,zero),mul(v,weights[t][c]))
            dp=nxt
        return sum_with(dp.values(),zero,add)

    def interval_words(self, i, lists):
        """Enumerate all words on [i,i+len(lists)) avoiding shorter patterns.
        Start at empty prefix: no occurrence can begin before i.
        Backward feasibility makes enumeration polynomial-delay.
        """
        n=len(lists)
        live=[set() for _ in range(n+1)]
        live[n]=self.active[i+n]
        for k in range(n-1,-1,-1):
            live[k]={s for s in self.active[i+k]
                     if any(self.delta[i+k][s,c] in live[k+1] for c in lists[k])}
        if () not in live[0]:
            return
        # An explicit stack avoids recursion limits on long words.
        stack=[(0,(),())]
        while stack:
            k,s,w=stack.pop()
            if k==n:
                yield w
                continue
            for c in reversed(tuple(lists[k])):
                u=self.delta[i+k][s,c]
                if u in live[k+1]:
                    stack.append((k+1,u,w+(c,)))


def sum_with(values,zero,add):
    z=zero
    for v in values:
        z=add(z,v)
    return z


def middle_lists(q,bad,i,c,j,d,lists):
    return [tuple(a for a in lists[k] if (i,c,k,a) not in bad and (k,a,j,d) not in bad)
            for k in range(i+1,j)]


def direct_patterns(m,q,bad,lists=None):
    if lists is None:
        lists=[range(q)]*m
    for i,c,j,d in sorted(bad):
        if c not in lists[i] or d not in lists[j]:
            continue
        for mid in product(*middle_lists(q,bad,i,c,j,d,lists)):
            yield i,(c,)+mid+(d,)


def minimal_patterns(m,q,bad,lists=None):
    """Enumerate precisely those intervals with one bad endpoint pair
    and no shorter conflict.  Build a DFA for all already-completed spans.
    """
    if lists is None:
        lists=[range(q)]*m
    by_gap=defaultdict(list)
    for i,c,j,d in sorted(bad):
        if c in lists[i] and d in lists[j]:
            by_gap[j-i].append((i,c,j,d))
    patterns=[]
    for gap,pairs in sorted(by_gap.items()):
        dfa=DFA(m,q,patterns)
        new=[]
        for i,c,j,d in pairs:
            sub=[(c,)]+middle_lists(q,bad,i,c,j,d,lists)+[(d,)]
            new.extend((i,w) for w in dfa.interval_words(i,sub))
        patterns.extend(new)
    return patterns


def literal_ok(w,bad,start=0):
    return not any(start<=i<j<start+len(w) and w[i-start]==c and w[j-start]==d
                   for i,c,j,d in bad)


def matadd(a,b):
    return tuple(x+y for x,y in zip(a,b))


def matmul(a,b):
    return (a[0]*b[0]+a[1]*b[2],a[0]*b[1]+a[1]*b[3],
            a[2]*b[0]+a[3]*b[2],a[2]*b[1]+a[3]*b[3])


ZERO,ONE=(0,0,0,0),(1,0,0,1)


def interval_stems(m,rng):
    bad=set()
    for _ in range(rng.randrange(1,2*m+1)):
        a,b=sorted(rng.sample(range(m),2))
        c,d=rng.sample(range(3),2)
        for i in range(a,b+1):
            for j in range(i+1,b+1):
                bad.update(((i,c,j,d),(i,d,j,c)))
    return bad


def planted_tw(m,rng):
    f=[rng.randrange(3) for _ in range(m)]
    bad={(i,c,j,d) for i in range(m) for j in range(i+1,m)
         for c,d in product(range(3),repeat=2)
         if (c!=f[i] or d!=f[j]) and rng.randrange(25)==0}
    for gap in range(m-1,0,-1):
        for i,c,j,d in tuple(bad):
            if j-i!=gap:
                continue
            for k in range(i+1,j):
                if not any((i,c,k,x) in bad and (k,y,j,d) in bad and x!=y
                           for x,y in product(range(3),repeat=2)):
                    pairs=[(x,y) for x,y in product(range(3),repeat=2)
                           if x!=y and (c!=f[i] or x!=f[k]) and (d!=f[j] or y!=f[k])]
                    x,y=rng.choice(pairs)
                    bad.update(((i,c,k,x),(k,y,j,d)))
    assert literal_ok(f,bad)
    return bad


def check_instance(m,q,bad,rng,tw=False):
    lists=[tuple(c for c in range(q) if rng.randrange(7)) for _ in range(m)]
    direct=list(direct_patterns(m,q,bad,lists))
    if tw:
        assert len(direct)<=len(bad)
        for i,c,j,d in bad:
            for k in range(i+1,j):
                assert any(x!=y and (i,c,k,x) in bad and (k,y,j,d) in bad
                           for x,y in product(range(q),repeat=2))
    minimal=minimal_patterns(m,q,bad,lists)
    brute_min={(i,w) for i,w in direct if not any(
        i<=a<b<i+len(w) and b-a<len(w)-1 and w[a-i]==c and w[b-i]==d
        for a,c,b,d in bad)}
    assert set(minimal)==brute_min and len(minimal)==len(brute_min)
    da,db=DFA(m,q,direct),DFA(m,q,minimal)
    assert da.width<=len(direct)+1 and db.width<=len(minimal)+1
    count=0
    weights=[[tuple(rng.randrange(4) for _ in range(4)) for _ in range(q)] for _ in range(m)]
    matrix=ZERO
    for w in product(*lists):
        ok=literal_ok(w,bad)
        assert da.accepts(w)==db.accepts(w)==ok
        count+=ok
        if ok:
            a=ONE
            for t,c in enumerate(w):
                a=matmul(a,weights[t][c])
            matrix=matadd(matrix,a)
    for dfa in (da,db):
        assert dfa.aggregate([[1]*q]*m,0,1,int.__add__,int.__mul__,lists)==count
        assert dfa.aggregate(weights,ZERO,ONE,matadd,matmul,lists)==matrix
    return len(direct),len(minimal),count


def main():
    rng=random.Random(784042)
    totals=defaultdict(int)
    for m in range(2,9):
        for t in range(80):
            bad=interval_stems(m,rng) if t%2 else planted_tw(m,rng)
            a,b,c=check_instance(m,3,bad,rng,tw=True)
            totals['TW instances']+=1
            totals['direct patterns']+=a
            totals['minimal patterns']+=b
            totals['accepted words']+=c
        for t in range(40):
            q=rng.choice((2,3,4)) if m<=6 else rng.choice((2,3))
            bad={(i,c,j,d) for i in range(m) for j in range(i+1,m)
                 for c,d in product(range(q),repeat=2) if rng.randrange(13)==0}
            a,b,c=check_instance(m,q,bad,rng)
            totals['arbitrary CSP instances']+=1
            totals['direct patterns']+=a
            totals['minimal patterns']+=b
            totals['accepted words']+=c
    # Dense overlapping intervals of every width, no bounded independence or
    # selected-cut-width assumption: all three full colors, one binary stem per
    # length-w consecutive interval, palette {0,1}.  Both parameters diverge.
    m,w=120,20
    bad={(i,c,j,d) for i in range(m) for j in range(i+1,min(m,i+w))
         for c,d in ((0,1),(1,0))}
    pats=list(direct_patterns(m,3,bad))
    dfa=DFA(m,3,pats)
    # Independent cooldown recurrence: track last non-2 color and its age.
    dp={(2,w):1}
    for _ in range(m):
        nxt=defaultdict(int)
        for (c,a),v in dp.items():
            nxt[c,min(w,a+1)]+=v # append color 2
            for d in (0,1):
                if c==2 or c==d or a+1>=w:
                    nxt[d,0]+=v
        dp=nxt
    expected=sum(dp.values())
    assert dfa.aggregate([[1]*3]*m,0,1,int.__add__,int.__mul__)==expected
    print(dict(totals))
    print('dense interval family:',m,w,len(pats),dfa.width,expected)
    print('PASS: literal-language, minimal-pattern, scalar and ordered-matrix comparisons')

if __name__=='__main__':
    main()
