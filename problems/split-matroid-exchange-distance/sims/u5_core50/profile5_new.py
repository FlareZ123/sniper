"""Exact necessary integer profiles for fully-wrong bi-no-cheap rank-three max-two cores.
All inequalities documented in blocker-boundary-capacity-agent50.md.
No external solver. Both endpoints unordered in output; overlap enumerated exactly.
"""
from itertools import product
from collections import Counter, defaultdict
from dataclasses import dataclass


def partitions(u, m=3):
    if u == 0:
        yield ()
    else:
        for p in range(min(m, u), 0, -1):
            for tail in partitions(u-p, p):
                yield (p,) + tail


@dataclass(frozen=True, order=True)
class P:
    pat: tuple
    o: int
    j: int
    N: int
    d: int
    t: int
    w: int
    b: int
    e: int
    m: int

    @property
    def h(self):
        return self.N-self.o

    @property
    def v(self):
        return self.h-2*self.d

    @property
    def s(self):
        return len(self.pat)


def profiles(U):
    res = set()
    for pat in partitions(U):
        s = len(pat)
        for bits in product(range(2), repeat=s):
            o = sum(bits)
            j = sum(p*b for p,b in zip(pat,bits))
            Hs = [p for p,b in zip(pat,bits) if not b]
            for N in range(U%2, 3*U-1, 2):
                if N < s or N > min(U+4*o-2*j, 4*s-U, s+3*o-j):
                    continue
                h = N-o
                for d in range(h//2+1):
                    for t in range((h-2*d)//2+1):
                        w = h-2*d-2*t
                        v = 2*t+w
                        if 2*d > h-sum(p>=2 for p in Hs) or w < sum(p==3 for p in Hs):
                            continue
                        for b in range(min(v//2,w)+1):
                            m = h+v+w-U+j-2*b
                            e2 = 3*o-j-m
                            if m < 0 or e2 < 2*b or e2%2 or N-s > m:
                                continue
                            e = e2//2
                            res.add(P(pat,o,j,N,d,t,w,b,e,m))
    return sorted(res)


def pair_profiles(x,y,U):
    if 2*x.b > y.o or 2*y.b > x.o or x.b > y.d or y.b > x.d:
        return
    if y.o > sum(min(p,3-p) for p in x.pat) or x.o > sum(min(p,3-p) for p in y.pat):
        return
    separated = x.s==y.s==U
    q = max(0,x.o+y.o-U-x.v-y.v) if separated else 0
    if q > min(x.e-x.b,y.e-y.b):
        return
    for L in range(min(x.o,y.o,x.j+y.j-x.o-y.o)+1):
        if 2*x.d+y.b > y.e+x.o-L or 2*y.d+x.b > x.e+y.o-L:
            continue
        if 2*x.d+q > 3*y.o-y.j or 2*y.d+q > 3*x.o-x.j:
            continue
        nmax = min(x.N+y.N-(x.o+y.o-L),
                   y.N+x.h-x.w, x.N+y.h-y.w,
                   x.N+y.N-x.o-2*y.o+2*L+2*y.e+x.w,
                   x.N+y.N-y.o-2*x.o+2*L+2*x.e+y.w)
        nmax -= (nmax-U)%2
        for n in range(max(x.N,y.N),nmax+1,2):
            yield (L,n)


def census(U):
    ps = profiles(U)
    counts = Counter()
    bypat = defaultdict(Counter)
    rows = defaultdict(list)
    for i,x in enumerate(ps):
        for y in ps[i:]:
            for L,n in pair_profiles(x,y,U):
                counts[n] += 1
                bypat[tuple(sorted((x.pat,y.pat)))][n] += 1
                rows[n].append((x,y,L))
    print('U',U,'endpoint profiles',len(ps),'joint profiles by n',sorted(counts.items()))
    for pats,ct in sorted(bypat.items()):
        print('partitions',pats,'counts',sorted(ct.items()))
    if counts:
        n = max(counts)
        print('largest n',n,'profiles',len(rows[n]))
        for x,y,L in rows[n]:
            print(x,y,'overlap',L)
    return counts,rows


if __name__ == '__main__':
    import sys
    U = int(sys.argv[1]) if len(sys.argv)>1 else 5
    counts,_ = census(U)
    if U==5:
        assert max(counts)<=9, counts
