from math import comb
from fractions import Fraction
from itertools import product

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def h(j, sizes):
    m=sum(sizes)+1
    return C(m,2*j)-sum(C(s+1,i)*C(m-s-1,2*j-i)
                        for s in sizes for i in range(j+1,min(s+1,2*j)+1))

def L(t, sizes):
    return sum(__import__('math').prod(C(s+x-1,x) for s,x in zip(sizes,xs))
               for xs in product(range(t+1),repeat=len(sizes)) if sum(xs)<=2*t)

for sizes in product(range(1,5),repeat=3):
    n=sum(sizes)
    ls=[L(t,sizes) for t in range(n+1)]
    for j in range(n+1):
        assert h(j,sizes)==sum((-1)**i*C(n+1,i)*ls[j-i] for i in range(j+1))
print('64 small direct counts, all numerator coefficients PASS')

# First 19 coefficients, counted from omissions in the two smaller classes.
def tail(k):
    j=564-k
    return sum(C(3,i)*C(561,l)*C(600,2*j-(564-i-l)-e)
               for e in (0,1) for i in range(min(3,k)+1)
               for l in range(max(0,561-j+e),min(561,k-i)+1)
               if 3-i+e<=j and e+564-i-l<=2*j)

hs=[h(j,(3,561,600)) for j in range(565)]
assert hs[0]==1 and hs[1]==340083 and hs[-1]==C(601,564)>0
assert all(hs[564-k]==tail(k) for k in range(19))
d=564;p=-481;q=d*d
A0=sum(hs[d-k]*p**k*q**(d-k) for k in range(d+1))
A1=sum(k*hs[d-k]*p**(k-1)*q**(d-k) for k in range(1,d+1))
A2=sum(k*(k-1)*hs[d-k]*p**(k-2)*q**(d-k) for k in range(2,d+1))
assert A0>0 and A1>0 and A2>0 and A1*A1-A0*A2<0
print('A2 sign PASS, absolute bit lengths',*[abs(i).bit_length() for i in (A0,A1,A2,A1*A1-A0*A2)])

H=hs[-1]; D=1000*H
co=[0]+[(-1)**i*tail(i)*H**(i-1) for i in range(1,19)]
M=[564]
for k in range(1,19):
    M.append(-k*co[k]-sum(co[i]*M[k-i] for i in range(1,k)))
z=[0,-20,1200,-22050,173974,-657448,1116551,-343920,-1170359,1000000]
S=sum(z[i]*z[j]*M[i+j]*D**(18-i-j) for i in range(10) for j in range(10))
assert S<0 and S.bit_length()==3720
print('19-coefficient Hankel certificate PASS; negative numerator bit length',S.bit_length())
