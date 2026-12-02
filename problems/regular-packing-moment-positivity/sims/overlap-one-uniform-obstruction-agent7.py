from fractions import Fraction as F
from math import comb, factorial

def moment(s,j):
    if s==0: return F(1 if j==0 else 0)
    return F(factorial(2*j)*sum((-1)**(s-l)*comb(s,l)*l**(2*j+s) for l in range(s+1)),factorial(2*j+s))

def taylor(s,d,N):
    return sum(((-1)**j*d**(2*j)*moment(s,j)/factorial(j) for j in range(N+1)),F(0))

def bound(tau,d):
    lower=upper=F(0)
    for s in range(7):
        c=(-tau)**s*comb(6,s)
        lo=taylor(s,d,159); hi=taylor(s,d,160)
        assert lo<=hi
        lower+=c*(lo if c>=0 else hi)
        upper+=c*(hi if c>=0 else lo)
    return lower,upper

for tau,d,lo,hi in [(F(109,250),F(1),F(-49,1000),F(-48,1000)),(F(77,200),F(9,10),F(-726,1000000),F(-725,1000000)),(F(2,5),F(9,10),F(-16,1000),F(-14,1000))]:
    a,b=bound(tau,d)
    assert lo<a<=b<hi
    print(tau,d,'PASS',lo,hi,'width<1e-40',b-a<F(1,10**40))
assert F(32,33075)/(1-F(4,405))<F(1,1000)
assert 1+4+F(8,9)+F(32,675)+F(1,1000)-F(91,15)<0
print('Integrated limiting sign: PASS')
