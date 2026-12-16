#!/usr/bin/env python3
"""Exact order-seven edge derivative and PF6 exclusion certificate.

Uses the Gaussian edge recursion and rational translation arithmetic of
edge_order_agent29.py. No floating-point decisions or rank truncation.
"""
from fractions import Fraction as F
from edge_order_agent29 import H, q, v, a, vbase, shift, eval_const

def positive(name,p):
    assert p and min(p.values())>0 and p.get((0,0,0),0)>0,name
    print(name,len(p),flush=True)

def main():
    h=H(7); C=h.coef(2,7)
    assert max(k[2] for k in h)==7
    positive('C7',shift(shift(C,0,2),1,1))
    Nq=h.diff(0)*C-h*C.diff(0); Nv=h.diff(1)*C-h*C.diff(1)
    P=[vbase(Nq),vbase(q*q*(q+1)*Nq+2*v*v*Nv),vbase(a*h.diff(2)-7*h)]
    Q=[(2,F(17,8)),(3,F(13,8)),(4,F(4,3)),(5,F(9,8)),(F(25,4),1)]
    for q0,a0 in Q:
        for i,p in enumerate(P):positive((q0,a0,i),shift(shift(p,0,q0),2,a0))
    for (_,a0),(q1,_) in zip(Q,Q[1:]):
        positive(('exclude PF6',q1,a0),-eval_const(eval_const(vbase(H(6)),0,q1),2,a0))
    print('PASS PF7 exact derivative cover')
if __name__=='__main__':main()
