#!/usr/bin/env python3
"""Exact parametric head-cone certificate with auxiliary leaf-pair envelopes."""
from fractions import Fraction as F
from itertools import product
from algebraic_head_upper_agent47 import ROOT_LO,ROOT_HI,parameters


def params(a,k):
    assert 0<=k<=a<=F(1,2) and 3*k+2*a*a<=1
    p=2*(1-a);q=p+k;r=2*(1-k);s=3*(1-k)-a*a
    f=2*a-a*a;d=1-2*a-k;E=1-k-a*a;g=E+d
    assert min(p,q,r,s,f,g,s-a*a,s-2*k)>=0
    return p,q,r,s,f,d,E,g


def cone(z):
    x,y,U,V,R,S,P,Q=z
    return (U,V,R,S,P,Q,U-x,V+x,R-y,S+y,P+x-y,Q-x+y,
            R+Q-U,S+P-V,U+P-R,V+Q-S,R+V-P,U+S-Q)


def potential(z,a,k):
    x,y,U,V,R,S,P,Q=z
    p,q,r,s,f,d,E,g=params(a,k)
    return (k-E)*x*x/2+d*x*y+E*y*y/2-f*x*S+p*y*V+(V-a*S)**2


def verify(z,a,k,owner):
    x,y,U,V,R,S,P,Q=z
    p,q,r,s,f,d,E,g=params(a,k)
    Fx=(k-E)*x+d*y-f*S
    Fy=d*x+E*y+p*V
    FV=p*y+2*(V-a*S)
    FS=-f*x-2*a*(V-a*S)
    if owner==0:
        rv=int(x==-V);rs=int(y==-S)
        cost=k*x+s*P+r*Q
        deriv=-Fx-Fy+rv*FV+rs*FS
        if not rv and not rs:
            cert=(a*a*S+(s-a*a)*P+(2-4*a)*(S+y)+a*a*(P+x-y)
                  +2*(a-k)*(Q-x+y)+p*(V+Q-S))
        elif rv and not rs:
            cert=(a*a*S+(1-3*k-2*a*a)*P+(2+a*a)*(P+x-y)
                  +r*(Q-x+y)-2*a*(V+x))
        elif rs and not rv:
            cert=s*P+2*(V+x)+r*(Q-x+y)-(2*a+a*a)*(S+y)
        else:
            cert=(s-2*k)*P+r*Q+2*k*(P+x-y)-a*a*(S+y)
    elif owner==1:
        cost=(k-E)*x+E*y;deriv=Fx;cert=f*(S+y)
    else:
        cost=-E*x+E*y+q*U+p*V;deriv=Fy
        cert=(3*k+a*a)*U+g*(U-x)
    assert cert>=0 and cost-deriv==cert


def optimizer_containment():
    rl,pl,_,_=parameters(ROOT_LO);rh,ph,_,_=parameters(ROOT_HI)
    alo,ahi=1-pl/rh,1-ph/rl
    assert F(387,1000)<alo<=ahi<F(389,1000)
    def kap(a,x):return (2+4*a-2*a*a-6*(1-a)*x)/9
    klo,khi=kap(alo,ROOT_HI),kap(ahi,ROOT_LO)
    assert F(203,1000)<klo<=khi<F(205,1000)
    assert 0<klo and khi<alo and ahi<F(1,2) and 3*khi+2*ahi*ahi<1


if __name__=='__main__':
    choices=((F(0),F(0)),(F(2,5),F(1,5)),(F(31,80),F(51,250)),
             (F(1,2),F(1,6)),(F(1,3),F(1,4)))
    count=0
    for U,V,R,S,P,Q in product(range(3),repeat=6):
        for x,y in product(range(-V,U+1),range(-S,R+1)):
            z=tuple(map(F,(x,y,U,V,R,S,P,Q)))
            if min(cone(z))<0:continue
            for a,k in choices:
                for owner in range(3):verify(z,a,k,owner)
            count+=1
    optimizer_containment()
    print({'valid_envelope_cone_states':count,'rational_parameter_choices':len(choices),
           'algebraic_optimizer_containment':'PASS','status':'PASS'})
