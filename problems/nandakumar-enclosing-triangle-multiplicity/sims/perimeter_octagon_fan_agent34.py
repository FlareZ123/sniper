"""Exact strict margins for the stable base-1 three-point fan.
Uses the existing frozen octagon checker, whose contraction box encloses
its exact 24-dimensional root. The fan itself is proved by IFT, not
by checking finitely many fan sizes.
"""
from pathlib import Path
import runpy
m=runpy.run_path(str(Path(__file__).with_name('perimeter_octagon_ten_agent34.py')))
I=m['iv']; pos=m['pos'];
X,H,ell,L,R,x,y=m['frames'][1]
p=y*x.sq()/(1+x.sq()); q=x*y.sq()/(1+y.sq())
z=(1-x*y)/(x+y)
a=1/x-x; b=1/y-y
XL=(-x*z+p*a)/2; XR=(y*z-q*b)/2
c=p/((XL.sq()+p.sq()).sqrt()+XL)
Gq=-2*XL+p*(1/q-q)+2*XR-1
Gc=2*XR-1+2*(q*(c-q)).sqrt()
# Three-point proof with origin at actual base extouch, not edge endpoint.
for value,label in [(-2*XL+p*(1/q-q)-1-I('0.09'),'small x margin > .09'),(Gq,'G(q)>0'),(x-q,'stationary x>q'),(c-x,'c>x'),(Gc-I('0.69'),'G(c) margin > .69'),(XR-XL,'positive chord projection'),(y-x,'ordered unequal base angles'),(z-y,'distinct apex'),(4-(1+x.sq())*(1+y.sq()),'positive stationary Hessian')]:
    pos(value,label)
    print(label,'PASS',value.approx())
print('CERTIFIED stable octagon fan seed three-point margins')
