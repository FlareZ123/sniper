"""Exact replay of four-cycle coefficient and moment elimination identities.
Requires sympy. All symbolic calculations are over Q or finite fields; no numerics.
"""
from itertools import product
from math import factorial, prod
import sympy as s

d, r = s.symbols('d r')
x = s.symbols('a b c e')
J = s.diag(1, -1)
def M(a):
    return s.Matrix([[a,-1],[a*(a-1),-a]])
F = s.expand(s.trace(M(x[0])*J*M(x[1])*J*M(x[2])*J*M(x[3])*J))
q = 8*d*d-8*d+1

def phi(v):
    return s.expand(F.subs(dict(zip(x,v)), simultaneous=True))

def red(f):
    return s.rem(s.expand(f),q,d).expand()

def eq(a,b):
    assert s.expand(a-b)==0,(a,b)

# Independent expansion of cycle edge choices verifies the weighted matrix
# coefficient, including exponent zero and factorial falling to zero.
def direct(v):
    val=0
    for bits in product(range(2),repeat=4):
        term=(-1)**sum(bits)
        for i in range(4):
            j=1-bits[i]+bits[i-1]
            term*=(-1)**(j*(i%2))*prod(v[i]-k for k in range(j))
        val+=term
    return val
# Check as a polynomial, not just pointwise.
eq(F,direct(x))
eq(phi([d]*4),2*d*d*q)
eq(phi([d-1,d-1,d,d]),2*d*(d-1)*(8*d*d-16*d+7))
eq(phi([d-1,d,d-1,d]),2*(d-1)*(8*d**3-16*d*d+9*d-2))
eq(phi([d]*4).subs(d,s.Rational(3,4)),-s.Rational(9,16))
eq(phi([d-1,d,d-1,d]).subs(d,s.Rational(5,4)),-s.Rational(1,16))
print('weighted coefficient expansion and saturation identities: OK')

# The scale d*(d+1)...(d+r) makes each high-coordinate term's
# multiplier d for deficit zero and d+r for deficit one.
profiles=[[r+1,0,0,0],[r,1,0,0],[r,0,1,0]]
def ab(delta,parity):
    e=[d-t for t in delta]
    A=red(phi(e)); B=0
    for i,t in enumerate(delta):
        if t not in [0,1]: continue
        v=e[:];v[i]+=r
        B+=(-1)**(parity*(i%2))*(d if t==0 else d+r)*phi(v)
    return A,red(B)

A0=r*(6*d-1)*(r+1)/2
A1=r*(2*d*r+2*d-r-2)/2
A2=-r*(2*d*r+2*d-3*r-1)/2
B0=r*(r+1)*(d*r*r+d*r+8*d-1)
B1=r*(2*d*r**3+4*d*r*r+2*d*r-4*d+r*r-3*r)/2
B2=r*(r-1)*(d*r*r+3*d*r+4*d+r**3-r*r-r-1)
for delta,A,B in zip(profiles,[A0,A1,A2],[B0,B1,B2]):
    a,b=ab(delta,0);eq(a,A);eq(b,B)
odd0=d*r*(r-1)*(r+1)*(r+2)
odd1=r*(r-1)*(2*d*r*r-2*d*r-4*d-r)/2
eq(ab(profiles[0],1)[1],odd0)
eq(ab(profiles[1],1)[1],odd1)
P=8*d*r**3+24*d*r*r-20*d*r-16*d-r**3-3*r*r+4*r+3
Q=6*d*r**4-8*d*r**3+10*d*r*r-4*d*r-8*d-r**4+r**3-2*r*r+1
eq(red(A0*B1-B0*A1),r*r*(r+1)*P/4)
eq(red(A0*B2-B0*A2),r*r*(r+1)*Q/2)
# Common vanishing forces p=2521; all admissible d,r then excluded.
eq(2*red(s.resultant(P,Q,r)),15987294*d-2341285)
eq(s.resultant(q,15987294*d-2341285,d),-4*2521)
assert s.isprime(2521)
assert [dd for dd in range(4,(2521+3)//4+1) if 2521>4*dd-3 and int(q.subs(d,dd))%2521==0]==[262]
assert s.gcd(s.Poly(P.subs(d,262),r,modulus=2521),s.Poly(Q.subs(d,262),r,modulus=2521))==s.Poly(r+732,r,modulus=2521)
assert not any((rr+732)%2521==0 for rr in range(2,262,2))
print('middle-moment identities and exceptional prime 2521: OK')
# Last moment r=d: first profile inadmissible. Use profiles 1 and 2.
eq(red(odd1.subs(r,d)),red(-21*d*d*(d-1)/8))
eq(red((A1*B2-B1*A2).subs(r,d)),-(292*d-31)/4096)
eq(abs(s.resultant(q,292*d-31,d)),8*17*151)
for p in [17,151]: assert s.isprime(p)
assert [(p,dd) for p in [17,151] for dd in range(4,(p+3)//4+1)
        if dd%2==0 and p>4*dd-3 and int(q.subs(d,dd))%p==0 and (292*dd-31)%p==0]==[(151,12)]

def modular_ab(dd,rr,delta,p):
    e=[dd-t for t in delta]
    A=int(phi(e))%p; B=0
    for i,t in enumerate(delta):
        if t>=rr:continue
        v=e[:];v[i]+=rr
        B+=(-1)**(rr*(i%2))*int(phi(v))*pow(prod(range(e[i]+1,e[i]+rr+1))%p,-1,p)
    return A,B%p
u=modular_ab(12,12,[12,1,0,0],151)
v=modular_ab(12,12,[11,2,0,0],151)
assert u==(127,75) and v==(22,54)
assert (u[0]*v[1]-u[1]*v[0])%151==74
print('last-moment identities and exceptional prime 151: OK')
for k,p in [(5,97),(10,577)]:
    assert int(q.subs(d,k-1))==p and s.isprime(p) and (p-1)%k!=0
print('root-of-unity orbit contradictions: OK')
