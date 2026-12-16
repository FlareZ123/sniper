"""Exact scalar budgets for the mixed-pair global rank-step sign theorem.
No sampling, no numerical root calculations; all comparisons are rational.
"""
from fractions import Fraction as F

th = F(3,20)
L = lambda k: F(k)*(1-k*k*th**2/6)
lo,hi=F(8,9),F(9,8)
assert F(22,7)/21 < th
assert F(199,200)*F(109,120)*(1-th**2/2)>lo
assert F(199,200)*(F(1,2)+F(2,5)/14-F(3,40)/14**2)>F(1,2)
assert F(3,4)/(1-th**2/2)<F(4,5)
assert F(2,3)/(1-th**2/2)<F(7,10)
assert 2+F(9,20)+F(13,100)+F(1,2)==F(77,25)
assert hi/196<F(1,100)
T=lambda n:4*F(9,20)**n
assert T(22)+T(21)<F(1,10**5)
assert T(22)+T(19)<F(1,10**5)
assert T(22)+T(10)<F(1,500)
assert F(99,100)*L(2)-F(1,10**5)>F(19,10)
assert F(99,100)*L(3)-F(1,10**5)>F(19,10)
assert (3+F(1,10**5))/(F(99,100)*2*(1-th**2/2)-F(1,10**5))<F(8,5)
assert (2+F(1,10**5))/(F(99,100)-F(1,10**5))<F(21,10)
assert 8+F(1,10**5)<F(801,100)
for m in range(11):
    assert (F(99,100)*L(m+2)-F(1,500))/(1+F(1,10**5)) > F(49,50)*L(m+2)-F(1,500)>0
p=lambda k:L(k)/4-F(1,2)
reserve2=p(5)*L(6)+lo*p(4)*L(5)
negative2=hi**5/2+F(77,100)*hi**4
reserve3=p(6)*L(6)+lo*p(5)*L(5)
negative3=hi**5/4
assert p(4)>0 and p(5)>0 and p(6)>0
assert 2*negative2<reserve2 and 2*negative3<reserve3
assert F(77,25)+2*hi<6
assert 2*F(1,100)**19 < F(19,20)/100
assert F(16,5)/F(99,100)<F(13,4)
assert F(128,25)/F(99,100)<F(21,4)
def core(r):
    return sum((F(1) if m==0 else (1-r)**2*L(m+1))*(F(49,50)*L(m+2)-F(1,500))*lo**m for m in range(11))
assert F(99,100)*core(F(1,3))>56
assert F(99,100)*core(F(1,2))>32
old=F(99,200)*(p(5)*L(6)/hi**5+p(4)*L(5)/hi**4)
assert old*6>F(801,100)
assert F(449,1800)<F(1,4) and 3*F(5,2)**2>2*(F(5,2)+2)
assert F(15,64)<F(1,4) and 2*4**2>2*(4+2)
assert F(20,81)<F(1,4) and 9**2>2*(9+2)
assert F(1,14)*(2+F(1,14)**2)/(1-F(1,14))**2<F(1,4) and 13>6
upper=F(1,2)-F(1,256)-F(1,64)*(6+F(13,2))
assert upper==F(77,256)>0
Amin=F(8,3); Eover=F(33,64)
assert (F(11,3)-F(7,2))/(F(11,3)-1)**2==F(3,128)
assert (5-F(7,2))/16>F(3,128)
assert (F(11,3)-3)/(F(11,3)-1)**2>F(7,81)
assert F(11,3)/(F(11,3)-1)**2==Eover
pos1=F(7,10)/56+F(1,3)**4*Eover*F(21,10)/56+F(1,3)**11*21/Amin**4
pos2=F(4,5)/32+F(1,2)**4*Eover*F(21,10)/32+F(1,2)**11*21/Amin**4
assert pos1<F(3,128) and pos2<F(7,81)
print('PASS exact mixed-root scalar budgets')
print('core margins (56,32):',float(F(99,100)*core(F(1,3))),float(F(99,100)*core(F(1,2))))
print('outer compensation ratios:',float(negative2/reserve2),float(negative3/reserve3))
print('upper sign margin:',float(upper),'lower positive bounds:',float(pos1),float(pos2))
