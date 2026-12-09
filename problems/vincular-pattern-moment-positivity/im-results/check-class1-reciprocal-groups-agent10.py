from fractions import Fraction as F
def D(b,x):
    return (1+F((b-1)**2,b)*x*x/(1+(b-F(1,b))*x))/(b+1)
T=F(5,4)
assert D(4,T)==F(589,1820)<F(5,12)
assert D(4,T/4)==F(2449,11120)<F(1,4)
assert (1+T)/6<=F(5,12)
assert (1+T/5)/6<=F(1,4)
J=F(3,5)*(1+T)**2
for i in range(4): J*=F(3,2)/(1+4*(T-1)+i)
assert J==F(6561,51200)<F(1,6)
assert 2*(F(3,2)/5)**4<=F(1,12)
assert F(3,2)*3<=4*5
T=F(4,3)
J=F(27,32)*T*(2*T+3)/((8*T+3)*(3*T-2)*(3*T-1))
assert J==F(51,656)<F(2,25)
assert D(3,F(4,3))==F(187,492)<=F(5,12)*F(23,25)
assert D(3,F(4,9))==F(595,2124)<=F(97,200)*F(7,12)
assert D(3,F(4,27))==F(3115,12204)<=(F(1,2)-F(4,27)**2/8)*F(103,200)
assert F(1,2)-F(9,64)*F(4,81)**2>=F(1,3)
print("All reciprocal-group endpoint constants passed.")
