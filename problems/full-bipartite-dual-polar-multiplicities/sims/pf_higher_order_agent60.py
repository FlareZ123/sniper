#!/usr/bin/env python3
"""Exact higher PF edge monotonicity on the preceding PF region.
All-order nonedge positivity is supplied by the angular theorem.
"""
from pf_edge_fast_agent60 import *
from fractions import Fraction as R
import sys
Q={
9:[('2','47/16'),('5/2','77/32'),('3','33/16'),('7/2','29/16'),('4','51/32'),('19/4','45/32'),('11/2','5/4'),('25/4','9/8'),('29/4','1')],
10:[('2','107/32'),('5/2','43/16'),('3','9/4'),('7/2','31/16'),('4','55/32'),('9/2','25/16'),('5','45/32'),('23/4','5/4'),('13/2','37/32'),('29/4','17/16'),('8','1')],
11:[('2','119/32'),('9/4','105/32'),('5/2','93/32'),('11/4','21/8'),('3','77/32'),('13/4','71/32'),('7/2','33/16'),('4','29/16'),('9/2','13/8'),('5','3/2'),('11/2','11/8'),('6','41/32'),('13/2','19/16'),('7','9/8'),('15/2','17/16'),('8','1')],
12:[('2','65/16'),('9/4','113/32'),('5/2','25/8'),('11/4','89/32'),('3','81/32'),('13/4','75/32'),('7/2','69/32'),('15/4','65/32'),('4','61/32'),('17/4','57/32'),('9/2','27/16'),('19/4','13/8'),('5','49/32'),('11/2','45/32'),('6','21/16'),('13/2','39/32'),('7','37/32'),('15/2','35/32'),('8','33/32'),('17/2','1')],
}
def run(j):
    quadrants=[(R(q0),R(a0)) for q0,a0 in Q[j]]
    assert quadrants[0][0]==2 and quadrants[-1][1]==1
    assert all(q0<q1 and a0>=a1>=1 for (q0,a0),(q1,a1) in zip(quadrants,quadrants[1:]))
    assert positive(shift(shift(H(j).coef(2,j),0,2),1,1))
    ds=derivs(j)
    for q0,a0 in quadrants:
        assert all(positive(shift(shift(p,0,q0),2,a0)) for p in ds),(j,q0,a0)
    prev=vbase(H(j-1))
    for (_,a0),(q1,_) in zip(quadrants,quadrants[1:]):
        assert positive(-eval_const(eval_const(prev,0,q1),2,a0)),(j,q1,a0)
    print('PASS',j,len(quadrants),'quadrants',len(quadrants)-1,'exclusions',flush=True)
if __name__=='__main__':
    for j in ([int(x) for x in sys.argv[1:]] or list(Q)):run(j)
