"""Exact six-edge contradiction for the one-blue-cross-each pure3 case.

This is a finite necessary projection, not a bounded host search. Labels 0,8,9
are the three sites (0 unit); 1,...,7 are supported saturated vertices. The
two q8 rows have the same residual set G={0,...,7}. See agent55-q8-one-path.md.
"""
from itertools import permutations, combinations, product
from collections import Counter

G = tuple(range(8))
P = G[1:]
I, J = 8, 9
V = tuple(range(10))
FIRST = ((1,2,3),(0,1,2),(1,0,2),(1,2,0))

def residual(R0,h,a):
    return a in (R0 if h == 0 else G if h in (I,J) else ())

def candidate_flags(R0,edges):
    F = {}
    for a,b,z,w in edges:
        if len({a,b,z,w}) != 4:
            return None
        k = tuple(sorted((a,b)))
        vs = frozenset((z,w))
        if k in F and F[k] != vs:
            return None
        for h,l in ((a,b),(b,a)):
            if not residual(R0,h,l) and any(residual(R0,h,x) for x in vs):
                return None
        F[k] = vs
    return F

def obstruction(R0,F):
    for h in V:
        groups = []
        for (a,b),vs in F.items():
            if h not in (a,b):
                continue
            l = b if a == h else a
            if residual(R0,h,l):
                continue
            merged = set(vs)|{l}
            rest = []
            for group in groups:
                if group & merged:
                    merged |= group
                else:
                    rest.append(group)
            groups = rest+[merged]
        for group in groups:
            if len(group) > 5:
                return "size"
            for a,b in combinations(sorted(group),2):
                fa,fb = F.get(tuple(sorted((h,a)))),F.get(tuple(sorted((h,b))))
                if fa is not None and fb is not None and ((b in fa)==(a in fb)):
                    return "pair"
    return "pass"

def census():
    stats = Counter()
    table = Counter()
    for A,B,t,s in product(FIRST,permutations(G,3),range(3),range(3)):
        a,b,c = A
        d,e,f = B
        # type 0: unit red at inward endpoint; 1: unit blue inward;
        # type 2: unit blue outward. Cross tag always blue.
        x,u = (c,a) if t==2 else (a,c)
        y,v = (f,d) if s==2 else (d,f)
        if x==y or u==v or u==0 or v==0 or x not in B or y not in A:
            continue
        if (b!=f if x==d else b in B) or (e!=c if y==a else e in A):
            continue
        stats["path_types"] += 1
        for R0 in combinations(P,4):
            if u not in R0 or v not in R0:
                continue
            if any(residual(R0,l,m) or residual(R0,m,l)
                   for l,m in ((a,b),(b,c),(d,e),(e,f))):
                continue
            stats["path_row_types"] += 1
            base = [(a,b,I,c),(d,e,J,f),(J,x,I,b),(I,y,J,e)]
            if candidate_flags(R0,base) is None:
                continue
            z1s = [z for z in R0 if z!=u] if t==0 else [b]
            z2s = [z for z in R0 if z!=v] if s==0 else [e]
            for z1,z2 in product(z1s,z2s):
                if z1 not in R0 or z2 not in R0:
                    continue
                # Both unit external slots spent at the two q8 sites:
                # exactly one internal orientation of the low-source pair.
                if (z1==v)+(z2==u)!=1:
                    continue
                F=candidate_flags(R0,base+[(0,u,I,z1),(0,v,J,z2)])
                if F is None:
                    continue
                stats["six_edge_candidates"] += 1
                reason=obstruction(R0,F)
                stats[reason] += 1
                table[t,s,reason]+=1
    return stats,table

if __name__=="__main__":
    stats,table=census()
    print("counts",dict(sorted(stats.items())))
    for t,s in product(range(3),repeat=2):
        print(t,s,table[t,s,"size"],table[t,s,"pair"],table[t,s,"pass"])
    assert stats["path_types"]==112
    assert stats["path_row_types"]==400
    assert stats["six_edge_candidates"]==224
    assert stats["size"]==112 and stats["pair"]==112
    assert stats["pass"]==0
