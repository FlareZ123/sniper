"""Exact rational certificate for the finite small-degree part.
No floating point or numerical roots are used.
"""
from fractions import Fraction
from math import factorial, ceil

def moments(n, cap):
    # Monic polynomial obtained from Legendre's explicit formula.
    degree=n//2
    raw=[Fraction((-1)**j*factorial(2*n-2*j),factorial(j)*factorial(n-j)*factorial(n-2*j)) for j in range(degree+1)]
    coeff=[x/raw[0] for x in raw]
    sums=[Fraction(degree)]
    for k in range(1,cap+1):
        if k<=degree:
            val=-sum(coeff[j]*sums[k-j] for j in range(1,k))-k*coeff[k]
        else:
            val=-sum(coeff[j]*sums[k-j] for j in range(1,degree+1))
        sums.append(val)
    return [Fraction(n)]+[2*sums[k] for k in range(1,cap+1)]

count=0
for n in range(1,20):
    # The bound sin(theta_1)>3/(2n+1), n>=2, makes
    # c_k positive term by term for k >= ceil((2n+1)^2/18).
    cap=((2*n+1)**2+17)//18-1 if n>=2 else 1
    mm=moments(n,cap)
    for k in range(1,cap+1):
        c=(2*k-1)*mm[k-1]-2*k*mm[k]
        assert c>0,(n,k,c)
        count+=1
    print('degree',n,'checked through',cap)
print('PASS: all',count,'exact rational coefficient signs are positive')
