"""Exact clique-expression URM DP and independent induced-set oracle.

Term: ('v',i), ('u',a,b), ('r',i,j,a), ('e',i,j,a), labels 0..k-1.
A score counts chosen join operations. Only small diagnostic cases are run.
"""
from functools import lru_cache
from random import Random
import argparse

EMPTY, NEUTRAL, ENTRY, EXIT = -1, 0, 1, 2


def replace(seq, i, v):
    return seq[:i] + (v,) + seq[i+1:]


def solve(term, k):
    # Summary = (capped entry counts, unsatisfied exit profiles, pending colors).
    # A profile (i,j) means exit label i and sole entry-neighbor label j;
    # j=-1 means no entry neighbor. Satisfied exits never need storing.
    zeros = (0,) * k
    blank = (EMPTY,) * k
    peak = 0

    def put(tab, mask, summaries, score):
        nonlocal peak
        assert summaries  # the all-neutral coloring always survives legality
        state = (mask, frozenset(summaries))
        tab[state] = max(score, tab.get(state, -1))
        peak = max(peak, len(tab))

    def merge(s, t):
        a, b, p = s
        c, d, q = t
        return (tuple(min(2, x+y) for x,y in zip(a,c)), b | d,
                tuple(x if x != EMPTY else y for x,y in zip(p,q)))

    def relabel(s, i, j):
        a, b, p = s
        def f(z): return j if z == i else z
        return (replace(replace(a, j, min(2, a[i]+a[j])), i, 0),
                frozenset((f(x), f(y)) for x,y in b),
                replace(replace(p, j, p[i] if p[i] != EMPTY else p[j]), i, EMPTY))

    def join(s, i, j, use):
        a, b, p = s
        if use:
            if (p[i], p[j]) not in ((NEUTRAL,NEUTRAL),(ENTRY,EXIT),(EXIT,ENTRY)):
                return None
            p = replace(replace(p,i,EMPTY),j,EMPTY)
        nxt = set()
        for x,y in b:
            z = j if x == i else i if x == j else -1
            if z == -1 or a[z] == 0:
                nxt.add((x,y))
            elif a[z] == 1 and (y == -1 or y == z):
                nxt.add((x,z))
            # Otherwise at least two distinct entry neighbors: drop profile.
        return a, frozenset(nxt), p

    def go(t):
        kind = t[0]
        tab = {}
        if kind == 'v':
            i = t[1]
            put(tab, 0, {(zeros, frozenset(), blank)}, 0)
            put(tab, 1 << i, {
                (zeros, frozenset(), replace(blank,i,NEUTRAL)),
                (replace(zeros,i,1), frozenset(), replace(blank,i,ENTRY)),
                (zeros, frozenset({(i,-1)}), replace(blank,i,EXIT))}, 0)
        elif kind == 'u':
            l, r = go(t[1]), go(t[2])
            for (m,A), w in l.items():
                for (n,B), z in r.items():
                    if not m & n:
                        put(tab, m|n, {merge(s,t) for s in A for t in B}, w+z)
        elif kind == 'r':
            i,j,child = t[1:]
            if i == j: return go(child)
            for (m,A),w in go(child).items():
                if m & (1<<i) and m & (1<<j): continue
                n = ((m & ~(1<<i)) | (1<<j)) if m & (1<<i) else m
                put(tab,n,{relabel(s,i,j) for s in A},w)
        elif kind == 'e':
            i,j,child = t[1:]
            assert i != j
            for (m,A),w in go(child).items():
                put(tab,m,{join(s,i,j,False) for s in A},w)
                bits = (1<<i)|(1<<j)
                if m & bits == bits:
                    put(tab,m & ~bits,{q for s in A if (q:=join(s,i,j,True)) is not None},w+1)
        else:
            raise ValueError(t)
        return tab

    # Nonempty entry coloring and no unsatisfied exit witnesses a cycle.
    ans = max(w for (m,A),w in go(term).items()
              if m == 0 and not any(any(a) and not b for a,b,p in A))
    return ans, peak


def graph(term):
    labels, adj = [], []
    def go(t):
        kind=t[0]
        if kind=='v':
            v=len(labels); labels.append(t[1]); adj.append(0); return [v]
        if kind=='u': return go(t[1])+go(t[2])
        i,j,child=t[1:]; vs=go(child)
        if kind=='r':
            for v in vs:
                if labels[v]==i: labels[v]=j
        elif kind=='e':
            for v in vs:
                if labels[v]==i:
                    for w in vs:
                        if labels[w]==j:
                            adj[v]|=1<<w; adj[w]|=1<<v
        else: raise ValueError(t)
        return vs
    go(term)
    return adj


def oracle(adj):
    @lru_cache(None)
    def pm(mask):
        if not mask: return 1
        v=(mask & -mask).bit_length()-1
        rest=mask ^ (1<<v)
        candidates=rest & adj[v]
        total=0
        while candidates:
            b=candidates & -candidates; candidates^=b
            total+=pm(rest^b)
            if total>=2: return 2
        return total
    return max(mask.bit_count()//2 for mask in range(1<<len(adj))
               if mask.bit_count()%2==0 and pm(mask)==1)


def random_term(n,k,rng):
    if n==1: return ('v',rng.randrange(k))
    split=rng.randrange(1,n)
    term=('u',random_term(split,k,rng),random_term(n-split,k,rng))
    for _ in range(rng.randrange(1,5)):
        i,j=rng.sample(range(k),2)
        op='e' if rng.random()<0.72 else 'r'
        term=(op,i,j,term)
        if op=='e' and rng.random()<0.25: term=(op,i,j,term) # repeated join
    return term


def distinct_label_term(n, edges):
    t=('v',0)
    for v in range(1,n): t=('u',t,('v',v))
    for i,j in edges: t=('e',i,j,t)
    return t


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--random',type=int,default=200)
    ap.add_argument('--exhaustive-n',type=int,default=4); args=ap.parse_args()
    rng=Random(261205); checked=peak=0
    def test(t,k):
        nonlocal checked,peak
        actual,s=solve(t,k); expected=oracle(graph(t))
        assert actual==expected,(t,actual,expected)
        checked+=1; peak=max(peak,s)
    for n in range(1,args.exhaustive_n+1):
        pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
        for mask in range(1<<len(pairs)):
            test(distinct_label_term(n,[e for i,e in enumerate(pairs) if mask>>i&1]),n)
    for _ in range(args.random):
        k=rng.randrange(2,5); n=rng.randrange(2,9)
        test(random_term(n,k,rng),k)
    print(f'PASS {checked} expression/oracle comparisons; peak {peak} DP states; seed 261205')

if __name__=='__main__': main()
