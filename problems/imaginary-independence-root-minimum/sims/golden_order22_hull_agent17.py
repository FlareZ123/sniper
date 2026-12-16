#!/usr/bin/env python3
"""Strengthened marked-profile exclusion: exact local hulls in both orientations.

The original profile variables and integer branch rules are retained from
many_exception.py. Every new row is an exact support bound for enumerated
clique vectors. Floating point Qhull is used solely to propose normals.
"""
import inspect
from functools import lru_cache
from itertools import combinations
from math import gcd
from pathlib import Path
import sys, os, subprocess
import numpy as np
from scipy.spatial import ConvexHull, QhullError
import many_exception as M
import cert_branch as CB

B=M.B
C=B.C
lin=B.lin

# Keep the entire inherited system, exposing its exact profiles to add transpose
# cuts, and replacing only the old local-hull generator.
source=inspect.getsource(M.build)
old="local_hull(q,cap,t,e,s) if t<=4 else B.hull(m,cap,s,t,True)+B.hull(m,cap,s,t,False)"
assert source.count(old)==1 and source.count("return S,cc,cl,moments")==1
source=source.replace(old,"local_hull(q,cap,t,e,s)")
source=source.replace("return S,cc,cl,moments","return S,cc,cl,moments,profiles")
exec(compile(source,"many_exception_agent17_exposed.py","exec"),M.__dict__)

@lru_cache(None)
def points(t,e):
    path=Path(os.environ["AGENT17_HULL_POINTS"])/f"{t}-{e}.txt"
    p=np.loadtxt(path,dtype=np.int64,ndmin=2)
    assert p.shape[1]==8 and np.all(p>=0)
    assert np.all(p[:,0]<=7) and np.all(p[:,1]<=7+t)
    assert all(np.all(p[:,s]<=C(7+t,s)) for s in range(1,8))
    return p

def det(mat):
    if len(mat)==0:return 1
    return sum((-1)**i*mat[0][i]*det([row[:i]+row[i+1:] for row in mat[1:]]) for i in range(len(mat)))

def primitive(normal):
    g=gcd(*normal)
    return tuple(x//g for x in normal) if g else None

@lru_cache(None)
def projected(t,e,cap,coords):
    """Integer support bounds for a fixed coordinate projection.

    Return both signs of exact integer normals. Rank-deficient projections
    retain affine equations and lower-dimensional directions. Even a bad
    numerical hull proposal cannot invalidate any bound.
    """
    p0=points(t,e)
    p=np.unique(p0[p0[:,0]<=cap][:,coords],axis=0)
    d=len(coords)
    assert len(p)>0
    normals=set()
    for i in range(d):
        n=tuple(int(j==i) for j in range(d))
        normals.add(n);normals.add(tuple(-x for x in n))
    rank=np.linalg.matrix_rank(p-p[0])
    if len(p)>d and rank==d and d>=2:
        try:
            hull=ConvexHull(p.astype(float))
            for simplex in hull.simplices:
                a=list(map(int,p[simplex[0]]))
                mat=[[int(y)-x for x,y in zip(a,p[i])] for i in simplex[1:]]
                n=primitive(tuple((-1)**i*det([row[:i]+row[i+1:] for row in mat]) for i in range(d)))
                if n is not None:
                    normals.add(n);normals.add(tuple(-x for x in n))
        except QhullError:
            pass # No unproved cuts are added.
    elif rank==d-1 and d>=2:
        # Find d-1 independent differences (floating rank selects proposals,
        # exact support still checks every enumerated point).
        mat=[]
        for row in p[1:]:
            a=[int(x)-int(y) for x,y in zip(row,p[0])]
            if np.linalg.matrix_rank(np.asarray(mat+[a],dtype=float))>len(mat):
                mat.append(a)
                if len(mat)==d-1:break
        if len(mat)==d-1:
            n=primitive(tuple((-1)**i*det([row[:i]+row[i+1:] for row in mat]) for i in range(d)))
            if n is not None:
                normals.add(n);normals.add(tuple(-x for x in n))
    out=[]
    for n in sorted(normals):
        # This bound certifies that NumPy's signed int64 multiplication is exact.
        assert sum(abs(a)*int(p[:,i].max()) for i,a in enumerate(n)) < 2**62
        vals=p@np.array(n,dtype=np.int64);rhs=int(vals.max())
        assert np.all(vals<=rhs)
        out.append((*n,rhs))
    return tuple(out)

def local_hull(q,cap,t,e,s):
    assert q==7
    return projected(t,e,cap,(1,2,s))
M.local_hull=local_hull

def coordinate_sets(cap):
    # All pairs and triples, plus four-coordinate consecutive and
    # low-degree-anchored projections. These include the inherited triples.
    for d in (1,2,3):
        yield from combinations(range(1,cap+1),d)
    yield from sorted({(1,2,k,k+1) for k in range(3,cap)} |
                      {tuple(range(k,k+4)) for k in range(1,cap-2)})

def build(r,q,e):
    t=22-r-q
    assert (r,q,t) in [(10,7,5),(11,7,4)]
    S,cc,cl,moments,profiles=M.build(r,q,e)
    old=len(S.rows)
    cliques,orb,_=M.graph(t,e)
    groups=sorted(set(orb.values()))
    @lru_cache(None)
    def reverse(a,k):
        return lin(*[(1,profiles[b][2](a-b.bit_count(),k)) for b in groups if b in cliques])
    @lru_cache(None)
    def rm(a,s):
        return lin(*[(C(k,s),reverse(a,k)) for k in range(q+1)])
    def apply(moment,base,degree,cap,skip=False):
        for coords in coordinate_sets(cap):
            if skip and len(coords)==3 and coords[:2]==(1,2):continue
            for *normal,rhs in projected(t,e,cap,coords):
                S.add(lin(*[(w,moment(a,degree)) for a,w in zip(coords,normal)]),C(base,degree)*rhs)
    # Every K-common-neighbor induced graph is a Q-clique plus a subset of marks,
    # and has clique number at most min(q,r-j).
    for j in range(r):
        apply(moments,r,j,min(q,r-j),True)
    # Transpose: for s-subsets of Q, the other local graph is a K-clique plus
    # marks and has clique number <=r-s. For r-s<=7 the same exact point set
    # applies (its K part necessarily also has <=7 vertices).
    for s in range(max(0,r-7),q+1):
        apply(rm,q,s,r-s)
    # Also add reverse hereditary threshold inequalities and clique caps.
    # No assumption that the K+M exterior has clique number q is made.
    m=r+t
    @lru_cache(None)
    def rcl(a,k):
        return lin(*[(1,reverse(a,j)) for j in range(k,min(q,r-a)+1)])
    for k in range(q+1):
        cap=r-k
        z=M.turan(m,cap)
        for a in range(2,cap+1):
            if a>=len(z):continue
            S.add(lin((m,rcl(a,k)),(-z[a],rcl(1,k))))
            S.add(lin((a,rcl(a,k)),(-(m-a+1),rcl(a-1,k))))
            if a>=3:
                S.add(lin((1,rcl(a,k)),(-C(m-1,a-1),rcl(1,k))))
        for a in range(1,cap):
            S.rule(rcl(a,k),rcl(a+1,k),lambda v,a=a:M.kk(a,v),0,C(m,a))
    print("BUILD AGENT17",r,q,e,"vars",len(S.indices),"base",old,"added",len(S.rows)-old,"rules",len(S.rules),flush=True)
    return S,cc,cl,moments

if __name__=="__main__":
    CB.T=sys.modules[__name__]
    r,q,e,sec=map(int,sys.argv[1:5])
    ok=CB.run(r,q,e,sec,sys.argv[5],len(sys.argv)>6 and sys.argv[6]=="--verify")
    sys.exit(0 if ok else 2)
