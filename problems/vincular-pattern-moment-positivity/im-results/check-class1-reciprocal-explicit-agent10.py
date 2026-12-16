from fractions import Fraction as F
q=F(1,1000);r=F(1,20)
assert 1/(1-2*q)<=1+3*q
assert (1+2*q)*(1+3*q)<=1+6*q
assert (1+6*q)/(2-q)<=F(3,5)
assert F(10,9)*3*(1+2*q)/(2-q)<=2
assert (1+2*q)/(1-q/2)<=1+3*q
assert (1+2*q)/( (1-q)**2*(2-q)*(1-2*q))<=1
assert 4*r/(1-q)<F(1,4)
assert 6*400/(1-20*q)<=2500
assert (1+2*q)**3<=1+8*q
assert F(8)/((1-2*q)*(1-q))<=10
assert 2+q/(1-q)<=3
assert 4*(40+330+60)<=2000
assert 1+100+14000+100<=15000
assert 4*15000+1000+120<=100000
assert 2*(F(1,2)*q+2)/(1-q)<5
assert F(1,10**7)*10**5==F(1,100)
assert 1-221*F(1,10**7)-100*F(1,10**7)**2>0
print("Explicit reciprocal threshold elementary constants pass.")
