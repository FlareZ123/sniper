"""Verify the full regular-heptagon orbit-kernel lower bound."""
from regular_reuleaux_intervals_agent80 import *
PI=pi_interval();N=7
alpha=PI/(2*N);ca=trig(alpha,True);sa=trig(alpha)
R=I(1)/(2*ca)
VX=R-ca;VY=sa
u=trig(alpha/2)/trig(alpha/2,True)
ROT=[(trig(PI*F(2*j,N),True),trig(PI*F(2*j,N))) for j in range(1,N)]
THRESH=I(F(1633,10000));assert (R/PI).h<THRESH.l

def lower(l,h):
    t=I.raw(l,h);z=t.sq();den=1+z
    x=R-(1-z)/den;y=2*t/den
    acc=0
    for c,s in ROT:
        X=c*x-s*y;Y=s*x+c*y
        r2=(X-R).sq()+Y.sq()
        d2=(X-VX).sq()+(Y-VY).sq()
        numerator=(1-r2).sq().l
        # A coincident endpoint contributes zero; dropping any nonnegative
        # summand whose numerator interval contains zero is always safe.
        if numerator<=0:continue
        d3=(d2*d2.sqrt()).h
        assert d3>0
        acc+=numerator*S//(4*d3)
    # j=0 is the own-circle arc, zero contribution, including target atom.
    return acc//N

def verify():
    stack=[(-u.h,u.h,0)];accepted=0;worst=S;depthmax=0
    while stack:
        l,h,dep=stack.pop();b=lower(l,h)
        if b>THRESH.h:
            accepted+=1;worst=min(worst,b);depthmax=max(depthmax,dep)
        else:
            assert dep<30 and h-l>1,(dep,l,h,b)
            mid=(l+h)//2
            stack.extend([(l,mid,dep+1),(mid,h,dep+1)])
    print('PASS heptagon orbit kernel > 1633/10000 > R/pi')
    print('accepted cells',accepted,'max depth',depthmax,'minimum lower',float(F(worst,S)))
    return accepted,worst

if __name__=='__main__':verify()
