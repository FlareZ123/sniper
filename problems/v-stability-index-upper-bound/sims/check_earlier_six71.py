#!/usr/bin/env python3
"""Exact all-j certificate for the earlier six-variable same-defect socle.
Each quantity is an integer affine expression a*j+b. Every inequality is
proved on j>=125 by checking its slope and value at 125. No samples needed.
"""
from dataclasses import dataclass
from itertools import product

J0 = 125

@dataclass(frozen=True)
class A:
    a: int = 0
    b: int = 0
    def __add__(self, x):
        x = lift(x); return A(self.a+x.a, self.b+x.b)
    __radd__ = __add__
    def __neg__(self): return A(-self.a, -self.b)
    def __sub__(self, x): return self + (-lift(x))
    def __rsub__(self, x): return lift(x) + (-self)
    def __mul__(self, n): return A(self.a*n, self.b*n)
    __rmul__ = __mul__
    def at(self,j): return self.a*j+self.b

def lift(x): return x if isinstance(x,A) else A(0,x)
checks = 0
def ge(x):
    global checks
    x=lift(x); assert x.a>=0 and x.at(J0)>=0, x
    checks += 1

def eq(x,y):
    global checks
    assert lift(x)==lift(y),(x,y)
    checks+=1

def ceildiv(x,y):return -((-x)//y)
def ceil_affine(n,d):
    c=ceildiv(n.at(J0),d.at(J0))
    ge(n-(c-1)*d-1);ge(c*d-n)
    return c

def floor_affine(n,d):
    c=n.at(J0)//d.at(J0)
    ge(n-c*d);ge((c+1)*d-n-1)
    return c

j=A(1,0);m=80*j+7;d=2*m;E=57*j+37
r=[lift(35),d-1,20*j+69,d-1,104*j-37,93*j-15]
q=[155*j-18,lift(1),78*j-4,lift(0),lift(4),lift(28)]
k=sum(q)+3
eq(k,233*j+14);eq(sum(r)-3*d+1,E)
for i in range(6):ge(r[i]);ge(d-1-r[i]);ge(q[i])
# A mixed-count product plus pure powers. To avoid products of affine terms,
# check the affine quantities obtained after cancelling d*s and d*t.
W=[(150*j+12,62*j-1),(lift(0),78*j+1),(155*j+13,78*j),(m-1,lift(0)),(150*j+13,62*j-1),(155*j+13,78*j+1)]
P=[(5*j,lift(0),16*j+1,lift(0),lift(1),lift(1)),
   (155*j-18,lift(2),lift(0),lift(0),lift(1),lift(28)),
   (lift(0),lift(0),lift(1),lift(0),lift(0),lift(0)),
   (75*j-8,lift(1),78*j-4,lift(1),lift(4),lift(14)),
   (5*j-1,lift(0),16*j+1,lift(0),lift(1),lift(1)),
   (lift(0),lift(0),lift(0),lift(0),lift(0),lift(0))]
# Expected signed slacks, each written explicitly as an affine function.
L=[(-1,20*j+3,3,36*j+15,0,j+16),
   (35,-1,9,4*j+11,38*j-2,15*j-16),
   (17,10*j+1,-1,4*j+13,43*j+6,0),
   (3,1,20*j+69,-1,24*j-43,13*j+7),
   (31,20*j+1,3,36*j+15,-1,j-13),
   (17,10*j+1,9,4*j+11,43*j-1,-1)]
for l,((s,t),p,w) in enumerate(zip(W,P,L)):
    ge(s);ge(t)
    for z in p:ge(z)
    eq(s+t+sum(p),k)
    # Multipliers of d in x-F-d*p are constant after cancellation.
    coef=[q[0]-s-p[0],q[1]-p[1],q[2]-t-p[2],q[3]-p[3],q[4]-p[4],q[5]-p[5]]
    rem=[r[0]+32*s,r[1]-2*s,r[2]+10*t,r[3]-2*t,r[4]-s-7*t,r[5]-29*s-t]
    for i,(c,b,z) in enumerate(zip(coef,rem,w)):
        assert c.a==0,(l,i,c)
        eq(c.b*d+b,z)
        if i==l:eq(z,-1)
        else:ge(z)
    eq(sum(w),E-1)
# Coordinate 4 forces t<m and coordinate 2 forces s<2m. Source 3
# forces t<=Tmax. This survives arbitrary increases in q[0].
Tmax=78*j+1
# (d-10)*(Tmax+1)-x3 = d*(Tmax+1-q3)-10*(Tmax+1)-r3 >0.
c=Tmax+1-q[2];assert c.a==0;ge(c.b*d-10*(Tmax+1)-r[2]-1)
S=[lift(0)]+[5*i*j+ceildiv(7*i-17,16) for i in range(1,17)]
T=[lift(0)]+[(16*l-2)*j+ceildiv(7*l-34,5) for l in range(1,6)]
eq(S[-1],m-1);eq(T[-1],Tmax)
for Pts,den,K,B in [(S,m,16,lift(17)),(T,m,5,10*j+34)]:
    for i,s in enumerate(Pts):
        ge(s);ge(den-1-s)
        if i:ge(s-Pts[i-1]-1)
        assert floor_affine(K*s+B,den)==i
        # First integer at which this plateau is reached.
        if i:ge(i*den-(K*(s-1)+B)-1)

bad=[];tables=[]
for h in range(2):
    table=[]
    for i,s0 in enumerate(S):
        row=[]
        for l,t in enumerate(T):
            s=s0+h*m
            c5=ceil_affine(s+7*t-r[4],d)
            c6=ceil_affine(29*s+t-r[5],d)
            gain=i+l+15*h-c5-c6
            row.append(gain)
            if gain>=3:bad.append((h,i,l,gain,c6))
        table.append(''.join(map(str,row)))
    tables.append(table)
assert bad==[(1,16,5,3,29)],bad
assert bad[0][-1]>q[5].b
for row in zip(*tables):print(*row)
print('all-j affine checks:',checks,'; exceptional corner:',bad[0])
