"""Exact rational witness for the negative-endpoint tangent-half-plane gate.
Requires cone_word48.py in the same directory; no third-party dependencies.
"""
from cone_word48 import *

L = C(F(4,27))

def G2(z,w):
    return sub(C(1),div(L,mul(z,w)))

def kbound(z):
    """For y>0, k >= kbound(z); for y<0, k <= kbound(z)."""
    return 3*(z[0]-abs2(z)-F(2,9))/z[1]

def demo():
    e=unit(F(-2,21)); f=unit(F(9)); u=mul(e,f)
    a=C(F(11,5),F(-5,13)); b=div(L,a)
    c=sub(C(1),div(a,b)); d=sub(C(1),div(b,a))
    lam=neg(L)
    assert e[1]<0<f[1] and mul(conj(e),f)[0]<0<mul(conj(e),f)[1]
    assert in_cone(neg(conj(u)),e,f)  # limiting cusp direction
    assert mul(a,b)==L
    assert all(in_cone(z,e,f) for z in [a,b,sub(C(1),a),sub(C(1),b),c,d])
    ts=(neg(a),neg(b),lam,div(lam,c),div(lam,d),C(F(-2,9)))
    assert all(old_scalar(t,u) for t in ts)
    assert all(m>=0 for t in ts for m,x in check(G(t),e,f))
    assert all(m>=0 for t in ts for s in ts for m,x in check(word(t,s),e,f))
    z1=G2(b,add(C(1),scale(e,F(4))))
    z2=G2(add(C(1),scale(f,F(3,2))),add(add(C(1),scale(e,F(2,5))),scale(f,F(2))))
    assert z1[1]>0>z2[1]
    k1,k2=kbound(z1),kbound(z2)
    assert k1==F(77797,9789)
    assert k2==F(181196521,94880268)
    assert k1>k2
    print('Six coefficients pass scalar and all 6+36 whole-cone word tests.')
    print('root factors',a,b)
    print('z1',z1,'k >=',k1)
    print('z2',z2,'k <=',k2)
    print('incompatible bounds:',k1-k2,'> 0')

if __name__=='__main__': demo()
