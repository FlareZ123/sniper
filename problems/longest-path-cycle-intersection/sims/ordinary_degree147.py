#!/usr/bin/env python3
"""Exact pointwise degree bounds in the full positional track torso.

F tails are counted by finite coordinate windows with no assumed length cap.
Only ordinary source vertices are probed, for a specified integral weighting.
"""
from collections import Counter
from functools import lru_cache
import sys
sys.path.insert(0,__file__.rsplit('/',1)[0]+'/finite')
import model8 as m

def degree_bounds(blueword,values,F,k=9):
    R=m.edges(tuple(range(8)));B=m.edges(tuple(blueword));M=Counter(R+B)
    es=tuple(sorted(M));W=dict(zip(es,values));assert len(values)==len(es)
    F=tuple(F);fc=('R',F);copies=[('R',e) for e in R]+[('B',e) for e in B]
    c=sum(W[e] for e in R);assert c==sum(W[e] for e in B)
    assert F in R and all(type(w)==int for w in values)
    assert all(W[e]>=1 for e in es if e!=F or M[e]==2)
    @lru_cache(None)
    def longest(deleted,a,b):
        cc=M.copy()
        for color,e in deleted:cc[e]-=1
        av=tuple(e for e in es if cc[e])
        return max(sum(W[e] for e in p) for p in m.paths(av,a,b))
    def count(lo,hi):return max(0,hi-lo+1)
    results=[]
    for cp in copies:
        e=cp[1]
        if cp==fc or W[e]<=1:continue
        a,b=e;we=W[e]
        for z in range(1,we):
            sites=[v for v in range(8) if z+longest((cp,),a,v)<=c-1 and we-z+longest((cp,),b,v)<=c-1]
            windows=[];total=we-2+len(sites)
            for other in copies:
                g=other[1]
                if g==e or (other!=fc and W[g]<=1):continue
                u,v=g;wg=W[g];de=tuple(sorted((cp,other)))
                lo=max(z+wg+longest(de,a,v)-c+1,we-z+wg+longest(de,b,v)-c+1)
                hi=min(c-1-z-longest(de,a,u),c-1-we+z-longest(de,b,u))
                if other==fc:
                    aa=(max(1,lo),hi);bb=(lo,min(wg-1,hi))
                    n=count(*aa)+count(*bb)
                    if n:windows.append((other,'two_tails',aa,bb,n))
                else:
                    ll=max(1,lo);hh=min(wg-1,hi);n=count(ll,hh)
                    if n:windows.append((other,ll,hh,n))
                total+=n
            if total<k:
                results.append({'source':cp,'coordinate':z,'degree_bound':total,'same_track':we-2,'sites':sites,'windows':windows})
    return {'F':F,'c':c,'violations':results}

if __name__=='__main__':
    import json
    path=sys.argv[1] if len(sys.argv)>1 else __file__.rsplit('/',1)[0]+'/finite/final_orbit_samples147.json'
    obj=json.load(open(path))
    for case in obj['unresolved']:
        w=case['witness']
        values=[round(x) for x in w['x']] if 'x' in w else [int(x) for x in w['weights']]
        r=degree_bounds(obj['word'],values,case['F'])
        print(json.dumps(r))
