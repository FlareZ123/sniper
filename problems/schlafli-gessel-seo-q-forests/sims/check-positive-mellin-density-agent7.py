from fractions import Fraction as F
from math import factorial

# Exact independent recurrence for shifted exponential-sum moments.
count=0
for p in (F(1,5),F(1,2),F(2,3),F(4,5),F(9,10)):
    mu=1/(1-p)
    a=[F(1)]
    for j in range(1,26):
        a.append(a[-1]/(1-p**j))
    for t in (-2*mu,-mu,F(0),mu/3,mu-F(1,100),mu,mu+F(1,100)):
        l=[F(0),mu-t]+[1/(j*(1-p**j)) for j in range(2,26)]
        b=[F(1)]
        for j in range(1,26):
            b.append(sum(k*l[k]*b[j-k] for k in range(1,j+1))/j)
            direct=sum(a[j-k]*(-t)**k/factorial(k) for k in range(j+1))
            assert b[j]==direct
            if t<mu: assert direct>0
            elif t==mu: assert direct>=0
            count+=1
        if t>mu: assert b[1]<0
print(f'{count} exact shifted-moment coefficient checks')

# Completion of square after weighting lattice atom j by exp(-ell*j/tau).
count=0
for d in (F(1,5),F(3,4),F(2)):
    for ell in (F(0),F(1,9),F(7,3)):
        for z in (F(-4,7),-d/2-ell/d,d/2-ell/d,F(3,2)):
            for m in range(-9,10):
                assert (z+m*d)**2/2-z*z/2+m*ell == ((z+ell/d+m*d)**2-(z+ell/d)**2)/2
                count+=1
print(f'{count} exact weighted Gaussian energy checks')
