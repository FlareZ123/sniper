#!/usr/bin/env python3
"""Independent exact diagnostics for Agent13's Class 10 hook formula."""
import itertools
import math
from collections import Counter

S = {(2,1,3), (2,3,1), (3,2,1)}

def pat(a):
    return tuple(sorted(a).index(x)+1 for x in a)

def predicted(n):
    out = Counter()
    for k in range(n//2+1):
        ell = n-k
        for ones in itertools.combinations(range(ell), k):
            b = tuple(int(i in ones) for i in range(ell))
            runs = []
            i = 0
            while i < ell:
                if not b[i]:
                    i += 1
                    continue
                j = i+1
                while j < ell and b[j]:
                    j += 1
                runs.append((max(0,i-1), j-i))
                i = j
            den = math.prod(math.factorial(s) for _,s in runs)
            den *= math.prod(i+1+sum(s for h,s in runs if h<=i)
                             for i in range(ell))
            assert math.factorial(n) % den == 0
            out[b] = math.factorial(n)//den
    return out

def actual(n):
    out = Counter()
    for p in itertools.permutations(range(1,n+1)):
        if all(pat(p[i:i+3]) in S for i in range(n-2)):
            peaks = {i+1 for i in range(n-1) if p[i]<p[i+1]}
            code = tuple(int(i+1 in peaks) for i in range(n) if i not in peaks)
            out[code] += 1
    return out

def rigid_count(word):
    L=len(word)
    adj=[set() for _ in word]
    for i,w in enumerate(word):
        for a,b in itertools.combinations(range(3),2):
            u,v=((i+a)%L,(i+b)%L) if w[a]<w[b] else ((i+b)%L,(i+a)%L)
            adj[u].add(v)
    rigid=0
    for v in range(L):
        seen=set()
        todo=list(adj[v])
        while todo:
            u=todo.pop()
            if u not in seen:
                seen.add(u)
                todo.extend(adj[u]-seen)
        rigid += v in seen
    return rigid

if __name__ == "__main__":
    total=0
    for n in range(1,10):
        a,b=actual(n),predicted(n)
        assert a==b,(n,a-b,b-a)
        total+=len(a)
        print(n,len(a),sum(a.values()))
    for r in range(1,100):
        for t in range(1,5):
            w=[(2,1,3),(2,3,1)]*r+[(3,2,1)]*t
            assert len(w)-rigid_count(w)==r
        w=[(2,1,3),(2,3,1)]*r
        assert rigid_count(w)==len(w)
    print("PASS", total, "ascent words and", 99*5, "periodic cases")
