#!/usr/bin/env python3
"""Exact unequal-threshold and convex overlap cuts for marked clique profiles.

Use the exact local clique-vector triple hulls from the existing Agent17
enumerator, but avoid the very large all-coordinate projection family.
Every added inequality is pointwise on a fixed chosen clique subset, then
summed and averaged over automorphisms of the marked graph.
"""
from functools import lru_cache
from itertools import combinations
from collections import Counter
from math import lcm
import sys
import golden_order22_hull_agent17 as H
import cert_branch as CB

M=H.M
B=M.B
lin=B.lin

def build(r,q,e):
    t=22-r-q
    assert (r,q,t) in [(10,7,5),(11,7,4)]
    S,cc,cl,moments,profiles=M.build(r,q,e)
    initial=len(S.rows)
    _,orb,omega=M.graph(t,e)
    sizes=Counter(orb.values())
    pairs=set()
    for a,b in combinations(range(1<<t),2):
        i=a&b
        if i==a or i==b:continue
        pairs.add((*sorted((orb[a],orb[b])),orb[i],orb[a|b]))
    seen=set()
    for f,P,Q in [(3,r,q),(4,q,r)]:
        @lru_cache(None)
        def cap(a,s):
            w=omega[a]
            if f==3 and s+w>q:return -1
            return min(P,r-s)-w
        @lru_cache(None)
        def event(a,s,k):
            return profiles[a][f](s,k) if 0<=k<=cap(a,s) else {}
        def add(terms,s):
            L=lcm(*(sizes[a] for _,a,_ in terms))
            row=lin(*[(coef*L//sizes[a],event(a,s,k)) for coef,a,k in terms])
            if not row:return
            key=tuple(sorted(row.items()))
            if key not in seen:
                seen.add(key);S.add(row)
        for a,b,i,u in sorted(pairs):
            for s in range(Q+1):
                ca,cb,ci,cu=(cap(z,s) for z in (a,b,i,u))
                if ca<0 or cb<0:continue
                for ka in range(ca+1):
                    for kb in range(cb+1):
                        if a==b and ka>kb:continue
                        if ka==kb==0:continue
                        # Both events force h_U >= h_A+h_B-h_I.
                        k=max(0,ka+kb-ci)
                        basic=[(1,a,ka),(1,b,kb),(-1,i,min(ka,kb))]
                        add(basic+[(-1,u,k)],s)
                        # Split on h_I <= h.  If h_I>h, charge one
                        # extra incidence of I at threshold h+1.
                        # Extremal splits limit size; every included cut is exact.
                        for h in sorted({max(ka,kb),ci-1}):
                            if max(ka,kb)<=h<ci:
                                z=max(0,ka+kb-h)
                                if z>k:
                                    add(basic+[(-1,i,h+1),(-1,u,z)],s)
                # Convex weak-majorization: g(x)=(x-h)_+.
                # If only one mark event is present, the I term dominates it;
                # if both are present, h_I>=max(h_A,h_B) and
                # h_I+h_U>=h_A+h_B.
                for h in range(max(ca,cb)):
                    terms=[]
                    for coef,z,c in [(1,a,ca),(1,b,cb),(-1,i,ci),(-1,u,cu)]:
                        terms.extend((coef,z,k) for k in range(h+1,c+1))
                    if terms:add(terms,s)
        cap.cache_clear();event.cache_clear()
    print("BUILD OVERLAP",r,q,e,"vars",len(S.indices),
          "base",initial,"added",len(S.rows)-initial,"rules",len(S.rules),flush=True)
    return S,cc,cl,moments,profiles

if __name__=="__main__":
    CB.T=sys.modules[__name__]
    r,q,e,sec=map(int,sys.argv[1:5])
    ok=CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=="--verify")
    sys.exit(0 if ok else 2)
