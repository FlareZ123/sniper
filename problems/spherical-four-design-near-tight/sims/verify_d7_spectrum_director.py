from fractions import Fraction as F
from math import comb,isqrt
# Independent exact binomial coefficient intervals; Fourier coefficient of
# cos(theta)^j at m is 2^-j * binom(j,(j-m)/2), or zero by parity.
eps=F(18,35)
def c_bounds(m):
    p=sum((F(comb(2*j,j),4**j)*eps**j*F(comb(j,(j-m)//2),2**j)
           for j in range(m,49,2)),F(0))
    return p,p+eps**49/(1-eps)
def sqrt_bounds(x):
    scale=10**12
    a=isqrt(x.numerator*scale**2//x.denominator)
    return F(a,scale),F(a+1,scale)
c0lo,c0hi=c_bounds(0); c1lo,c1hi=c_bounds(1)
hlo,hhi=sqrt_bounds(F(10))
alo,ahi=sqrt_bounds(F(350,17))
faclo,fachi=F(333,7)/hhi,F(333,7)/hlo
f0lo,f0hi=sqrt_bounds(1/(1-eps)); fplo,fphi=sqrt_bounds(1/(1+eps))
Hlo,Hhi=faclo*c0lo,fachi*c0hi
Mhi=2*fachi*c1hi
Ehi=fachi*((f0hi+fphi)/2-c0lo)
assert F(4537,1000)<alo<=ahi<F(4538,1000)
assert F(15922,1000)<Hlo<=Hhi<F(15923,1000)
assert Mhi<F(4452,1000)
assert Ehi<F(984,1000)
# Enclosures for the 7 high-negative, 29 other and at least 13 top eigenvalues.
assert (alo-1-Hhi-Ehi)/2 > -F(669,100)
assert (ahi-1-Hlo)/2 < -F(619,100)
assert (alo-1-Mhi-Ehi)/2 > -1
assert (ahi-1)/2 < F(177,100)
assert (alo-1-Ehi)/2 > F(127,100)
# Integer-scaled PSD q(A) on the centered space.
qk=(1400+669)*(177-1400)
D=37*(669*177-140000)-qk
assert qk==-2530387 and D==1731668
allowed={e:[c for c in range(15) if abs(-370000*c-1820400*e-qk)<=D] for e in [0,1]}
assert allowed=={0:list(range(3,12)),1:list(range(7))}
# Compress A to centered e_v and centered A e_v. 37G and 37H are
# [[36,-14],[-14,322]] and [[-14,322],[322,74m-2744]].
L11,L12,L22=-1400+669*36,32200-669*14,669*322-274400
U11,U12,U22=1400+177*36,-32200-177*14,177*322+274400
assert (L11*7400,L11*L22-L12**2)==(167861600,-1859339244)
assert (-U11*7400,U11*U22-U12**2)==(-57512800,1373030484)
assert [m for m in range(92) if 167861600*m-1859339244>=0 and 1373030484-57512800*m>=0]==list(range(12,24))
print('PASS: exact Fourier enclosures, Weyl intervals, common-neighbor and local triangle bounds')
for name,x in [('alpha low',alo),('alpha high',ahi),('H low',Hlo),('H high',Hhi),('M upper',Mhi),('E upper',Ehi)]:
    print(name,float(x))
