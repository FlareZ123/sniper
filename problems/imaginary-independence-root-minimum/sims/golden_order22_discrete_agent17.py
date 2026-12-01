#!/usr/bin/env python3
"""Discrete aggregate local clique-vector envelopes.

For a fixed j-subset of the K clique, its exterior common-neighbor graph
is a clique of at most q vertices plus an induced subset of the fixed
mark graph.  The exact enumerator produces every such clique vector.
The aggregate over L=binom(r,j) choices is a sum of L local vectors.
Integer max-plus convolution gives exact two-coordinate envelopes of
that Minkowski sum, a necessary condition stronger than a convex hull.

At j=0 the local graph has exactly q+t vertices, so filter the enumerated
vectors to that exact order.  Apply the same construction in the transpose
orientation whenever r-s<=q=7, because the K common-neighbor clique then
has at most seven vertices.  A finite domain gap is excluded by an upper
bound -1 on a nonnegative clique count.  No numerical hull is used in
these additional rules.
"""
from functools import lru_cache
from itertools import permutations
import sys
import numpy as np
import golden_order22_overlap_agent17 as O
import cert_branch as CB

H=O.H;M=O.M;B=O.B;C=B.C;lin=B.lin

@lru_cache(None)
def envelope(t,e,cap,full,L,a,b,sign):
    points=H.points(t,e)
    points=points[points[:,0]<=cap]
    if full:points=points[points[:,1]==7+t]
    assert len(points)>0 and L>=1
    vals={}
    for x,y in np.unique(points[:,[a,b]],axis=0):
        x=int(x);y=sign*int(y)
        vals[x]=max(vals.get(x,-10**9),y)
    mn=min(vals);mx=max(vals)
    neg=-10**9
    dp=np.array([0],dtype=np.int64)
    for _ in range(L):
        new=np.full(len(dp)+mx-mn,neg,dtype=np.int64)
        for x,y in sorted(vals.items()):
            v=new[x-mn:x-mn+len(dp)]
            np.maximum(v,dp+y,out=v)
        dp=new
    # Values from an unreachable predecessor remain below neg/2,
    # even after L additions (L<=55 and every count<=binom(12,7)).
    gap=-1 if sign==1 else -L*int(points[:,b].max())-1
    out=tuple(int(x) if x>neg//2 else gap for x in dp)
    lo=L*mn;hi=L*mx
    assert len(out)==hi-lo+1
    return lo,hi,out

def build(r,q,e):
    t=22-r-q
    S,cc,cl,moments,profiles=O.build(r,q,e)
    old=len(S.rules);oldrows=len(S.rows)
    cliques,orb,_=M.graph(t,e)
    groups=sorted(set(orb.values()))
    @lru_cache(None)
    def reverse(a,k):
        return lin(*[(1,profiles[b][2](a-b.bit_count(),k))
                     for b in groups if b in cliques])
    @lru_cache(None)
    def rm(a,s):
        return lin(*[(C(k,s),reverse(a,k)) for k in range(q+1)])
    def apply(moment,degree,cap,L,full=False):
        if cap<2 or L>55:return
        coords=range(2,cap+1) if full else range(1,cap+1)
        if L==1:
            pairs=list(permutations(coords,2))
        else:
            pairs=[(a,b) for a in (1,2) for b in range(1,cap+1) if a!=b]
        for a,b in pairs:
            u=moment(a,degree);v=moment(b,degree)
            for sign in (1,-1):
                lo,hi,values=envelope(t,e,cap,full,L,a,b,sign)
                S.rule(u,lin((sign,v)),lambda x,lo=lo,v=values:v[x-lo],lo,hi)
    for j in range(r):
        apply(moments,j,min(q,r-j),C(r,j),j==0)
    for s in range(max(0,r-q),q+1):
        apply(rm,s,r-s,C(q,s))
    print("BUILD DISCRETE",r,q,e,"added rules",len(S.rules)-old,
          "added rows",len(S.rows)-oldrows,flush=True)
    return S,cc,cl,moments

if __name__=="__main__":
    CB.T=sys.modules[__name__]
    r,q,e,sec=map(int,sys.argv[1:5])
    ok=CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=="--verify")
    sys.exit(0 if ok else 2)
