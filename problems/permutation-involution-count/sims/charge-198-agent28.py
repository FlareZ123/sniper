from fractions import Fraction as F
from math import comb, factorial, prod

c = F(99,50)
B = {1:F(171,100),2:F(16,5),3:F(283,50),4:F(107,10)}
rows=[(1,[1,1],5,22,F(5,17)),(2,[1,3,1],1,3,F(1,6)),(3,[1,7,7,1],1,2,F(1,10)),(4,[1,15,35,15,1],7,12,F(1,16))]
for s,coef,a,b,x in rows:
    P=sum(v*x**i for i,v in enumerate(coef))
    assert 2**(s*b-a) <= B[s]**b
    assert P**b <= B[s]**b*x**a
    print('binary',s,B[s])
for b,charge in [(2,B[1]),(3,F(3)),(4,2*B[2]),(5,F(10)),(8,21*B[3]),(9,9*4*B[1]*3),(16,2520*B[4])]:
    assert charge<=c**(b-1),(b,charge)
    print('affine/small',b,charge)
for p in (7,11,13,17,19):
    assert p*(p-1)<=c**(p-1)
for b in range(5,10):
    o=4 if b==6 else 2
    i=1+3*comb(b,4)
    assert max(F(o),F(o*factorial(b),2*i*i))<=c**(b-1)
assert 36*11<=c**9 and F(12,11)<c
# |T|, outer order, lower involution count, degree; from Maroti Cor 1.4.
# M12 lower 12 follows since 11 divides its order, so its faithful
# conjugation action on a nonidentity involution class has >=11 points.
for order,o,i,b in [(60,2,6,6),(168,2,7,7),(168,2,7,8),(504,3,7,9),(5616,2,9,13),(20160,2,9,15),(360,4,7,10),(7920,1,9,11),(95040,2,12,12),(10200960,1,12,23),(244823040,1,13,24),(7920,1,9,12)]:
    assert max(F(o),F(o*order,i*i))<=c**(b-1),(order,b)
for b in range(5,23):
    assert b-1<=c**(b-1)
    assert F(b-1,36)*2**(b-1)<=c**(b-1)
# b >=24: b^(sqrt b) comparison follows from monotone log ratio.
assert 24**49 <= c**230
# Exceptions to 1+floor(log2 b)<=sqrt(b) for b>=23.
for b in [23,24,32,33,34,35]:
    assert b*prod(b-2**j for j in range(b.bit_length()-1))<=c**(b-1)
print('all exact rational checks passed')
