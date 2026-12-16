#!/usr/bin/env python3
"""Exact lower-witness certificate for the shallow asymmetric cut.
The upper-witness alignment theorem is proved in the accompanying manuscript.
The pinned weighted_shift_cert97.py supplies the exact simplex engine.
"""
from fractions import Fraction as F
import argparse
import weighted_shift_cert97 as W
H=W.H; N=W.N; LOW=F(61,250); CUT=F(6,25); SHIFT=F(1029,2000); EPS=F(1,50)

def setup(low,cut,shift):
    hs=[H+(F(1,2)-H)*i/N for i in range(N+1)];left=[(x,1/(4*x)-x) for x in hs]
    base=left+W.reflect(left[:-1]);xs=[F(0)]+[(b[0]-a[0])/(a[1]-b[1]) for a,b in zip(left,left[1:])]+[F(1,2)]
    assert all(a<b for a,b in zip(xs,xs[1:])) and F(0)<cut<xs[1] and cut<F(1,3)
    area=2*sum(a*(d-c)+m*(d*d-c*c)/2 for (a,m),c,d in zip(left,xs,xs[1:]))
    slope=left[0][1]+(H-low)/cut
    assert F(0)<low<H and slope>0
    assert 4*low*(low+slope)>=(1-EPS)**2
    assert EPS<low**2 and EPS<F(1,16)
    assert F(1,2)<=shift<=1
    delta=H-low
    assert H+low>=F(1,2) and H+low-delta*(1-shift)>=F(1,2)
    assert 16*low*low*(1+delta*delta)>=(1-4*low*delta)**2
    UL=base+[(low,slope)];UR=W.reflect(UL);I=W.active_intervals(UL);J=W.active_intervals(UR)
    assert I[-1]==(F(0),cut) and J[-1]==(1-cut,F(1)) and J==[(1-b,1-a) for a,b in I]
    saved=(H-low)*cut/2
    assert saved>F(21627,5000000)
    assert area-saved<F(517,1250)
    # Strictly below the Sobolev pointwise envelope, so the new lemma matters.
    if (low,cut)==(LOW,CUT):
        x=F(1,5);assert (low+slope*x)**2<x*(1-x) and x<cut
    print('h,alpha',low,cut,'base area',float(area),'saving',saved,'area',float(area-saved),flush=True)
    return UL,UR,I,J

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--h',type=F,default=LOW);ap.add_argument('--cut',type=F,default=CUT);ap.add_argument('--shift',type=F,default=SHIFT);ap.add_argument('--case',default='all');args=ap.parse_args()
    W.setup=setup
    W.run(args.h,args.cut,args.shift,args.case)
