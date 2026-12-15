from fractions import Fraction as F
from math import factorial

# Exact upper Taylor bound, with geometric tail after term N.
def exp_upper(x, N=20):
    assert 0 <= x < N+2
    return sum((x**k / factorial(k) for k in range(N+1)), F(0)) + x**(N+1)/factorial(N+1)/(1-x/F(N+2))

x = [F(i,4) for i in range(2,7)]
p = [F(11,20), F(2,5), F(13,50), F(4,25), F(9,100)]
E = [F(5,8)*(y*y+y/10)-F(10,81)*(y-F(1,10)) for y in (v+F(1,2) for v in x)]
for v, e in zip(p,E):
    assert v*exp_upper(e) < 1
    print('exp lower', v, 'E', e)
C = [(F(4,5)*v-F(13,100))*u for v,u in zip(x,p)]
assert C[0] < C[1] and C[1] > C[2] > C[3] > C[4] > 0
neg = (25 + F(3072,40))/3047
pos = sum(C)/16-max(C)/40
assert neg < pos
assert F(13,14)*(F(2,3)-F(5,56)) > F(8,15)
assert 1+F(15,8)*F(161,10)*F(5,7) < 23
assert F(101*102,39*200) < F(4,3)
assert F(16,200)*54 < 23
assert F(20,189) < F(1,9)
assert F(23,28)*F(5,9) > F(9,20)
assert F(64,200)*(1+F(100,63)*F(197,8)) < 23
assert F(40,693) < F(3,50)
assert F(51,56)*(F(2,3)-F(3,50)) > F(11,20)
assert F(100,200)*(1+F(100,77)*F(61,2)) < 23
assert F(10,7)**2 > 2*F(201,200)
assert F(7,5)**2 < 2
assert F(207,200) < F(25,24)
assert F(1,8)+F(1,1000)<F(13,100)
print('C =', C, 'negative budget', neg, 'positive budget', pos)
print('All exact scalar certificates passed')
