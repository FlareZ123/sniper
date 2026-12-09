#!/usr/bin/env python3
"""Exact finite certificate for overlapping interval cycles and literal diagnostics.
No third-party packages. Ranks are 0-based; products compose rightmost first.
"""
from collections import deque
from functools import lru_cache
from itertools import combinations, permutations, product

def interval(n, lo, hi):
    p = list(range(n))
    for j in range(lo, hi):
        p[j] = j+1
    p[hi] = lo
    return tuple(p)

def mul(p, q):
    return tuple(p[j] for j in q)

def inv(p):
    q = [0]*len(p)
    for i, j in enumerate(p):
        q[j] = i
    return tuple(q)

def conjugate(g, p):
    return mul(mul(g,p),inv(g))

def comm(p, q):
    return mul(mul(mul(p,q),inv(p)),inv(q))

def support(p):
    return frozenset(i for i,j in enumerate(p) if i != j)

def orbit(p, gs):
    seen = {p}
    todo = deque([p])
    while todo:
        v = todo.popleft()
        for g in gs:
            w = conjugate(g,v)
            if w not in seen:
                seen.add(w)
                todo.append(w)
    return seen

def closure(gs, n):
    e = tuple(range(n))
    seen = {e}
    todo = deque([e])
    while todo:
        v = todo.popleft()
        for g in gs:
            w = mul(g,v)
            if w not in seen:
                seen.add(w)
                todo.append(w)
    return seen

def alternating_certificate(n, gs):
    seeds = list(gs)+[comm(a,b) for a,b in combinations(gs,2)]
    triple = next((p for p in seeds if len(support(p))==3), None)
    if triple is None:
        for p in seeds:
            if len(support(p)) != 4:
                continue
            for q in sorted(orbit(p,gs)):
                v = comm(p,q)
                if len(support(v))==3:
                    triple = v
                    break
            if triple is not None:
                break
    if triple is None:
        return False
    # Every conjugate is a 3-cycle in the generated group.
    triples = [support(p) for p in orbit(triple,gs)]
    seen = {0}
    while True:
        old = len(seen)
        for t in triples:
            if seen & t:
                seen |= t
        if len(seen)==old:
            return len(seen)==n

EX = {
    (4,4,2):(0,1,2,5,4,3),
    (4,5,3):(0,1,2,5,3,4),
    (5,4,3):(0,1,2,3,4,5),
}

def mob(a,b,c,d,x):
    if x==5:
        return 5 if c==0 else a*pow(c,-1,5)%5
    den = (c*x+d)%5
    return 5 if den==0 else (a*x+b)*pow(den,-1,5)%5

PGL = frozenset(tuple(mob(a,b,c,d,x) for x in range(6))
    for a,b,c,d in product(range(5), repeat=4) if (a*d-b*c)%5)

def finite_certificate():
    assert len(PGL)==120
    good = bad = 0
    for a in range(2,8):
        for b in range(2,8):
            for t in range(1,min(a,b)):
                n = a+b-t
                gs = (interval(n,0,a-1), interval(n,a-t,n-1))
                if (a,b,t) in EX:
                    f = EX[a,b,t]
                    H = closure(gs,n)
                    assert len(H)==120
                    assert frozenset(conjugate(f,g) for g in H)==PGL
                    bad += 1
                else:
                    assert alternating_certificate(n,gs), (a,b,t)
                    good += 1
    assert (good,bad)==(88,3)
    assert alternating_certificate(8,tuple(interval(8,i,i+3) for i in (0,2,4)))
    return good,bad

def components(n, intervals):
    groups = []
    for lo,hi in sorted(set(intervals)):
        if not groups or lo>groups[-1][1]:
            groups.append([lo,hi,[(lo,hi)]])
        else:
            groups[-1][1] = max(groups[-1][1],hi)
            groups[-1][2].append((lo,hi))
    return groups

def even(p):
    seen = set()
    c = 0
    for i in range(len(p)):
        if i not in seen:
            c += 1
            j = i
            while j not in seen:
                seen.add(j)
                j = p[j]
    return (len(p)-c)%2==0

def factor_kind(lo,hi,ints):
    if len(ints)==1:
        return "C",None
    if len(ints)==2:
        (a,b),(c,d)=ints
        if a<c<=b<d:
            key=(b-a+1,d-c+1,b-c+1)
            if key in EX:
                return "P",EX[key]
    return ("A" if all((b-a)%2==0 for a,b in ints) else "S"),None

def predicted(p, intervals):
    n = len(p)
    covered = set()
    for lo,hi,ints in components(n,intervals):
        covered.update(range(lo,hi+1))
        if not all(lo<=p[j]<=hi for j in range(lo,hi+1)):
            return False
        q = tuple(p[j]-lo for j in range(lo,hi+1))
        kind,f = factor_kind(lo,hi,ints)
        if kind=="A" and not even(q):
            return False
        if kind=="C" and any(q[j]!=(q[0]+j)%len(q) for j in range(len(q))):
            return False
        if kind=="P" and conjugate(f,q) not in PGL:
            return False
    return all(p[j]==j for j in range(n) if j not in covered)

def standardize(w):
    rank={x:j for j,x in enumerate(sorted(w))}
    return tuple(rank[x] for x in w)

@lru_cache(maxsize=4096)
def literal_group(n,gs):
    return closure(gs,n)

def diagnostic(maxn=7):
    count=0
    totals=[]
    for n in range(2,maxn+1):
        diff=0
        for w in permutations(range(n)):
            S={standardize(w[:j]+w[j+1:]) for j in range(n)}
            p=standardize(w[:-1])
            gs=tuple(sorted({mul(q,inv(p)) for q in S}))
            H=literal_group(n-1,gs)
            ints=tuple((min(a,b),max(a,b)-1)
                for a,b in zip(w,w[1:]) if abs(a-b)>1)
            ok=predicted(p,ints)
            assert ok==(p in H), (w,p,ints)
            diff+=not ok
            count+=1
        totals.append((n,diff))
        literal_group.cache_clear()
    return count,totals

if __name__=="__main__":
    print("PAIR CERTIFICATE",finite_certificate(),"TRIPLE PASS")
    print("LITERAL DIAGNOSTIC",diagnostic())
