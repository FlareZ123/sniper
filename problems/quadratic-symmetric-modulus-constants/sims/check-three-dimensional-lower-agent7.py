"""Exact rational lower witnesses for the 3-dimensional quadratic symmetric modulus.
Only Python standard library. The displayed decimal numbers in the witness are
exact rationals; the square-root bounds use integer arithmetic.
"""
from fractions import Fraction as F
from math import isqrt
N=10**14
def sqrtbounds(x):
    assert x>=0
    z=isqrt((x.numerator*N*N)//x.denominator)
    lo,hi=F(z,N),F(z+1,N)
    assert lo*lo<=x<hi*hi
    return lo,hi

def witness(a,b,c,d,e,m,lower):
    a,b,c,d,e=map(F,(a,b,c,d,e));lower=F(lower)
    n11=a*a+b*b+d*d;n22=b*b+c*c+e*e;n12=b*(a+c)+d*e
    det=n11*n22-n12*n12;assert det>0
    dl,du=sqrtbounds(det);rl,_=sqrtbounds(n11+n22+2*dl)
    assert rl>0
    qyy=(n11+du)/rl;qxx=(n22+du)/rl;qzz=sqrtbounds(d*d+e*e)[1]
    if m==2:
        den=max(qyy,qxx,qzz);num2=b*b+e*e
    else:
        assert m==3
        den=max((qyy+qzz)/2,qxx);num2=(b+e)**2/2
    assert num2>lower*lower*den*den
    return lower, num2, den
for args in [
    ('0.91857467','1','0.57366712','0.73268341','1.02543183',2,'1.136489'),
    ('0.98367123','1','0.52008549','0.56353989','0.83636249',3,'1.139718'),
]:
    lo,num2,den=witness(*args)
    print('PASS: m =',args[-2],'; exact strict lower bound',str(lo))
