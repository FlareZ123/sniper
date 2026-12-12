#!/usr/bin/env python3
"""Exact rational certificate for uniform Fourier/derivative bounds.
All interval inequalities are proved in the accompanying manuscript.
No floating point enters an assertion.
"""
from fractions import Fraction as Q

D = Q(1, 8)
K = Q(4, 3)
N0 = 2**14
LTAIL = 100_000_000

def bp(r):
    return r / (1 + r)**2

def bmax(l,u):
    return Q(1,4) if l <= 1 <= u else max(bp(l),bp(u))

def check_cell(lo,hi):
    l,u=lo,hi
    m,v,k=Q(1),Q(0),Q(0)
    rl,ru=lo,hi
    ml,mu=Q(1),Q(1)
    vl,vu=Q(0),Q(0)
    for s in range(6):
        if s < 4:
            theta=2**s*D
            c=1-theta**2/8
            assert 0 < c <= 1 and theta <= 1
            A=min(Q(2),1+u/((1+u)*c))
            B=bmax(l,u)/c**2
            C=B*min(Q(1),(max(abs(1-l)/(1+l),abs(1-u)/(1+u))+theta/2)/c)
            nl=l*(1+l)*c
        else:
            assert l > 1
            A=2+1/(l-1)
            B=l/(l-1)**2
            C=B*(l+1)/(l-1)
            nl=l*(l-1)
        q=Q(2**s,2)
        m,v,k=A*m/2,A*v/2+B*q*m*m,A*k/2+3*B*q*m*v+C*(2**s*q)*m**3
        al,au=2-1/(1+rl),2-1/(1+ru)
        bl,bu=min(bp(rl),bp(ru)),bmax(rl,ru)
        vl,vu=al*vl/2+bl*q*ml**2,au*vu/2+bu*q*mu**2
        ml,mu=al*ml/2,au*mu/2
        l,u=nl,u*(1+u)
        rl,ru=rl*(1+rl),ru*(1+ru)
    # With s>=6 and j=s-6, l_s>=LTAIL*16**j.
    # Bootstrap the complex m,v,k by 1,1,2. Total possible increases:
    inc_m=Q(16,15*LTAIL)
    inc_v=(Q(16,15)+64*Q(8,7))/LTAIL
    inc_k=(2*Q(16,15)+192*Q(8,7)+8192*Q(4,3))/LTAIL
    assert l >= LTAIL and LTAIL>=17
    assert m+inc_m < 1 and v+inc_v < 1 and k+inc_k < K < 2
    # Real v loses at most the product-deficit fraction, and can gain
    # at most the same upper increment used for complex v.
    assert vl*(1-Q(8,15*LTAIL)) >= Q(21,100)
    assert vu+inc_v <= Q(2,5)


def mu3(x):
    m=Q(1)
    for s in range(3):
        m*=1-1/(2*(1+x))
        x*=1+x
    return m,x

def main():
    for i in range(50):
        lo=Q(3,4)+Q(i,40)
        hi=lo+Q(1,40)
        check_cell(lo,hi)
    # Every real tilt for j/d in [1/2,3/4] belongs to [3/4,2].
    assert mu3(Q(3,4))[0] < Q(1,2)
    for x,target in [(Q(2),Q(3,4)),(Q(147,128),Q(3,5))]:
        m,y=mu3(x)
        assert y>=2 and m*(1-1/y) > target
    # Uniform near-axis and tail constants.
    c=Q(3,100)
    assert Q(3,10)*Q(4,9)*Q(23,48)**2 >= c
    eps=K*D/6
    A=Q(21,200)+eps; B=Q(21,200)-eps
    Amax=Q(1,5)+eps
    assert B>0 and A*N0*D**2 >= 25
    assert Q(1,2)-(2*D)**2/24 >= Q(49,100)
    assert Q(49,100)*Q(99,100)**2 >= Q(12,25)
    # Gaussian main and local phase error ratio.
    assert Q(1,5)/2**25 < Q(1,100)
    assert Q(51,5)/2**25 < Q(1,100)
    assert Q(5,24)/Q(12,25)*K*K*A*A/(B**5*N0) < Q(1,3)
    # Far-angular Gaussian tail.  z >= 11/4 and f0+f2 < 1/200.
    z=Q(11,4)
    assert c*N0*D**2 >= z*z
    assert (2*z+2/z)/(Q(8,3)**7*(1+Q(9,16))) < Q(1,200)
    assert Q(1,2)/Q(12,25)*(Amax/c)**2*Q(1,200) < Q(1,3)
    # Remaining outer rectangle.  d^2 exp(-c*d) is decreasing.
    assert c*N0 >= 400 and c*N0>2 and Amax<Q(1,4)
    assert Q(8)*4/Q(12,25)*Q(1,4)**2 < 5
    assert Q(5*N0*N0,2**400) < Q(1,100)
    print('50 exact rational derivative cells, saddle brackets, and Fourier constants PASS')

if __name__=='__main__':main()
