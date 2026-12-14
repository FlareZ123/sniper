#!/usr/bin/env python3
"""Exact necessary tail-length bounds for a supplied integral weighting.

No graph realization is inferred. This is a fixed-witness diagnostic, using
suffix separators, the longest-P blue window, and incident-blue lower bounds.
"""
from collections import Counter
from functools import lru_cache
import sys
sys.path.insert(0,__file__.rsplit('/',1)[0]+'/finite')
import model8 as m

def tail_bounds(blueword,values,F,k=9):
    R=m.edges(tuple(range(8)));B=m.edges(tuple(blueword));M=Counter(R+B)
    es=tuple(sorted(M));W=dict(zip(es,values));assert len(values)==len(es)
    assert all(type(w)==int for w in values)
    fc=('R',tuple(F));F=tuple(F)
    assert F in R
    assert all(W[e]>=1 for e in es if e!=F or M[e]==2)
    copies=[('R',e) for e in R]+[('B',e) for e in B]
    c=sum(W[e] for e in R);assert c==sum(W[e] for e in B)
    @lru_cache(None)
    def longest(deleted,a,b):
        cc=M.copy()
        for color,e in deleted:cc[e]-=1
        av=tuple(e for e in es if cc[e])
        return max(sum(W[e] for e in p) for p in m.paths(av,a,b))
    lower=[max(W[g]-1 for g in B if a in g) for a in F]
    upper=[None,None];proof=[]
    for iteration in range(20):
        changed=False
        for side,a in enumerate(F):
            for j in range(k):
                if upper[side] is not None and j>=upper[side]:continue
                sites=[v for v in range(8) if longest((fc,),a,v)<=c-j-2]
                windows=[]
                for cp in copies:
                    g=cp[1]
                    if g==F or W[g]<=1:continue
                    de=tuple(sorted((fc,cp)))
                    lo=max(1,W[g]-c+j+2+longest(de,a,g[1]))
                    hi=min(W[g]-1,c-j-2-longest(de,a,g[0]))
                    if cp[0]=='B' and upper[side] is not None:
                        d=upper[side]-j-1
                        lo=max(lo,W[g]-d);hi=min(hi,d)
                    if lo<=hi:windows.append((cp,lo,hi))
                opposite=max(0,W[F]-j-2)
                if upper[1-side] is not None:opposite=min(opposite,upper[1-side])
                cost=j+len(sites)+sum(hi-lo+1 for _,lo,hi in windows)+opposite
                if cost<k:
                    proof.append({'side':side,'bound':j,'previous':upper[:],'cost':cost,'sites':sites,'windows':windows,'opposite_prefix_bound':opposite})
                    upper[side]=j;changed=True
                    if upper[side]<lower[side]:
                        return {'F':F,'c':c,'lower':lower,'upper':upper,'rejected':True,'proof':proof}
        if not changed:break
    rejected=all(x is not None for x in upper) and sum(upper)<W[F]
    return {'F':F,'c':c,'lower':lower,'upper':upper,'rejected':rejected,'proof':proof}

if __name__=='__main__':
    import json
    for h in (1,2,3,4,5,10):
        values=(h+5,h+5,h+5,1,2,2,2,1,1,1,1)
        for F in ((0,1),(2,3),(3,4),(0,7)):
            r=tail_bounds((0,1,2,3,6,7,4,5),values,F)
            print(json.dumps({'h':h,**r}))
    for F,values in (
        ((0,1),(6,4,2,5,3,2,2,1,2,2,4,4,5)),
        ((4,5),(4,1,2,3,2,2,2,4,2,2,1,3,4)),
    ):
        r=tail_bounds((0,1,6,7,5,3,4,2),values,F)
        assert r['rejected']
        print(json.dumps({'final_order_witness':True,**r}))
