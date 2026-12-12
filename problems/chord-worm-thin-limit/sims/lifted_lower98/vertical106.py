#!/usr/bin/env python3
"""A106 versioned vertical solver: joint central-probe slope polytopes."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import argparse,hashlib
import coupled_vertical116 as base
import joint_slope106 as J
import vertical_tree68 as driver

VERSION='A106-joint-slope-v1'
old_cap=base.width_cap
old_interval=base.interval
Old=base.CoupledBoxLP
TENT=((F(0),F(0)),(F(1,2),F(1,2)),(F(1),F(0)))

def width_cap(T):
    d=old_cap(T)
    if T<=F(37,100):d=min(d,F(59,200))
    if T<=F(369,1000):d=min(d,F(57,200))
    return d

@lru_cache(maxsize=100000)
def interval(g,k,T):
    q=old_interval(g,k,T)
    if q is None:return None
    anchor,_=base.pool()
    # Stronger projection for every pair involving the anchored parabola or
    # positive centered tent, including the old virtual-probe DBM.
    if g!=anchor and k!=anchor and g!=TENT and k!=TENT:return q
    r=[x for s in (-1,1) if (x:=J.interval(g,k,F(1,4),F(1,4),s,T)) is not None]
    if not r:return None
    lo=max(q[0],min(a for a,b in r));hi=min(q[1],max(b for a,b in r))
    return (lo,hi) if lo<=hi else None

class CoupledBoxLP(Old):
    def coupled_rows(self):
        super().coupled_rows()
        T=self.T60
        anchor,arr=base.pool()
        gs=[anchor]+[arr[i][o] for i,o in self.ids]
        # The root includes the exact mandatory quarter zigzag with known sign.
        # Its actual shear participates in each pair's joint polygon.
        central=[]
        for k,g in enumerate(gs):
            p=sorted(J.hull(g))
            if len(p)==4 and p[0]==(0,0) and p[-1]==(1,0) and p[1][0]==F(1,4) and p[2][0]==F(3,4) and p[1][1]==-p[2][1] and abs(p[1][1])==F(1,4):
                central.append((k,1 if p[1][1]>0 else -1))
        for k,s in central:
            for i,g in enumerate(gs):
                if i==k:continue
                for j in range(i+1,len(gs)):
                    if j==k:continue
                    if i!=0 and g!=TENT and gs[j]!=TENT:continue
                    p=J.polygon(g,gs[j],F(1,4),F(1,4),s,T)
                    if not p:self.impossible60();return
                    d=self.z[j]-self.z[i];z=self.z[k]-self.z[i]
                    for a,b,c in J.facets(p):self.row(a*d+b*z-c)

    def separate_intrinsic_anchors(self,x):
        # Candidate cuts from every selected graph's own hull, including the
        # mandatory central zigzag. Existing exact robust_convex and anchor
        # replay rules validate them; numerical support extrema only propose.
        import numpy as np
        X,Y,C,A=self.numerical(x)
        anchor,arr=base.pool()
        gs=[anchor]+[arr[i][o] for i,o in self.ids]
        offset=0;proposals=[]
        for g in gs:
            m=len(base.hull(g));P=tuple(range(offset,offset+m));offset+=m
            if len(P)<3:continue
            if not self.robust_convex(P):
                P=P[::-1]
                if not self.robust_convex(P):continue
            R=tuple(int(np.argmax(C[a,:]+C[:,b])) for a,b in zip(P,P[1:]+P[:1]))
            gap=sum(C[a,p]+C[p,b] for a,b,p in zip(P,P[1:]+P[:1],R))-A
            key=('a',P,R)
            if gap>1e-8 and key not in self.seen:proposals.append((gap,key))
        return sum(self.add_cut(key) for gap,key in sorted(proposals,reverse=True))

    def separate(self,x,triangle=True,paths=True,nadd=12):
        if triangle:
            n=self.separate_intrinsic_anchors(x)
            if n:return n
        return super().separate(x,triangle,paths,nadd)

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--target',default='37/100')
    ap.add_argument('--seed',required=True)
    ap.add_argument('--make-seed',action='store_true')
    ap.add_argument('--depth',type=int,default=5)
    ap.add_argument('--shard',type=int,default=0)
    ap.add_argument('--rounds',type=int,default=8)
    ap.add_argument('--limit',type=int,default=100000)
    ap.add_argument('--tight',type=int,default=2)
    ap.add_argument('--out',default='certificate.jsonl')
    ap.add_argument('--verify',action='store_true')
    a=ap.parse_args();T=F(a.target)
    base.VERSION=VERSION;base.width_cap=width_cap;base.interval=interval
    base.CoupledBoxLP=CoupledBoxLP;driver.Model=CoupledBoxLP
    assert width_cap(F(369,1000))==F(57,200) and width_cap(F(37,100))==F(59,200)
    if a.make_seed:
        base.make_seed(T,a.seed,a.rounds,a.depth);return
    node=base.shard(T,a.seed,a.shard)
    if node is None:print('ROOT LEAF PASS',flush=True);return
    if a.verify:
        driver.verify(T,a.shard,node,a.out)
        print('SHARD PASS',a.shard,hashlib.sha256(Path(a.out).read_bytes()).hexdigest(),flush=True)
    else:
        driver.run(T,a.shard,node,a.out,a.rounds,a.limit,a.tight,None)
if __name__=='__main__':main()
