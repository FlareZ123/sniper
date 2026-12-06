#!/usr/bin/env python3
"""Exact scalar and polynomial checks for the exponential common-tail theorem."""
from check_effective_weighted_triples_agent71 import *

def check_ray(fac,xs,unused):
    def val(e):
        n=fac*(e+1);assert n.denominator==1
        p=[0]*int(n)+[1];H=e+1+4*n
        return H**2*(coefficients(p,e)[2]+Q(e**4,256))
    pol=interpolate(xs,[val(e) for e in xs])
    assert len(pol)==7 and all(c<0 for c in shifted(pol,1024))
    for e in unused:assert evalp(pol,e)==val(e)
    print('ray n/(e+1)=',fac,'polynomial coefficients:',*[str(c) for c in pol])

def run():
    # All parity-possible integral-center divisors.
    assert [k for k in range(1,18) if (18-k)%(4*(k&-k))==0]==[2,10]
    check_ray(Q(2),list(range(2,16,2)),[16,18])
    check_ray(Q(1,5),[4+10*i for i in range(7)],[74,84])
    # Uniform complex-moment and root-position constants.
    assert Q(3,4)/32+Q(1,2)<1
    assert Q(27,1024-27)<Q(1,16)
    assert 10*24*3**20<5**20
    assert 25*24>9*26
    K=2**20
    assert 36*48*K**2<2**51
    assert 36*24*1152*K**4<2**100
    assert 256*55296*K**6<2**144
    assert 36*2**144<2**150
    assert 2**1024>1033**7 and 4*1033**7>1035**7
    assert 1024>7*106
    assert 5*1024>7*53
    assert 2**1024>2**150*(4*1024)**8 and 4*1024**8>1026**8
    print('PASS: integral-center rays, complex-moment constants, and exponential cutoff comparisons')
if __name__=='__main__':run()
