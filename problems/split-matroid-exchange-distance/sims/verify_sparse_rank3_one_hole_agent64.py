#!/usr/bin/env python3
"""Exact local four-row certificate for the one-hole sparse-paving lemma.
Usage: python verify_sparse_rank3_one_hole_agent64.py
All search is finite and uses integer bit masks; no external libraries.
"""
from itertools import combinations, combinations_with_replacement, permutations
from collections import Counter
from functools import lru_cache

E=1<<9
S=0b0000000111
T=0b0000111000

@lru_cache(None)
def bits(m):
    return tuple(1<<j for j in range(10) if m>>j&1)

def canonical(r):
    return (r[0],)+tuple(sorted(r[1:]))

@lru_cache(None)
def neighbors(r):
    d=3-(r[0]&T).bit_count()
    out=set()
    for i,j in combinations(range(4),2):
        a,b=r[i],r[j]
        for x in bits(a&~b):
            for y in bits(b&~a):
                c=a^x^y; f=b^x^y
                if i==0 and 3-(c&T).bit_count()>d:
                    continue
                q=list(r); q[i]=c; q[j]=f
                q=canonical(q)
                if q!=r:
                    out.add(q)
    return tuple(sorted(out,key=lambda q:(3-(q[0]&T).bit_count(),q)))

@lru_cache(None)
def goal_rows(source):
    c=Counter(x for row in source for x in bits(row&~E))
    c.subtract(bits(T))
    residual=tuple(sorted(c.elements()))
    assert len(residual)==6 and min(c.values())>=0
    def pairs(xs):
        if not xs:
            yield ()
            return
        x=xs[0]
        for j in range(1,len(xs)):
            if xs[j]!=x:
                for rest in pairs(xs[1:j]+xs[j+1:]):
                    yield tuple(sorted((E|x|xs[j],)+rest))
    return tuple(sorted(set(pairs(residual))))

def find_path(start,F):
    failed=set()
    def dfs(r,b):
        d=3-(r[0]&T).bit_count()
        if d==0:
            return [r]
        if d>b or (r,b) in failed:
            return None
        for q in neighbors(r):
            if 3-(q[0]&T).bit_count()>b-1 or any(x in F for x in q):
                continue
            a=dfs(q,b-1)
            if a is not None:
                return [r]+a
        failed.add((r,b))
        return None
    return dfs(start,4)

def profiles():
    P=sorted(sum(1<<i for i in p) for p in combinations(range(9),2))
    ext=tuple(range(6,9))
    pms=[]
    for pp in permutations(ext):
        pms.append(dict(zip(ext,pp)))
    for rows in combinations_with_replacement(P,3):
        uni=rows[0]|rows[1]|rows[2]
        if uni&T!=T:
            continue
        # All six special labels are fixed by their names; outside names are interchangeable.
        def rename(m,pm):
            return (m&63)|sum(1<<pm[i] for i in ext if m>>i&1)
        if rows!=min(tuple(sorted(rename(m,pm) for m in rows)) for pm in pms):
            continue
        yield (S,)+tuple(m|E for m in rows)

def verify_one(start):
    known=set(start)|{T}; goals=goal_rows(start); visited=set(); nodes=0; vac=0
    def branch(F):
        nonlocal nodes,vac
        if F in visited:
            return
        visited.add(F); nodes+=1
        if not any(not any(x in F for x in q) for q in goals):
            vac+=1
            return
        path=find_path(start,F)
        if path is None:
            raise AssertionError(('COUNTEREXAMPLE', start, tuple(sorted(F)),tuple(q for q in goals if not any(x in F for x in q))))
        assert path[0]==start and path[-1][0]==T and len(path)<=5
        assert all(y in neighbors(x) for x,y in zip(path,path[1:]))
        assert all(not any(t in F for t in r) for r in path)
        for t in sorted(set(x for r in path for x in r)-known-F):
            if all((t&f).bit_count()<2 for f in F):
                branch(F|{t})
    branch(frozenset())
    return nodes,vac

def main():
    cnt=nodes=vac=0
    for p in profiles():
        n,v=verify_one(p)
        cnt+=1;nodes+=n;vac+=v
        if cnt%100==0: print('profiles',cnt,'nodes',nodes,'vacuous',vac,flush=True)
    print('PASS profiles',cnt,'nodes',nodes,'vacuous',vac,flush=True)

if __name__=='__main__': main()
