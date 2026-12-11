#!/usr/bin/env python3
"""Literal independent checks for A118's exact single-block deck fibers.
No external solver. Tests finite instances, not the general analytic proof.
"""
from itertools import product, combinations
from collections import Counter
from math import comb


def multiset_words(counts):
    counts = list(counts)
    n = sum(counts)
    w = []
    def go():
        if len(w) == n:
            yield tuple(w)
            return
        for a in range(len(counts)):
            if counts[a]:
                counts[a] -= 1
                w.append(a)
                yield from go()
                w.pop()
                counts[a] += 1
    yield from go()


def positive_r(k, t, n):
    yield from (r for r in product(range(1, t + 1), repeat=k) if sum(r) == n-t)


def adjacent_words(k, t, r):
    # The adjacent b-blocks have union size b+1=t+2. The actual words
    # have a single token on a legal heavy letter, with all other counts r.
    for a in range(k):
        if r[a] < 2:
            continue
        rem = list(r)
        rem[a] -= 2
        for w in multiset_words(rem):
            yield (a,) * (t+2) + w


def local_rigidity():
    ncases = nwords = ndecisions = 0
    for k,t in [(3,2),(4,2),(3,3),(3,4),(4,3)]:
        for n in range(t*k+1, t*(k+1)+1):
            for r in positive_r(k,t,n):
                # Alphabet-renaming representative. Still test every nonconstant
                # Boolean value assignment on its distinct heavy letters.
                if tuple(sorted(r)) != r:
                    continue
                words = list(adjacent_words(k,t,r))
                assert words and all(len(w)==n for w in words)
                masks = [[0] * k for _ in range(n)]
                for i,w in enumerate(words):
                    for p,a in enumerate(w):
                        masks[p][a] |= 1 << i
                for vals in product(range(2),repeat=k):
                    if len(set(vals))==1:
                        continue
                    observed = [sum(masks[p][a] for a in range(k) if vals[a]) for p in range(n)]
                    for p,q in product(range(n),repeat=2):
                        equal = observed[p] == observed[q]
                        expected = p==q or (p<t+2 and q<t+2)
                        assert equal == expected, (k,t,n,r,vals,p,q)
                        ndecisions += 1
                    ncases += 1
                nwords += len(words)
    print('Local rigidity: exact binary value tests:', ncases, 'cases;', nwords, 'literal words;', ndecisions, 'mark-pair decisions PASS',flush=True)


def deg_graphs(v):
    # Generate every graph with degrees 1 or v-1, pruning partial
    # assignments by the remaining incident edges. No assumed graph shape.
    edges=list(combinations(range(v),2))
    deg=[0]*v; left=[v-1]*v
    def go(i, mask):
        if i==len(edges):
            yield mask
            return
        a,b=edges[i]; left[a]-=1;left[b]-=1
        for e in (0,1):
            deg[a]+=e;deg[b]+=e
            if all(any(deg[x] <= target <= deg[x]+left[x] for target in (1,v-1)) for x in (a,b)):
                yield from go(i+1,mask+(e<<i))
            deg[a]-=e;deg[b]-=e
        left[a]+=1;left[b]+=1
    for mask in go(0,0):
        yield frozenset(edge for i,edge in enumerate(edges) if mask>>i&1)


def degree_check():
    for v in (4,5,6,7,9):
        gs=list(deg_graphs(v))
        for g in gs:
            d=[sum(a in e for e in g) for a in range(v)]
            assert all(x in (1,v-1) for x in d)
            if v%2:
                assert len(g) in (v-1,comb(v,2))
        if v%2:
            assert len(gs)==v+1
        print('degree graph v',v,'count',len(gs),flush=True)


def exception(t):
    # k=2, n=t+4, t=2 or 3. Only the r=(2,2) one-token class is
    # nonconstant; f gives 1 at heavy letter 1 (weight t+2).
    # Other classes are constant zero. Missing edges obey parity.
    n=t+4; b=t+1
    pts=frozenset(range(n)); edges=list(combinations(range(n),2)); index={e:i for i,e in enumerate(edges)}
    tris=list(combinations(range(n),3)); triangles=[sum(1<<index[e] for e in combinations(tr,2)) for tr in tris]
    valid=[bits for bits in range(1<<len(edges)) if all((bits&tri).bit_count()%2==0 for tri in triangles)]
    assert len(valid)==2**(n-1)
    expected=set()
    for L in product(range(2),repeat=n-1):
        lab=(0,)+L
        expected.add(sum((lab[a]^lab[b])<<i for i,(a,b) in enumerate(edges)))
    assert set(valid)==expected
    def f(w): return int(sum(w)==n-2)
    def g(w, missing):
        c=sum(w)
        if c not in (2,n-2):
            return 0
        light=tuple(i for i,x in enumerate(w) if x==int(c==2))
        assert len(light)==2
        return int((c==n-2) ^ bool(missing>>index[light]&1))
    words=list(product(range(2),repeat=n)); reps=list(product(range(2),repeat=n-t))
    functions=set(); nchecks=0
    for mask in valid:
        functions.add(tuple(g(w,mask) for w in words))
        for I0 in combinations(range(n),b):
            I=frozenset(I0);free=tuple(sorted(pts-I));
            # complement triangle has either 0 or 2 missing edges. The
            # unique vertex incident to both is the outside mark.
            missing_edges=[e for e in combinations(free,2) if mask>>index[e]&1]
            if not missing_edges:
                mark=0 # identified class
            else:
                assert len(missing_edges)==2
                q,=set(missing_edges[0])&set(missing_edges[1]);mark=1+free.index(q)
            for z in reps:
                w=[z[0]]*n
                for i,p in enumerate(free,1): w[p]=z[i]
                # actual canonical card f with distinguished quotient variable mark
                wt=tuple(z)+(z[mark],)*t
                assert g(w,mask)==f(wt),(I0,mask,z,mark,w,wt)
                nchecks+=1
    assert len(functions)==2**(n-1)
    assert tuple(f(w) for w in words) in functions
    print('Exceptional parity t',t,'n',n,':',1<<len(edges),'edge sets searched,',len(functions),'cut fibers,',nchecks,'literal minor evaluations PASS',flush=True)

if __name__=='__main__':
    local_rigidity(); degree_check(); exception(2); exception(3)
