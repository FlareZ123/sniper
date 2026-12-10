"""Exact scalar separation for the maximal-union light-propagation theorem.
Uses the earlier checked coverage rows, reference distribution, and dual vectors.
"""
from fractions import Fraction as F
from verify_global19 import validate, phi_dual, MULT
X=F(26177,10000)

def base(y):return (y/X)**2*(1-y+y**3/X**2)**2+2/y

def deriv(y):
    l=1-y+y**3/X**2
    return 2*y*l*l/(X*X)+2*(y/X)**2*l*(3*y*y/X**2-1)-2/y**2

if __name__=='__main__':
    count=validate()
    assert X>=F(23,10) and 1-X+F(847,200)/X>0 and X*X<F(139,20)
    assert 8/X**2-1>0 and 12/X**2-1>0
    assert base(F(23,10))>1 and deriv(F(23,10))>0
    gaps=[]
    for k in range(300):
        a=2+F(k,1000); b=a+F(1,1000); c=(a+b)/2
        gap=base(c)-abs(deriv(c))*F(1,2000)+phi_dual(b)-1
        assert gap>0,(k,float(gap))
        gaps.append(gap)
    print('PASS profiles',count,'intervals',len(gaps),'vectors',len(MULT),'min margin',float(min(gaps)),min(gaps))
