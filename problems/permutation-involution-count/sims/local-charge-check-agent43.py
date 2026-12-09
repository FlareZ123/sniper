"""Exact arithmetic certificate for the numerical charges in the involution bound."""
from fractions import Fraction as F
from math import factorial, comb
B={1:F(171,100),2:F(16,5),3:F(6),4:F(12)}
rows=[(1,5,22,F(5,17),[1,1]),(2,1,3,F(1,6),[1,3,1]),(3,1,2,F(1,10),[1,7,7,1]),(4,1,2,F(1,20),[1,15,35,15,1])]
for r,a,b,x,coeff in rows:
    poly=sum(c*x**j for j,c in enumerate(coeff))
    assert F(2)**(r*b-a)<=B[r]**b
    assert poly**b/x**a<=B[r]**b
    print('translation bound',r,B[r])
for m in range(5,10):
    out=4 if m==6 else 2
    lo=1+3*comb(m,4)
    cost=max(F(out),F(out*factorial(m),2*lo*lo))
    assert cost<=2**(m-1)
    print('alternating',m,cost)
assert 36*11<=2**9
def involution_lb(order):
    m=1
    while factorial(m)<order:m+=1
    return m+1
for name,b,order,out in [('PSL2(5)',6,60,2),('PSL3(2)',7,168,2),('PSL2(7)',8,168,2),('PSL2(8)',9,504,3),('PSL3(3)',13,5616,2),('PSL4(2)',15,20160,2),('A6 (degree ten)',10,360,4),('M11',11,7920,1),('M12',12,95040,2),('M23',23,10200960,1),('M24',24,244823040,1),('M11 (degree twelve)',12,7920,1)]:
    lo=involution_lb(order)
    cost=max(F(out),F(out*order,lo**2))
    assert cost<=2**(b-1),(name,cost)
    print(name,b,'i>=',lo,'cost^2<=',cost)
assert max(F(2),F(2*168,involution_lb(168)**2))<=21
assert max(F(2),F(2*20160,involution_lb(20160)**2))<=2520
for name,b,cost in [('C2',2,B[1]),('S3',3,F(4)),('S4',4,2*B[2]),('AGL1(5)',5,F(12)),('AGL3(2)',8,21*B[3]),('AGammaL1(8)',8,21*B[3]),('AGL2(3)',9,9*4*B[1]*4),('AGL4(2)',16,2520*B[4]),('2^4:A7',16,2520*B[4])]:
    assert cost<=2**(b-1),(name,cost)
    print(name,b,'cost^2<=',cost)
assert B[1]**2<3
print('all numerical charges PASS')
