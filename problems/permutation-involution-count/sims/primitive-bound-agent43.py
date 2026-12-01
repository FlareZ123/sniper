from fractions import Fraction as F
from math import isqrt, factorial
P=[1]+[0]*299
for j in range(1,len(P)):
    for n in range(j,len(P)):P[n]+=P[n-j]
S=10**10
def sqrthi(x):
    x=F(x)
    return F(isqrt((x.numerator*S*S)//x.denominator)+1,S)
def fail(n,a,z,b):
    s=max(2,(n+5)//6); w=z**s*sqrthi(P[n])+sqrthi(F(1,n))
    if b==0:return w>1
    return (w*w*a**n)**4>F(9,2)**(b*n)
for a,z,b,c in [(F(1),F(5,12),0,30),(F(2),F(71,100),2,126),(F(3),F(58,100),3,72),(F(9,2),F(1,2),4,60)]:
    fails=[n for n in range(2,300) if fail(n,a,z,b)]
    assert max(fails)==c
    print(b,len(fails),max(fails))
for a,z,b,cut in [(F(2),F(71,100),2,12),(F(3),F(58,100),3,5),(F(9,2),F(1,2),4,3)]:
    e=[F(1),F(1)];o=[F(0),F(0)];fails=[]
    for n in range(2,100):
        e.append(e[n-1]+(n-1)*z*o[n-2])
        o.append(o[n-1]+(n-1)*z*e[n-2])
        w2=max((e[n]+o[n])**2/factorial(n),2*e[n]**2/factorial(n),2*o[n]**2/factorial(n))
        if (w2*a**n)**4>F(9,2)**(b*n):fails.append(n)
    assert max(fails)==cut
    print('natural',b,fails)
