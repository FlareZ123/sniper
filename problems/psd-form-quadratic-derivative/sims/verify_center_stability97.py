"""Exact certificates for relative-interior and deformation theorem (SymPy)."""
import sympy as S
import verify_center_all_mass97 as c
Q=S.Rational
anchor=[
((-3,-3,-1,-1),(-3,-3,-1,-1),Q(170124647,1369218363)),
((-3,-3,0,0),(-3,-3,0,0),Q(1356696869224,24954004665675)),
((-3,0,0,3),(-3,0,0,3),Q(249420321581,2994480559881)),
((-3,0,0,3),(-2,-1,1,2),Q(8855009,456406121)),
((-3,0,0,3),(-1,-1,1,1),Q(31462000,456406121)),
((-3,-2,-1,0),(-3,-2,-1,0),Q(33090608,20538275445)),
((-3,-1,-1,-1),(-3,-1,-1,-1),Q(1538256,456406121)),
((-3,-1,0,1),(-3,-1,0,1),Q(3111552,2282030605)),
((-3,-1,1,1),(-1,-1,-1,1),Q(381498,456406121)),
((-3,-1,1,2),(-1,-1,0,1),Q(9883616,456406121)),
((-2,0,0,0),(-1,-1,0,0),Q(21812437296,456406121)),
((-3,0,0,2),(-3,0,0,2),Q(18297888,11410153025))]
AM=S.Matrix.hstack(*[c.V(x,y) for x,y,w in anchor]);aw=S.Matrix([w for x,y,w in anchor]);assert AM*aw==c.b0+c.b1/4
assert all(w>0 for w in aw);assert AM.det()==834346545695276935938048000
BM=S.Matrix.hstack(*[c.V(x,y) for x,y,w in c.bridge]);a=Q(17,32)
B1=c.b0+(a+1)*c.b1/2+Q(3,5)*c.b2+a*Q(3,5)*c.b3
bw=BM.inv()*B1
assert BM.det()==-33535253028087099555840 and all(w>0 for w in bw)
assert BM*bw==B1
ZM=S.Matrix.hstack(*[c.V(x,y)[:5,0] for x,y,w in c.zeros]);assert ZM.det()==-247608990720
# Last seven coordinate inverse after off-diagonal difference removed.
M,R,RR,H,RH,D=S.symbols('M R RR H RH D')
last=[2*(3*M/128-R/4+RR/2+3*H/8-RH),2*(M/256-R/16+H/4+D),9*M/64-3*R/4+RR,2*(9*M/64-3*R/4+RR),M/16-R/2+H,3*M/4-2*R,M]
# Inverse formulas in proof.
l6,l7,l8,l9,l10,l11,l12=last
m=l12;r=3*m/8-l11/2;hh=l10-m/16+r/2;rr=l8-9*m/64+3*r/4;rh=3*m/128-r/4+rr/2+3*hh/8-l6/2;dd=l7/2-m/256+r/16-hh/4
assert all(S.expand(a-b)==0 for a,b in zip([m,r,rr,hh,rh,dd],[M,R,RR,H,RH,D]))
# Centered coordinate representation C = -S Q + 8 (abc-def).
s,a,b,d,e,f,g=S.symbols('s a b d e f g')
def block(a,b,c):return [s/4+a+b+c,s/4+a-b-c,s/4-a+b-c,s/4-a-b+c]
from verify_single_center97 import e as el
q=a*a+b*b+d*d-e*e-f*f-g*g
p=a*b*d-e*f*g
assert S.expand(el(block(a,b,d),3)-el(block(e,f,g),3)+s*q-8*p)==0
# Primitive linear-in-S polynomial: Q irreducible (rank six) and P not divisible by Q.
assert q.subs({a:1,b:1,d:1,e:S.sqrt(3),f:0,g:0})==0
assert p.subs({a:1,b:1,d:1,e:S.sqrt(3),f:0,g:0})==1
print('PASS: 12 positive full-rank anchor orbits; 12 positive full-rank revised bridge orbits; 5x5 residual rank; inverse moment map; centered cubic identity')
