#!/usr/bin/env python3
"""All-order K2,2 payment certificate using exact sparse integer polynomials.
No external libraries. Variables (x,y,u,v,w) range over nonnegative reals.
"""
from collections import defaultdict
from functools import reduce
from math import prod as intprod

ZERO = (0,)*5

class Poly:
    def __init__(self, value=0):
        if isinstance(value, Poly):
            self.c = dict(value.c)
        elif isinstance(value, int):
            self.c = {ZERO:value} if value else {}
        else:
            self.c = {e:c for e,c in value.items() if c}

    def __add__(self, other):
        other = Poly(other)
        out = self.c.copy()
        for e,c in other.c.items():
            out[e] = out.get(e,0)+c
        return Poly(out)

    __radd__=__add__

    def __neg__(self):
        return Poly({e:-c for e,c in self.c.items()})

    def __sub__(self, other):
        return self + (-Poly(other))

    def __rsub__(self, other):
        return Poly(other) + (-self)

    def __mul__(self, other):
        other=Poly(other)
        out=defaultdict(int)
        for e,a in self.c.items():
            for f,b in other.c.items():
                g=tuple(i+j for i,j in zip(e,f))
                out[g]+=a*b
        return Poly(out)

    __rmul__=__mul__

    def evaluate(self, point):
        return sum(c*intprod(x**k for x,k in zip(point,e)) for e,c in self.c.items())

def product(seq):
    return reduce(lambda a,b:a*b,seq,Poly(1))

def certificate(region):
    x,y,u,v,w=[Poly({tuple(int(i==j) for i in range(5)):1}) for j in range(5)]
    i,j,k=1+u,1+u+v,2+u+v+w
    al,ga=(i,k-i),(j,k-j)
    a=(1+x,x)
    d=1+2*x
    b=(d*(1+y), y if region==1 else 1+d*y)
    S=sum(a[i]*al[i] for i in range(2)); T=sum(b[j]*ga[j] for j in range(2))
    D,N=[],[]
    for i in range(2):
        for j in range(2):
            X=S*(T-b[j]); Y=T*(S-a[i])
            D.append(X+Y)
            N.append(a[i]*b[j]*(ga[j]*X+al[i]*Y))
    if region==1:
        R=k*(2*k-1)*a[0]*b[0]+S*T
        multiplier=1
        region_check=2*a[0]*b[0]-sum(a)*sum(b)
    else:
        R=k*(2*k-1)*sum(a)*sum(b)+2*S*T
        multiplier=2
        region_check=sum(a)*sum(b)-2*a[0]*b[0]
    assert all(c>=0 for c in region_check.c.values())
    C=R*product(D)-2*k*multiplier*sum(N[z]*product(D[:z]+D[z+1:]) for z in range(4))
    assert all(c>0 for c in C.c.values()), (region, [(e,c) for e,c in C.c.items() if c<0][:10])
    # Reproduction fingerprints, not assumptions of the proof.
    degree=tuple(max(e[i] for e in C.c) for i in range(5))
    return len(C.c), degree, min(C.c.values()), C.evaluate((1,1,1,1,1)), C.evaluate((2,3,5,7,11))

if __name__=='__main__':
    for region in (1,2):
        print('region',region,certificate(region),flush=True)
    print('PASS: all nonzero coefficients strictly positive')
