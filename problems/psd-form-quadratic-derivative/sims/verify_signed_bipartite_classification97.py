"""Exact arithmetic for the uniform signed bipartite classification (Agent 97)."""
from fractions import Fraction as Q

def moments(x,y,k,l,w):
    a=x*x if k==2 else 0
    b=y*y if l==2 else 0
    return tuple(w*t for t in (x**3,x*x*y,x*y*y,y**3,x*a,y*a,x*b,y*b))

rows=[(Q(69,32),1,1,2,Q(1024,69)),(0,1,0,2,Q(1184,69)),
      (1,0,1,0,Q(39,32)),(0,1,0,1,Q(7))]
assert all(w>0 and x>=0 and y>=0 and k<=1 and l<=2 for x,y,k,l,w in rows)
assert tuple(map(sum,zip(*(moments(*r) for r in rows))))==(150,69,32,39,0,0,32,32)

def coeffx(m,p,s):
    return ((3*m+12)*p*p-2*p*(2*m+4)+(1+s)*m
            +(1-p*p)*4*(m-1)-2*(1-p)*4*(m-1))
def coeffy(n,p,s):
    return -2*p*n+(1+s)*(2*n+4)-s*4*(n-1)

p,s=Q(5,12),Q(2089,1440)
# The expressions are affine in m and n, so 0 and 1 certify coefficients.
for m in (0,1):
    assert coeffx(m,p,s)==Q(160-81*m,1440)
for n in (0,1):
    assert coeffy(n,p,s)==Q(22472-2498*n,1440)
assert coeffx(2,p,s)==Q(-1,720) and Q(-81,1440)<0
assert coeffy(9,p,s)==Q(-1,144) and Q(-2498,1440)<0
p,s=Q(9,20),Q(27,20)
assert coeffx(1,p,s)==Q(-1,80)
for n in (0,1):
    assert coeffy(n,p,s)==Q(148-16*n,10)
assert coeffy(10,p,s)==Q(-6,5) and Q(-16,10)<0
print('PASS: K_(1,9) positive identity, two exact affine separator coefficient families and strict sign domains')
