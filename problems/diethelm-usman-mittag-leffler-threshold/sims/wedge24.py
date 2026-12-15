#!/usr/bin/env python3
"""Exact continuum bounds for all fixed paths beta=1+kappa*(a-1).
See wedge-transitions-agent24.md for reduction to four endpoint signs.
Uses the dyadic interval primitives in certify_agent24.py; no floats.
"""
from certify_agent24 import I, Q, S, PI, cos_i, log_range

# 1<a<=11/10 handled analytically, see proof. For the other cells,
# use monotonicity of sin(s) and cos(s) on 0<=s<=pi/2.
def signs(l,r,low):
    a=I(I.of(l).lo,I.of(r).hi)
    sl=PI*(l-1)/l; sr=PI*(r-1)/r
    s=I(sl.lo,sr.hi)
    w=I(cos_i(sl-PI/2).lo,min(S,cos_i(sr-PI/2).hi))
    d=I(max(0,cos_i(sr).lo),cos_i(sl).hi)
    assert w.positive() and d.lo>=0
    C=a*w*w/PI+a*a*w*w/(PI*(a-1))
    out=[]
    for i in (0,1):
        for k in (0,1):
            y=3*PI/2+k*s
            if low:
                base=a*d+k*(2-a)*d*w+i*a*d*w
            else:
                base=d*w*((i+1)*a+k*(2-a))
            U=-y+base+C
            if i==0 and k==1:
                U=U+a*a*w*w/PI*(log_range(y/w+2*a)+Q(9,10))
            out.append(U)
    return out

def certify(l,r,low):
    todo=[(l,r,0)]
    leaves=0; maxdepth=0; maxhi=-100*S
    while todo:
        l,r,d=todo.pop()
        u=signs(l,r,low)
        if max(x.hi for x in u)<0:
            leaves+=1; maxdepth=max(maxdepth,d); maxhi=max(maxhi,max(x.hi for x in u))
        else:
            assert d<20,(l,r,[x.show(8) for x in u])
            m=(l+r)/2
            todo.extend([(l,m,d+1),(m,r,d+1)])
    print('low',low,'leaves',leaves,'maxdepth',maxdepth,'maximum upper bound',I(maxhi,maxhi).show(12))

if __name__=='__main__':
    certify(Q(11,10),Q(3,2),True)
    certify(Q(3,2),Q(2),False)
    print('PASS: all four endpoint signs over the entire remaining continuum')
