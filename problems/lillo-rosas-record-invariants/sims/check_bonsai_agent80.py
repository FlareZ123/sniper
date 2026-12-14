"""Exact diagnostics for Lillo--Rosas 6.9 subclass separation (Agent80).
No external dependencies. A tree is a tuple of its child trees.
The beta-integral computation enumerates rooted connected subtrees by
(size, number of excluded boundary children), not label permutations.
"""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import permutations
from math import factorial

@lru_cache(None)
def clusters(tree):
    p = Counter({(1, 0): 1})
    for child in tree:
        q = Counter({(0, 1): 1})
        q.update(clusters(child))
        z = Counter()
        for (m, b), c in p.items():
            for (s, a), e in q.items():
                z[m+s, b+a] += c*e
        p = z
    return p

@lru_cache(None)
def expected(tree, depth=1):
    ans = Counter()
    for (m,b), c in clusters(tree).items():
        ans[m] += Fraction(c*factorial(depth+m-2)*factorial(b),
                           factorial(depth+m+b-1))
    for child in tree:
        ans.update(expected(child, depth+1))
    return ans

def parts(n, least=1):
    if n == 0:
        yield ()
    else:
        for k in range(least, n+1):
            for p in parts(n-k,k):
                yield (k,)+p

@lru_cache(None)
def path(n):
    return () if n == 1 else (path(n-1),)

def height2(p):
    return tuple(((),)*(b-1) for b in p)

def spider(p):
    return tuple(path(b) for b in p)

def signature(tree,n):
    e=expected(tree)
    assert sum(m*x for m,x in e.items()) == n
    return tuple(e[m] for m in range(1,n+1))

def brute(tree):
    parents=[]
    def visit(t,p):
        v=len(parents); parents.append(p)
        for child in t: visit(child,v)
    visit(tree,-1)
    n=len(parents); out=Counter()
    for labels in permutations(range(n)):
        rec=[]; tops=[]
        for v,p in enumerate(parents):
            if p==-1 or labels[v]>tops[p]:
                rec.append(v); tops.append(labels[v])
            else:
                rec.append(rec[p]); tops.append(tops[p])
        out.update(Counter(rec).values())
    return Counter({m:Fraction(c,factorial(n)) for m,c in out.items()})

if __name__ == '__main__':
    import sys
    limit=int(sys.argv[1]) if len(sys.argv)>1 else 18
    totals=[0,0]; brute_count=0
    for n in range(1,limit+1):
        seen=[{},{}]
        for p in parts(n-1):
            for i,make in enumerate((height2,spider)):
                tree=make(p); sig=signature(tree,n)
                assert sig not in seen[i], (n,i,p,seen[i].get(sig))
                seen[i][sig]=p;totals[i]+=1
                if n<=7:
                    assert expected(tree)==brute(tree),(n,i,p)
                    brute_count+=1
    print(f'PASS height-two={totals[0]} spiders={totals[1]} brute checks={brute_count} through n={limit}')
