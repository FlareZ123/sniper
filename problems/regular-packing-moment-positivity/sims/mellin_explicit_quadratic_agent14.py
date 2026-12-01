"""Exact rational checks for the explicit 1/32 Mellin lower constant.
The manuscript supplies all analytic steps, including bounds for all h>=64.
"""
from fractions import Fraction as F

p_min=4096
assert (3+F(45,32))/p_min < F(1,256)
assert (3+F(180,32))/p_min < F(1,256)
assert F(32*p_min,36)>60**2
assert sum(F(1,j) for j in range(1,12))==F(83711,27720)<F(31,10)
assert F(31,10)+F(1,11)<F(16,5)
assert F(3,32)*F(3,2)==F(9,64)
assert F(3,16)*F(8,5)==F(3,10)
assert F(1,4)-F(9,64)-F(1,256)==F(27,256)
assert F(3,4)-F(9,64)-F(1,256)==F(155,256)
assert F(1,2)-F(3,10)-F(1,256)>F(3,16)
assert F(3,32)**2<F(1,4)
assert F(3,16)**2<F(5,16)
assert F(3,4)/F(3,32)-F(1,2)==F(15,2)
assert F(1,4)/F(3,32)-F(1,2)==F(13,6)
assert F(15,2)*F(27,256)>F(3,4)
assert F(13,6)*F(155,256)>F(3,4)
assert 32*F(3,32)**2==F(9,32)
assert 1+F(3,4)-F(9,32)==F(47,32)
x=F(47,32)
assert 1+x+x*x/2+x*x*x/6>4
assert (F(12,25)*F(3,4)*4)**2>2
assert F(7,16)/F(3,16)-F(8,15)==F(9,5)
assert F(5,16)/F(3,16)-F(8,15)==F(17,15)
for h,t in [(4,2),(16,4),(64,8)]:
    lo=min(F(9,5)*t*(F(3,16)*h+F(1,4)),
           F(17,15)*t*(F(3,16)*h+F(3,4)))
    if h==4:
        assert lo>=F(17,5)
        assert 1+lo-F(9,8)*h>=-F(1,10)
        assert (F(12,25)*lo*F(9,10))**2>2
    else:
        assert 1+lo-F(9,8)*h>=0
        assert (F(12,25)*lo)**2>2
assert F(17,80)*8>=F(9,8)
assert F(1,4)-F(1,60)>=F(1,120)
print("All exact rational inequalities passed, including finite dyadic base blocks and uniform large-block bounds.")
