"""Exact certificate for the all-tip large-aspect separating potential.
No floating point, no numerical optimization in the verifier.
See sharp-aspect-gap-agent23.md for the Lipschitz and geometric bounds.
"""
from math import isqrt

N=20000
S=10000
# Signed weights at b=0,1,2,13/4,8. The positive orbit has mass one.
B=((0,-374),(N,-684),(2*N,-1010),(13*N//4,S),(8*N,-7932))
assert sum(w for _,w in B)==0
assert sum(abs(w) for _,w in B)==2*S
assert sum(w*l*l for l,w in B)==-406747*S*N*N//10000  # second moment -40.6747

# L_b^0(c)=[sqrt(A_+)+sqrt(A_-)-2(k^2+l^2)]/(8*N^2),
# c=k/N, b=l/N, A_±=(k^2-l^2)^2+4*N^2*(k±l)^2.
# Floor/ceil integer roots give outward exact numerator bounds.
def lower(k):
    s=0
    for l,w in B:
        d=(k*k-l*l)**2
        ap=d+4*N*N*(k+l)**2
        am=d+4*N*N*(k-l)**2
        rp,rm=isqrt(ap),isqrt(am)
        if w<0:
            rp+=int(rp*rp!=ap)
            rm+=int(rm*rm!=am)
        s+=w*(rp+rm-2*(k*k+l*l))
    return s

if __name__=='__main__':
    den=8*S*N*N
    min_num=10**100; where=-1
    for k in range(12*N+1):
        x=lower(k)
        assert 500*x>den, (k,x,den)
        if x<min_num:min_num,where=x,k
    # 25-Lipschitz and nearest grid point: subtract 25/(2N).
    # Compact finite-a perturbation at a>=2000: subtract 760/2000^2.
    from fractions import Fraction as F
    assert F(1,500)-F(25,2*N)-F(760,2000**2)>F(1,1000)
    # Outside c>=12: second moment dominates even coarse +2 errors.
    assert -F(sum(w*l*l for l,w in B),2*S*N*N)-2>F(1,1000)
    print('PASS:',12*N+1,'grid values; minimum lower numerator',min_num,
          'denominator',den,'at k',where)
