"""Exact all-mass uniform central-grid certificate. Requires SymPy.
Uses invariant moments, no floating point/LP/optimization.
Run from the directory containing verify_single_center97.py.
"""
import sympy as S
from verify_single_center97 import invariants, NODES, W, RAYS
from itertools import combinations
Q=S.Rational

def V(x,y): return S.Matrix(invariants(tuple(x)+tuple(y)))
def diag(x): return V(x,x)

def same(x,y):
    assert all(S.cancel(a-b)==0 for a,b in zip(x,y)),(x,y)

s,h,z=S.symbols('s h z'); u=Q(6,5)*s;t=s*s
v=NODES[0]
b0=sum((V(tuple(a+sg*b for a,b in zip(vv,ww))[:4],tuple(a+sg*b for a,b in zip(vv,ww))[4:]) for vv,ww in combinations(NODES,2) for sg in (-1,1)),S.zeros(12,1))
def second(x,y):
    line=tuple(a+z*b for a,b in zip(x,y))
    return S.Matrix([32*S.expand(p).coeff(z,2) for p in V(line[:4],line[4:])])
b1=second(W,v); b2=second(v,W);b3=30*diag((1,1,1,1))
base=[b0,b1,b2,b3];target=b0+t*b1+u*b2+t*u*b3
assert list(b0)==[0,0,0,0,0,0,0,288,768,0,3072,7680]
assert list(b1)==[288,192,192,10368,10368,4224,576,14976,29952,6144,86016,122880]
assert list(b2)==[0,0,0,0,0,0,0,288,576,96,3456,7680]
assert list(b3)==[480,360,360,12960,12960,5760,960,17280,34560,7680,92160,122880]
# Nonzero-sum rays normalized to common sum 1.
old=V((1,0,0,0),(Q(1,2),Q(1,2),0,0))*2304
new=V((1,0,0,0),(-Q(1,8),Q(3,8),Q(3,8),Q(3,8)))*Q(16384,27)
M=4608+7680*u+122880*t*(1+u)+Q(4352,27)
R=576+3072*t+1152*u+Q(448,9)
RR=72*(u+1)+Q(44,3);CC=192*u+Q(400,27);RC=Q(38,9);D=18-6*u+Q(7,9)
RA=1536;RRA=78;rad=Q(RRA,RA);MA=Q(RA**2,RRA)
m={2:(R-RA)/6,3:CC/8,4:(RR-RRA)/36,5:RC/48}
N=S.factor(m[4]**2-m[5]*m[3]);Den=S.factor(m[4]*m[2]-m[3]**2)
q=S.cancel(N/Den);p=S.cancel((m[5]-q*m[3])/m[4])
m[1]=S.cancel((m[3]-p*m[2])/q);m[0]=S.cancel((m[2]-p*m[1])/q);m[6]=S.cancel(p*m[5]+q*m[4]);M0=S.cancel(M-MA-m[0])
for j in range(5): assert S.cancel(m[j+2]-p*m[j+1]-q*m[j])==0

def positive_from_one(f):
    n,d=S.fraction(S.factor(f))
    for a in (n,d):
        c=S.Poly(a.subs(s,h+1),h).all_coeffs()
        assert all(x>0 for x in c),c
for f in (m[2],m[3],m[4],m[5],N,Den,M0):positive_from_one(f)
# The type-A two-by-two orbit has e2,e3,e4 as below.
def dvec(a,c,d):return S.Matrix([c*c,2*a*d,2*a*d,2*a**3,2*a**3,2*a*c,2*d,a*a,2*a*a,c,2*a,1])
A=MA*dvec(Q(3,8)-rad,Q(1,16)-rad/2,Q(1,256)-rad/16+rad**2/4)
B=dvec(Q(3,8)-6*z*z,Q(1,16)-3*z*z+8*z**3,Q(1,256)-Q(3,8)*z*z+2*z**3-3*z**4)
B=S.Matrix([sum(c*m[k[0]] for k,c in S.Poly(f,z).terms()) for f in B])
center=M0*diag((Q(1,4),)*4)
res=(target-old-new-A-B-center).applyfunc(S.factor);r=res[0]
positive_from_one(r)
same(res,S.Matrix([r,9*r/16-Q(1029,256),9*r/16-Q(741,256),-27*r/4-Q(9861,64),-27*r/4-Q(13029,64)]+[0]*7))
zeros=[((-3,-3,3,3),(-3,-3,3,3),Q(16813,22643712)),((-3,0,0,3),(-3,0,0,3),Q(1760,22113)),((-3,0,0,3),(-1,-1,1,1),Q(36,455)),((-2,0,0,2),(-1,-1,1,1),Q(297,1040)),((-3,1,1,1),(-3,1,1,1),r/64)]
same(res,sum((w*V(x,y) for x,y,w in zeros),S.zeros(12,1)))
# Bernstein middle control of t=9/16+(7/16)v,u=(6/5)v.
bridge=[
((-3,-2,-1,-1),(-3,-2,-1,-1),Q(1503608294313,1342979319185)),
((-3,-2,0,1),(-3,-2,0,1),Q(381662079466,9400855234295)),
((-3,-1,0,1),(-2,-1,-1,1),Q(1834888445478,9400855234295)),
((-3,-1,0,3),(-3,-1,0,3),Q(43396025345,5640513140577)),
((-3,-1,1,1),(-1,-1,-1,1),Q(391954217793,37603420937180)),
((-3,0,0,1),(-1,-1,0,0),Q(2724590613527,5640513140577)),
((-3,0,0,2),(-3,0,0,2),Q(399341767868,28202565702885)),
((-3,0,0,3),(-2,-1,1,2),Q(6813525978409,135372315373848)),
((-3,0,0,3),(-1,-1,1,1),Q(1718725156238,84607697108655)),
((-2,0,0,0),(-1,-1,0,0),Q(1081510466014898,28202565702885)),
((-1,-1,-1,-1),(-1,-1,-1,-1),Q(6997839347094,1880171046859)),
((-1,0,0,1),(-1,0,0,1),Q(639518764563365,15041368374872))]
assert all(w>0 for x,y,w in bridge)
same(sum((w*V(x,y) for x,y,w in bridge),S.zeros(12,1)),b0+Q(25,32)*b1+Q(3,5)*b2+Q(27,80)*b3)
same(sum((w*V(x,y) for x,y,w in RAYS),S.zeros(12,1)),b0+Q(9,16)*b1)
print('PASS: 4 target columns; positive quadrature recurrence; 12 all-mass identities; 12 exact Bernstein middle identities; positive shifted coefficients')
