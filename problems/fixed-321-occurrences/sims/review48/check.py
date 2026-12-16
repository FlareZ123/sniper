# Run prefix 25 8 > prefix8.txt and prefix 27 7 > prefix7.txt first.
from math import comb, factorial, prod
from fractions import Fraction
from cluster48 import full

def read(r):
    with open(f'prefix{r}.txt') as f:
        return [int(line.split()[2]) for line in f]

def subst_coeff(a,k,N):
    def b(x,y):
        if x>=0: return comb(x,y) if y<=x else 0
        return (-1)**y*comb(-x+y-1,y)
    return [sum(a[n]*b(k-2*n,i-n) for n in range(i+1)) for i in range(N+1)]

c8=read(8)
a=subst_coeff(c8,7,25)
print('r8 t^25 coefficient:',a[-1]); assert a[-1]==-2
c7=read(7)
a=subst_coeff(c7,12,27)
l7=[sum(a[i]*comb(i,j)*(-1)**(i-j) for i in range(j,28)) for j in range(28)]
assert l7[:6]==[0]*6
assert l7[6:]==[-3,-119,1079,-4095,9096,-13284,13397,-9341,4035,-189,-1516,1776,-1445,979,-515,131,80,-108,51,-7,-3,1]
rat=[Fraction(c7[n]*factorial(n+15)*factorial(n-7),factorial(2*n-7)) for n in range(7,23)]
delta=sum((-1)**(15-i)*comb(15,i)*v for i,v in enumerate(rat))
print('normalized finite diff:',delta); assert delta==-845552707743744000
for n,expected in [(5,194632160654131200000),(6,9809460896968212480000)]:
    nn=sum(l7[k+12]*k*prod(2*n+j for j in range(-6,k))*prod(n+j for j in range(k+1,16)) for k in range(-6,16))
    print('uncancelled numerator at',n,nn)
    assert nn==expected
K,T=full(8)
assert len(K)==374 and sum(K.values())==48647
assert [T(7,0)[i] for i in range(-12,16)]==l7
l8=[2,1,288,-2952,12748,-32128,53055,-59935,45521,-19231,-3306,14208,-15398,12222,-8479,5624,-3732,2393,-1292,440,22,-122,62,-9,-3,1]
assert [T(8,0)[i] for i in range(-8,18)]==l8 and len(T(8,0))==len(l8)
# Verify prefix counts against Lagrange coefficients, including n=0.
for r,counts in [(7,c7),(8,c8)]:
    for n,num in enumerate(counts):
        if not n:
            val=sum(T(r,0).values())
        else:
            val=0
            for k,l in T(r,0).items():
                # [x^n] C^k = k/n * binom(2n+k-1,n-1), valid for all integer k.
                u,v=2*n+k-1,n-1
                b=(comb(u,v) if v<=u else 0) if u>=0 else (-1)**v*comb(-u+v-1,v)
                val+=Fraction(l*k*b,n)
        assert val==num,(r,n,val,num)
print('Both independent state spaces and all arithmetic certificates agree.')
