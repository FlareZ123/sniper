"""Exact rational stability certificate with the minimum-saving matching."""
from fractions import Fraction as R
from itertools import product
from RainbowBounds101 import convert

def value(x,u,v,mode):
    # Residual l, triple count b, quadruple count c normalized by l+b+c.
    l,b,c=(1-u)*(1-v),u*(1-v),v
    n=(1+x)*l
    g=2-x
    a=n+3*b
    z=a+4*c
    return z*(g*l*l/2+b*a/3+c*z/4)-1-(z-1)/16

def box(lo,hi,ul,uh,vl,vh,mode):
    m=range(4)
    data={(i,j,k):value(lo+(hi-lo)*i/3,ul+(uh-ul)*j/3,vl+(vh-vl)*k/3,mode)
          for i,j,k in product(m,repeat=3)}
    for axis in range(3):
        for i,j in product(m,repeat=2):
            line=[(i,j)[:axis]+(k,)+(i,j)[axis:] for k in m]
            data.update(zip(line,convert(*(data[key] for key in line))))
    return min(data.values())

def certify(s):
    for mode,(lo,hi) in enumerate([(R(0),R(1,2))]):
        vals=[box(lo,hi,R(i,s),R(i+1,s),R(j,s),R(j+1,s),mode)
              for i,j in product(range(s),repeat=2)]
        print('mode',mode,'boxes',len(vals),'minimum',min(vals))
        if min(vals)<0:raise ValueError('subdivide further')


def separation():
    # Worst endpoint for both bounds. All arithmetic is rational.
    u,eta=R(1,1000),R(1,1000)
    delta=16*eta
    E=eta+2*delta
    F=2*delta+2*E
    B=eta+F+u*(1+eta)
    H=(1+u)*(eta+F)
    mass=1-F-H-B
    bracket=mass**2/(1+eta)**2-u*(1+2*u)*(1+u)
    lower=bracket**2/(1+2*u)
    upper=2*H+u*(1+u)*(1+eta)
    if not (mass>0 and bracket>0 and upper<R(1,5)<R(24,100)<lower):
        raise ValueError('final bounds')
    print('retained fraction >=',mass)
    print('pair count / q^7 >=',lower,'and <=',upper)

if __name__=='__main__':
    certify(24)
    separation()
