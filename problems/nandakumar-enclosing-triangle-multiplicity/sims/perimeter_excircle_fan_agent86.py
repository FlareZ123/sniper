"""Exact rational box certificate for the Agent 86 excircle-fan theorem.

Replay the frozen Agent 148 seed, then prove all new uniform inequalities
by monotone endpoint rational arithmetic (not by sampling the box).
"""
from fractions import Fraction as F
import runpy
from pathlib import Path

def r(s): return F(str(s))
x0,x1,y0,y1=map(r,("0.461","0.462","0.193","0.194"))
p0,p1,q0,q1=map(r,(".0338",".0342",".0165",".0168"))
z0,z1,a0,a1,b0,b1=map(r,("1.38","1.40","1.70","1.71","4.96","4.99"))
l0,l1,R0,R1=map(r,("-.295","-.288",".091",".095"))
a=lambda t:1/t-t

# Monotonicity: p,q increasing in both arguments; z positive numerator
# decreasing and denominator increasing; a strictly decreasing.
checks=[
("p low",p0,y0*x0*x0/(1+x0*x0)),
("p high",y1*x1*x1/(1+x1*x1),p1),
("q low",q0,x0*y0*y0/(1+y0*y0)),
("q high",x1*y1*y1/(1+y1*y1),q1),
("z low",z0,(1-x1*y1)/(x1+y1)),
("z high",(1-x0*y0)/(x0+y0),z1),
("a low",a0,a(x1)),("a high",a(x0),a1),
("b low",b0,a(y1)),("b high",a(y0),b1),
("left low",l0,(-x1*z1+p0*a0)/2),
("left high",(-x0*z0+p1*a1)/2,l1),
("right low",R0,(y0*z0-q1*b1)/2),
("right high",(y1*z1-q0*b0)/2,R1),
("small s bound",F(0),-2*l1+p0*(1/q1-q1)-1),
("c low",r("16.8"),-2*l1/p1),
("radicand",r(".526")**2,q0*(r("16.8")-q1)),
("G(c) low",F(0),2*R0-1+2*r(".526")),
("stable Hessian",(1+x1*x1)*(1+y1*y1),F(4)),
("x>q",q1,x0),("positive chord",F(0),R0-l1),
("xy<1",x1*y1,F(1)),
]
for label,lo,hi in checks:
    assert lo<hi,(label,lo,hi)
    print(label, "PASS; margin", hi-lo)
# Exact seed arithmetic and original certificate. The code is pinned by
# Git blob in CI, and all old signs are checked before using the box.
seed=runpy.run_path(str(Path(__file__).with_name("perimeter_hexagon_seven_agent148.py")))
assert seed["N"]==312,seed["N"]
I=seed["iv"]
x,y=seed["angles"][2]
for label,v in [("x seed lower",x-I(x0)),("x seed upper",I(x1)-x),
                ("y seed lower",y-I(y0)),("y seed upper",I(y1)-y)]:
    assert v.l>0,label
    print(label,"PASS")
# Independently recover the envelope derivative as an exact rational
# identity at a finite grid (regression only; the symbolic proof is in
# the manuscript). No trigonometric floating point is used.
for i in range(1,21):
    for j in range(1,21):
        x,y=F(i,23),F(j,23)
        p=y*x*x/(1+x*x);q=x*y*y/(1+y*y)
        aa,bb=a(x),a(y);B=(1-x*y)/2
        z=(1-x*y)/(x+y)
        assert p*(aa*aa+4)==y*(1+x*x)
        assert q*(bb*bb+4)==x*(1+y*y)
        assert (1-x*y)/(aa+bb)==x*y/(x+y)
        assert (aa*p*aa/2+bb*(B-q*bb/2)+2*(p-q))/(aa+bb)==x*z/2
print("PASS: 312 frozen seed signs, 4 strict seed-box signs, 22 uniform rational bounds, 400 envelope regression pairs")
