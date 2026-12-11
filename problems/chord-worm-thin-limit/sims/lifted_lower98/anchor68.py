#!/usr/bin/env python3
"""Robust mixed-area anchor polygon cuts. Any counterclockwise convex
subpolygon of the selected hull can serve as an anchor. Insert an arbitrary
single witness on each directed edge and bound the whole signed walk by area.
"""
from triangle_vertical68 import *

# Add the eight exact symmetric trapezoid witnesses used by the profile
# width argument. For h=j/20, the ramps have length 2h^2 and the plateau
# height is h, so the exact Dirichlet energy is h^2/(2h^2)+h^2/(2h^2)=1.
# Every horizontal/vertical orientation is retained in the branch tree.
from fractions import Fraction as _F28

def _orient_trapezoid28(g):
    return sorted({
        tuple(sorted(((_F28(1)-x if reverse else x, sign*y) for x,y in g)))
        for sign in (-1,1) for reverse in (False,True)
    })

_base_graph_data28 = graph_data

def graph_data():
    anchor, base = _base_graph_data28()
    out = list(base)
    seen = {orientation[0] for orientation in out}
    for j in range(2,10):
        h = _F28(j,20)
        a = 2*h*h
        g = ((_F28(0),_F28(0)), (a,h), (_F28(1)-a,h), (_F28(1),_F28(0)))
        energy = sum((y1-y0)**2/(x1-x0) for (x0,y0),(x1,y1) in zip(g,g[1:]))
        assert energy == 1
        orientations = _orient_trapezoid28(g)
        if orientations[0] not in seen:
            out.append(orientations)
            seen.add(orientations[0])
    return anchor, out


class AnchorBoxLP(BoxLP):
    def robust_convex(self,P):
        n=len(P)
        if n<3 or len(set(P))!=n:return False
        return all(self.triangle_range(a,b,c)[0]>0 for a,b in zip(P,P[1:]+P[:1]) for c in P if c!=a and c!=b)
    def anchor_cut(self,P,R):
        assert len(P)==len(R)>=3 and self.robust_convex(P)
        return sum((self.cross(a,p)+self.cross(p,b) for a,b,p in zip(P,P[1:]+P[:1],R)),Lin())-self.A
    def add_cut(self,cut):
        k,P,R=cut
        if k!='a':return super().add_cut(cut)
        P=tuple(P);R=tuple(R);key=k,P,R
        if key in self.seen:return False
        assert all(type(i) is int and 0<=i<len(self.V) for i in P+R)
        self.row(self.anchor_cut(P,R));self.seen.add(key);self.cuts.append([k,list(P),list(R)]);return True
    def separate_anchor(self,x):
        import numpy as np
        from scipy.spatial import ConvexHull
        X,Y,C,A=self.numerical(x);n=len(C);vv=C[:,:,None]+C[None,:,:];E=vv.max(axis=1);W=vv.argmax(axis=1)
        try:H=list(map(int,ConvexHull(np.c_[X,Y]).vertices))
        except Exception:return 0
        # First use the actual hull, deleting anchors of uncertain turns;
        # removed vertices may still be chosen as edge witnesses. Try several
        # deterministic deletion rules, all exact validity checks are rational.
        def score(P):return sum(E[a,b] for a,b in zip(P,P[1:]+P[:1]))
        def canon(P):k=P.index(min(P));return tuple(P[k:]+P[:k])
        def bad(P):
            v=[]
            for i,(a,b) in enumerate(zip(P,P[1:]+P[:1])):
                for c in P:
                    if c!=a and c!=b and self.triangle_range(a,b,c)[0]<=0:v.append((a,b,c))
            return v
        candidates=[]
        for rule in range(5):
            P=H[:]
            while len(P)>=3:
                B=bad(P)
                if not B:
                    # Locally improve by inserting a robust new anchor.
                    for _ in range(5):
                        best=(score(P),None)
                        for k in range(len(P)):
                            a,b=P[k],P[(k+1)%len(P)]
                            for v in H:
                                if v in P:continue
                                q=score(P)+E[a,v]+E[v,b]-E[a,b]
                                if q<=best[0]+1e-10:continue
                                Q=P[:k+1]+[v]+P[k+1:]
                                if self.robust_convex(tuple(Q)):best=(q,Q)
                        if best[1] is None:break
                        P=best[1]
                    Q=canon(P);R=tuple(int(W[a,b]) for a,b in zip(Q,Q[1:]+Q[:1]));k=('a',Q,R)
                    v=score(P)-A
                    if v>1e-8 and k not in self.seen:candidates.append((v,k))
                    break
                cnt={v:sum(v in t for t in B) for v in P};poss=[v for v in P if cnt[v]]
                def key(v):
                    k=P.index(v);a=P[k-1];b=P[(k+1)%len(P)];loss=E[a,v]+E[v,b]-E[a,b];c=cnt[v]
                    if rule==0:return loss/c
                    if rule==1:return -c+loss
                    if rule==2:return loss
                    if rule==3:return loss/(c*c)
                    return loss/(c**.5)
                P.remove(min(poss,key=key))
        z=0
        for v,k in sorted(candidates,reverse=True):
            if self.add_cut(k):z+=1
        return z
    def separate(self,x,triangle=True,paths=True,nadd=12):
        a=self.separate_anchor(x) if triangle else 0
        # Use the cheaper global mixed-area anchors first; sector and path
        # separation remains available if these do not cut the current LP.
        if a:return a
        return super().separate(x,triangle,paths,nadd)
