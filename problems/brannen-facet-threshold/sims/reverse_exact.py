from fractions import Fraction as F
from math import prod
assert F(13**2,16*10)>F(84,81)
assert 35<36 and 27**2<81*10
assert F(49,84)<F(9,10)
a=list(map(F,[1,2,3,5,100]))
A=sum(1/(2*x*prod(1-y*y/(x*x) for y in a if y!=x)) for x in a)
D=4*sum((i+1)*x for i,x in enumerate(a))
r=A*D/10
print('A=',A,'D=',D,'relative ratio=',r,'float=',float(r),'gap=',r-1)
assert r>1
assert F(D,10)<=2*sum(a)
print('All rational certificates passed.')
