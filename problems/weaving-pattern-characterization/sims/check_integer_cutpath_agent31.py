"""Exact arithmetic and coefficient replay; Python standard library only."""
from fractions import Fraction
from math import comb


def coefficient(n,k):
    m=n-2*k
    return sum(comb(k,j)*2**j*comb(m,k-j)
               for j in range(k+1) if 0<=k-j<=m)


def main():
    t=Fraction(1203,5000)
    assert 4*t*(1+t)**2-(1+2*t)==Fraction(582427,31250000000)>0
    assert 6203**3125 < 2**4097 * 2500**3125
    f=lambda y:y**3-2*y*y-2*y+2
    assert f(-2)<0<f(-1) and f(0)>0>f(1) and f(2)<0<f(3)
    vals=[sum(2**(n-2*k)*coefficient(n,k) for k in range(n//2+1)) for n in range(201)]
    assert vals[:3]==[1,2,6]
    for n in range(3,len(vals)):
        assert vals[n]==2*vals[n-1]+2*vals[n-2]-2*vals[n-3]
    print('Exact rational upper exponent < 4097/6250 = 0.65552: PASS')
    print('Direct coefficient sums vs cubic recurrence, n=0..200: PASS')
    print('First 12 S_n:',vals[:12])
    # The following proves the direct coefficient upper bound at rational t0.
    a=2*(1+t)
    assert (1+2*t)/(4*t*(1+t)**2)<1
    for n,v in enumerate(vals): assert v<=(n//2+1)*a**n
    print('Rational t0 coefficient bound, n=0..200: PASS')

if __name__=='__main__':main()
