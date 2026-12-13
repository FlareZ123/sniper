"""Exact rational enclosures for the UPA proxy Malthus exponent."""
from fractions import Fraction as F

def sign_interval(a, b, M=32):
    a,b=F(a),F(b)
    assert a>0 and b>0 and M>=2
    lo,hi=F(0),F(1)
    for j in range(M,1,-1):
        def step(r):
            den=b+j+2*a-a*r
            assert den>0
            return (j+a-1)/den
        lo,hi=step(lo),step(hi)
        assert 0<lo<hi<1
    def r0(r):
        den=(b+1+2*a-a*r)*(b+a)/a-a
        assert den>0
        return b/den
    return b-a*(1-r0(lo)),b-a*(1-r0(hi))

def certify(a,b,sgn):
    lo,hi=sign_interval(a,b)
    assert (hi<0 if sgn<0 else lo>0)
    print('a=',a,'b=',b,'sign=',sgn,'interval=',float(lo),float(hi))
    return lo,hi

if __name__=='__main__':
    certify('1','0.8385607093',-1)
    certify('1','0.8385607094',+1)
    certify('1.2068720546','1',+1)
    certify('1.2068720547','1',-1)
    certify('1.19831','1',+1)
    certify('1','0.84355',+1)
    print('ALL EXACT SIGNS CERTIFIED')
