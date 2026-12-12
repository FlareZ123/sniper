#!/usr/bin/env python3
"""Finite diagnostics for the repair-polymer resource bound.

Enumerates saturated literal words by inverse minimum deletion (the A27
method), recomputes their marker triples, flags and canonical repair, and
checks the new heavy-path witness bound on every positive polymer occurrence.
The asymptotic theorem does not depend on these finite tests.
"""
from collections import Counter
from math import prod
import sys

F, M, L = range(3)


def endpoints(w):
    first, last = {}, {}
    for i, a in enumerate(w):
        first.setdefault(a, i)
        last[a] = i
    return first, last


def minimum_insert(words):
    out = set()
    for w in words:
        f, l = endpoints(w)
        for i in range(1, len(w)):
            p = min(a for a in f if f[a] < i <= l[a])
            left = set()
            for lo in range(i, 0, -1):
                if lo < i:
                    a = w[lo]
                    if a == p or a in left:
                        break
                    left.add(a)
                both = set(left)
                for hi in range(i, len(w)):
                    if hi > i:
                        a = w[hi-1]
                        if a == p or a in both:
                            break
                        both.add(a)
                    v = w[:lo] + (0,) + w[lo:i] + (p,) + w[i:hi] + (0,) + w[hi:]
                    out.add(tuple(a+1 for a in v))
    return out


def triples(w):
    f, l = endpoints(w)
    q = []
    for a in f:
        seen = set()
        for b in w[f[a]+1:l[a]]:
            if b > a:
                assert b not in seen
                seen.add(b)
    for i, b in enumerate(w):
        if i == f[b]:
            q.append((b,F))
        elif i == l[b]:
            q.append((b,L))
        else:
            a = max((a for a in f if a < b and f[a] < i < l[a]), key=l.get)
            q.append((a,M))
    assert len(set(q)) == len(q) == 3*len(f)-1
    return tuple(q)


def repair(v):
    k = max(a for a, _ in v)
    original = {x:i for i,x in enumerate(v)}
    E = tuple((b,z) for b in range(1,k) for z in (F,L)
              if any(original[a,F] < original[b,z] < original[a,L]
                     for a in range(1,b)))
    w = list(v)
    for b in range(k-1, 0, -1):
        q = {x:i for i,x in enumerate(w)}
        lo, hi = q[b,F], q[b,L]
        while True:
            prev = lo, hi
            for a in range(1,b):
                fa, la = q[a,F],q[a,L]
                if fa < hi and lo < la:
                    lo,hi = min(lo,fa),max(hi,la)
            if (lo,hi) == prev:
                break
        x,y = w[lo],w[hi]
        if x != (b,F):
            w.remove((b,F)); w.insert(w.index(x),(b,F))
        if y != (b,L):
            w.remove((b,L)); w.insert(w.index(y)+1,(b,L))
    q = {x:i for i,x in enumerate(w)}
    children = [[] for _ in range(k+1)]
    for a in range(1,k):
        b = next(b for b in range(a+1,k+1)
                 if q[b,F] < q[a,F] < q[a,L] < q[b,L])
        children[b].append(a)
    for ch in children:
        ch.sort(key=lambda a:q[a,F])
    for a in range(1,k):
        for b in range(a+1,k+1):
            assert q[a,L] < q[b,F] or q[b,L] < q[a,F] or q[b,F] < q[a,F] < q[a,L] < q[b,L]
    return tuple(tuple(ch) for ch in children), E


def data(T):
    k = len(T)-1
    sub = [set() for _ in T]
    for a in range(1,k+1):
        sub[a] = {a}.union(*(sub[b] for b in T[a]))
    s = list(map(len,sub))
    target = {(a,z):T[a][0 if z==F else -1] for a in range(1,k)
              if T[a] for z in (F,L)}
    d = {e:min(s[b],s[e[0]]-s[b]) for e,b in target.items()}
    G = prod(3*s[a]-2 for a in range(1,k))
    return sub,s,target,d,G


def components(E, target):
    adj = {}
    for a,z in E:
        b = target[a,z]
        adj.setdefault(a,set()).add(b)
        adj.setdefault(b,set()).add(a)
    remaining = set(adj)
    while remaining:
        C = {max(remaining)}
        todo = list(C)
        while todo:
            a = todo.pop()
            for b in adj[a]-C:
                C.add(b);todo.append(b)
        remaining -= C
        yield tuple(e for e in E if e[0] in C)


def core_check(v,E,info):
    sub,s,target,d,_ = info
    q = {x:i for i,x in enumerate(v)}
    checked = 0
    for P in components(E,target):
        R = sum(d[e] for e in P)
        sources = {a for a,_ in P}
        top = max(sources)
        path = [top]
        while True:
            a = path[-1]
            heavy = {target[e] for e in P if e[0]==a and 2*s[target[e]]>s[a]}
            assert len(heavy) <= 1
            if not heavy:break
            path.append(heavy.pop())
        u = path[-1]
        for a in sources-set(path):
            assert s[a] <= R
        for e in P:
            if e[0] == u:
                assert s[target[e]] <= R
        for a in path[:-1]:
            outside = sum(b in sub[a] and not(q[u,F] <= i <= q[u,L])
                          for i,(b,z) in enumerate(v))
            assert outside <= 3*R,(v,E,P,path,a,u,R,outside)
            inside = [z for b,z in P if b==a and q[u,F] < q[a,z] < q[u,L]]
            assert len(inside)<=1
            if inside:
                assert not(q[u,F] < q[a,M] < q[u,L])
            checked += 1
    return checked


def main(N=6):
    words={(1,1)}
    totwords=totpatterns=totcore=tottail=0
    for k in range(1,N+1):
        counts=Counter();cache={};cores=0
        for w in words:
            v=triples(w);T,E=repair(v)
            if T not in cache:cache[T]=data(T)
            cores += core_check(v,E,cache[T]);counts[T,E]+=1
        patterns=tail=0
        for T,info in cache.items():
            _,_,_,d,G=info
            assert counts[T,()]==G
            for x in range(1,k+1):
                assert x*sum(y>=x for y in d.values()) <= 6*k
                tail+=1
        for (T,E),count in counts.items():
            if E:
                _,_,target,d,G=cache[T]
                if len(list(components(E,target)))==1:
                    R=sum(d[e] for e in E)
                    assert count <= G*(35*R)**len(E)
                    patterns+=1
        print(k,'words',len(words),'trees',len(cache),'positive polymers',patterns,
              'core-path checks',cores,'tail checks',tail,flush=True)
        totwords+=len(words);totpatterns+=patterns;totcore+=cores;tottail+=tail
        if k<N:words=minimum_insert(words)
    print('PASS',totwords,'words;',totpatterns,'positive polymers;',totcore,
          'core-path checks;',tottail,'tail checks',flush=True)

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 6)
