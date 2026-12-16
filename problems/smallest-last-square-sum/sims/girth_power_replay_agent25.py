"""Exact threshold and tangent checks for integer powers; not used as proof of real powers."""
from fractions import Fraction as Q
from math import ceil

def threshold(p):
    c=Q(p+1,2**p)
    R=1
    while Q(1,2*(2**(R+1)-1)) > Q(1,max(p,2)+2):
        R+=1
    g=max(5,2*R+3,ceil((Q(p+1)-2*c)/(1-c)))
    return c,R,g

def tan(p,x,t):
    return p*t**(p-1)*x-(p-1)*t**p

for p in range(2,31):
    c,R,g=threshold(p)
    assert g>=2*R+3 and g>=c*(2**p+g-2)
    for d in range(3,101):
        x=Q(d,2); y=x-Q(1,2)
        S=sum((d-1)**i for i in range(R+1))
        a=x-Q(1,2*S)
        assert a>=y
        assert tan(p,a,x)>=tan(p,a,y)
        assert x**p+p*x**(p-1)*(d-x)==c*d**p
    for l in range(100):
        assert l+p+1>=c*(l+2**p)
    print(p,R,g,str(1/c))
print('PASS: 29 powers, 2842 exact tangent/local checks, 2900 leaf-batch checks')
