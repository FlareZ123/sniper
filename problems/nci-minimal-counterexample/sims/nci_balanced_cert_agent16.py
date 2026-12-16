#!/usr/bin/env python3
"""Exact arithmetic certificate for Agent16 NCI bounds. No external packages."""
from math import comb
from fractions import Fraction as Q

def trace_bound(p,t):
    q,s=divmod(t,p)
    E=p*(t-p)
    F=t*(t-1)-p*q*(q-1)-2*q*s
    return max((2*h*E-F+h*(h-1)-1)//(h*(h-1)) for h in (3,4,5))

assert comb(13,2)==79-1
assert min(trace_bound(79,t)-13*t for t in range(169,337))==211
assert comb(12,2)>=61-1
assert trace_bound(61,176)-12*176==27
print('Explicit unrestricted p=79 order',79**3+79**2+2,'at least 211 distinct zero vertices')
print('Explicit left-linear p=61 order',61**3+61**2+2,'at least 27 distinct zero vertices')

def moment_certificate(v,k,b,r,w,polys,sizes):
    K=256; D=4
    den=comb(k,w)
    scores=[0,0]+[(den**K//(den-comb(k-j,w))**K).bit_length()-1 for j in range(2,k+1)]
    for a,c,d in polys:
        assert all(a+c*j+d*j*j<=D*scores[j] for j in range(k+1))
    bound=Q(0)
    for t in sizes:
        E=max(a*b+c*r*t+d*t*(t+r-1) for a,c,d in polys)//(D*K)
        n=comb(v,t)
        bound+=Q(2)**(n.bit_length()-E)
    assert bound<1
    return bound

p=53
A=moment_certificate(p*p,p,p*(p+1),p+1,11,[(-1276,1536,-260),(-664,771,-107)],range(98,195))
assert A<Q(1,16)
print('Existential unrestricted p=53 order',p**3+2*p*p+2,'first-moment bound < 1/16')
p=47;v=p*p+p+1
B=moment_certificate(v,p+1,v,p+1,11,[(-588,684,-96)],[126])
assert B<=Q(1,8)
print('Existential left-linear PG(2,47) order',v*(p+2)+2,'first-moment bound <= 1/8')
