"""Exact local scalar and integer relaxation checks for the all-component selector.
Run from any directory; the previous low-nullity replay is imported as the
source of exact rational constants. No optimization solver or floating test
is used in the certificate; the final integer relaxation is also in Lean.
"""
from fractions import Fraction as F
from cone_cubic_low_nullity114 import (
    X,b,qG,d,rho,c,Mrow,f2,m,ep,h,l,ss
)

# Full-column scalar bound and previous local size/parity restrictions.
# For local nullity 2 or 3 the first replay proves f == 19 mod 23;
# here we verify f<42 uniformly (and therefore f=19).  The nullity-two
# exclusion and the mod-p^2 factorization are mathematical arguments.
count=0
for n in range(10,93):
    for t in range(2,n+1,2):
        if 5*t<2*n: continue
        f=(qG*(n-t)-d*(n-F(n*n,X)))/(rho*n*n*(1-F(b,X))**2)
        W=t*(f.numerator//f.denominator)
        assert W<=272 and 2*W<=478+n
        if n<=23 and n+2<=2*t+3:
            assert f<42
        if n<=23 and n+2<=2*t+3 and f>=19:
            assert 19*t<=228
            slack=2*t-n+1
            assert 19*t<=190+19*slack
        count+=1
assert 161*4-F(2555,62)*16<0
print('component scalar checks',count)

# Outward rounding to a single finite integer certificate.  B1 and B2
# below are the correlated Frobenius product bounds after maximizing in SU.
a0=m-ep
assert 0<a0 and l<0<h and -l<h and ss>0
for val,up in [(3*c*c,F(3015,1000)),
               (f2,F(1321220)),
               (3*a0*a0+m*m+2*ss,F(12344,1000)),
               (-4*a0*l,F(2208,1000)),
               (4*h*h,F(3784,1000)),(6*h*h,F(5675,1000)),
               (3*a0*a0+4*ss,F(14038,1000)),
               (3*ss,F(6144,1000)),(3*h*h,F(2838,1000))]:
    assert 0<val<up
assert Mrow>F(504593,1000)

# Every actual leading support of total nullity at most 44 is covered:
# n0 inactive vertices, C components, high of local nullity >=4, large
# of order >92, t trivalent. Remaining components have nullity exactly 3.
# Rank capacity n0+3*C+high <=44; aggregate large coverage <=218.
BUDGET=44
checks=0
for n0 in range(BUDGET+1):
    n=248-n0
    for C in range(1,(BUDGET-n0)//3+1):
        for high in range(min(C,BUDGET-n0-3*C)+1):
            low=C-high
            for large in range(high+1):
                if n>23*low+92*(high-large)+(218 if large else 0):continue
                if n<10*(C-large)+93*large: continue
                WH=min(272*(high-large),239*(high-large)+(n-10*low-93*large)//2)
                for t in range(2,n+1,2):
                    slack=2*t-248+BUDGET-2*C
                    s=5*t-2*n
                    if slack<0 or s<0:continue
                    W=min(228*low+WH,190*low+19*slack+WH)
                    L=504593*t-3015*W
                    B1=12344*t+2208*min(t,(n-t)//2)+min(3784*t,3784*s+5675*n0)
                    B2=14038*t+min(6144*t,2838*s)
                    assert L>0 and L**4>1321220**2*B1*B2*1000**2, (n0,C,high,large,t,W)
                    checks+=1
assert checks==169092
print('PASS: all',checks,'integer profiles violate the all-component selector; total nullity >=45')
