"""Exact rational constants for the rotational proof; no external libraries."""
from fractions import Fraction as F
from math import factorial

def atan_bracket(x, n):
    s = sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n)), F(0))
    t = s + (-1)**n*x**(2*n+1)/F(2*n+1)
    return min(s,t), max(s,t)

def trig_bracket(x, n, sine):
    e = 1 if sine else 0
    s = sum(((-1)**j*x**(2*j+e)/factorial(2*j+e) for j in range(n)), F(0))
    t = s + (-1)**n*x**(2*n+e)/factorial(2*n+e)
    return min(s,t), max(s,t)

# Machin identity pi=16 atan(1/5)-4 atan(1/239).
a,b = atan_bracket(F(1,5), 10)
c,d = atan_bracket(F(1,239), 4)
lo,hi = 16*a-4*d,16*b-4*c
assert F(314159,100000) < lo < hi < F(314160,100000)
lo,hi = F(314159,700000),F(314160,700000)
sl=F(4338,10000); s3l=F(974,1000); cot3l=F(228,1000); tan2u=F(1255,1000)
# Alternating terms decrease on these arguments. Sine increases, cosine decreases.
assert trig_bracket(lo,8,True)[0] > sl
assert trig_bracket(3*lo,8,True)[0] > s3l
assert trig_bracket(3*hi,8,False)[0] / trig_bracket(3*hi,8,True)[1] > cot3l
assert trig_bracket(2*hi,8,True)[1] / trig_bracket(2*hi,8,False)[0] < tan2u
x=F(49,50)
B=(2/s3l-2*cot3l+2*x*tan2u)/(7*sl)
B2=8*(1+x)/(49*x*x*sl*sl)
assert 5*B*B < 9 and 5*B2 < 9
assert B < F(1337,1000) and B2 < F(1338,1000)**2
assert 5*F(1338,1000)**2 < 9
c=F(751,800)
B9=(2+c+1/c)/(F(157,50)*(1-F(49,2400))*(1-F(49,3200)))
assert B9 < F(4,3)
print('PASS: exact pi/trigonometric brackets; B7=',B,'B7prime_squared=',B2,'B9=',B9)
