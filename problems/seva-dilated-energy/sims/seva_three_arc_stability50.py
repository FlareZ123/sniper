"""Exact first-variation sign certificate; replay after the three-arc theorem."""
from fractions import Fraction as F
from itertools import product
from collections import Counter
from seva_three_arc50 import generate, E
C=[F(x,10**9) for x in [107595387,438579088,502135147,1074618136]]
rho=F(3,10**8);eta=F(1,1000)
def ev(q):return q[0]+sum(a*b for a,b in zip(q[1:],C))
# Prior local theorem gives distance <=20*norm(gradient at C).
g=[sum(F(w,16)*max(0,ev(q))**2*q[i+1] for w,*q in generate()) for i in range(4)]
assert 400*sum(x*x for x in g)<rho*rho
# V(t)=sum w(t-L(C))_+^2; periodized triple convolutions.
forms=Counter()
for i,j,k in product(range(6),repeat=3):
    s=(-1)**(i+j+k)
    for h in range(-5,6):
        q=tuple(E[i][r]+2*E[j][r]-2*E[k][r]-3*h*(r==0) for r in range(5))
        forms[q]-=F(s,4)
        q=tuple(F(E[i][r]-E[j][r]+2*E[k][r]-3*h*(r==0),2) for r in range(5))
        forms[q]-=2*s
forms={q:w for q,w in forms.items() if w}
qv=sorted((ev(q),q,w) for q,w in forms.items())
# On each breakpoint interval store the exact quadratic polynomial.
p=[F(0)]*3;last=F(0);pieces=[]
for t,q,w in qv:
    if t>3:break
    if t>last:pieces.append((last,t,*p));last=t
    p[0]+=w;p[1]-=2*w*t;p[2]+=w*t*t
if last<3:pieces.append((last,F(3),*p))
assert len(forms)==3798 and len(pieces)==504
ends=[ev(q) for q in E]
def value(t):
    for l,r,a,b,c in pieces:
        if l<=t<=r:return a*t*t+b*t+c
    raise Exception(t)
assert value(F(0))==value(F(3))
# L1 difference <= sum endpoint displacements <=12*rho.
assert sum(sum(map(abs,q[1:])) for q in E)==12
errV=144*rho
# (t-L)_+ is 1-Lipschitz. Bound derivative change uniformly.
errD=2*sum(abs(w)*sum(map(abs,q[1:]))*rho for q,w in forms.items())
assert errD==F(10197,12500000)
assert 4*rho<eta
lev=value(F(0))
# On doubled endpoint strips the derivative has correct sign and modulus >1.
for i,t in enumerate(ends):
    L=t-2*eta;U=t+2*eta;vals=[]
    for shift in (-3,0,3):
        for l,r,a,b,c in pieces:
            low=max(l,L-shift);high=min(r,U-shift)
            if low<=high:vals.extend([(-1)**i*(2*a*s+b) for s in (low,high)])
    assert min(vals)>1+errD
    print('derivative strip',i,'min',min(vals))
# In the complementary cores, exact quadratic extrema give a strict margin.
for i in range(6):
    L=ends[i]+eta;U=(ends[i+1] if i<5 else F(3))-eta;vals=[]
    assert L<U
    for l,r,a,b,c in pieces:
        low=max(l,L);high=min(r,U)
        if low>high:continue
        pts=[low,high]
        if a and low<-b/(2*a)<high:pts.append(-b/(2*a))
        vals.extend([(-1)**i*(a*s*s+b*s+c-lev) for s in pts])
    assert min(vals)>2*errV+eta
    print('core',i,'min',min(vals))
print('PASS strict first variation; forms',len(forms),'pieces',len(pieces),'errV',errV,'errD',errD)
