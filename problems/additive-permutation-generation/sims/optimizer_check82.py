from fractions import Fraction as Q
from math import comb, factorial
# Independent exact reconstruction of A47's degree-10 certificate.
A=[6933502552,5937728634,7136376541,1758127658,7923722665,-46327560096,101007837954,-161228350504,146660348751,-64919712584,10839616875]
a=[Q(x,10**10) for x in A]
def mul(p,q):
    z=[Q(0)]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): z[i+j]+=x*y
    return z
f=[Q(0)]*22
g=[Q(0)]*22
for i,ai in enumerate(a):
    for j,aj in enumerate(a):
        f[i+j+1]+=ai*aj*Q(factorial(i)*factorial(j),factorial(i+j+1))
        for k in range(j+1):
            c=ai*aj*comb(j,k)/Q(i+k+1)
            for l in range(i+k+2): g[j-k+l]+=c*comb(i+k+1,l)*(-1)**l
m=[x/2 for x in mul(a,[x+2*y for x,y in zip(f,g)])]
assert len(m)==32

def quarter_bernstein(p,q):
    # Substitute t=(q+u)/4, then power-to-Bernstein, entirely independently of de Casteljau.
    d=len(p)-1
    sub=[sum(p[j]*comb(j,i)*Q(q**(j-i),4**j) for j in range(i,d+1)) for i in range(d+1)]
    return [sum(sub[j]*Q(comb(i,j),comb(d,j)) for j in range(i+1)) for i in range(d+1)]
bs_a=[x for q in range(4) for x in quarter_bernstein(a,q)]
bs_m=[x for q in range(4) for x in quarter_bernstein(m,q)]
eps=Q(1,250000); R=Q(1,2000)
assert min(bs_a)>Q(2,3) and max(bs_a)<Q(19,12)
assert max(abs(x-1) for x in bs_m)<eps
assert 52*(eps+(1+eps)*Q(9,2)*R**2/(1-3*R))<R
assert 52*3*(1+eps)*(1/(1-3*R)-1)<Q(1,4)
print('PASS: independent exact positivity, 128 quarter residual coefficients, two contraction comparisons')
print('Diagnostic maximum residual coefficient:', float(max(abs(x-1) for x in bs_m)))
