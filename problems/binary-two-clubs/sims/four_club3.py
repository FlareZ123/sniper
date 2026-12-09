#!/usr/bin/env python3
"""Exact certificate for the binary full-rank 4-club obstruction (Agent 3).
No third-party packages, no ambient dimension cutoff. Laurent and quadratic
quotient identities are universal over characteristic-two fields.
"""
from itertools import permutations

class L:
    """GF(2)[b,b^-1,r,r^-1], coefficients are symmetric differences."""
    def __init__(self,x=0):
        if isinstance(x,L): self.m=x.m
        elif isinstance(x,int): self.m=frozenset({(0,0)} if x&1 else ())
        else: self.m=frozenset(x)
    def __add__(x,y): return L(x.m ^ L(y).m)
    __radd__=__add__
    __sub__=__add__
    __rsub__=__add__
    def __mul__(x,y):
        s=set()
        for a,b in x.m:
            for c,d in L(y).m:
                z=(a+c,b+d)
                if z in s:s.remove(z)
                else:s.add(z)
        return L(s)
    __rmul__=__mul__
    def __pow__(x,n):
        if n<0:
            assert len(x.m)==1
            a,b=next(iter(x.m));return L([(a*n,b*n)])
        z=L(1)
        while n:
            if n&1:z=z*x
            x=x*x;n//=2
        return z
    def __eq__(x,y):return x.m==L(y).m
    def __bool__(x):return bool(x.m)
    def __repr__(x):return repr(sorted(x.m))

b=L([(1,0)]);r=L([(0,1)]);t=r+r**-1;p=b*t
# General normalized nonsingular branch. v=Nv/Dv, w=Nw/Dw.
a=r*b**-1;q=b*b*r**-1;c=b+b*p
Nv=b**3*r**4+b**2*r**3+b*r*r+r**3;Dv=b**5*(r*r+1)
Nw=b**5+b**4*r+b**3*r*r+b*b*r;Dw=r**4+r*r
common=Dv*Dw
# The forced solutions of the 2x2 triple-minor equations.
assert a*a*Nw*Dv+b*q*q*Nv*Dw==(b**3+b)*common
assert a*Nw*Dv+b**4*q*Nv*Dw==(b*b*c+b)*common
# Cramer determinant: nonzero precisely if r != 1 (b,r nonzero).
assert a*a*b**4*q+a*b*q*q==b**4*(r+1)**2*r**-1
# The pair-minor equation factors after transpose symmetry.
fac=(p+b*b+1)*(b*p+b*b+1)**2
assert b**3*t*t*(Nv*Nw+(b**3+b+c)*common)==fac*common
# Literal determinant on indices 0,1,2,3; v,w occur at most once.
def det4_scaled(b,a,q,Nv,Dv,Nw,Dw):
    D=[(L(0),L(1)),(L(1),L(1)),(a,L(1)),(Nv,Dv)]
    E=[(L(0),L(1)),(b,L(1)),(q,L(1)),(Nw,Dw)]
    z=L(0)
    for pp in permutations(range(4)):
        f=L(1);hv=hw=False
        for i,j in enumerate(pp):
            if i==j:f=L(0);break
            if (i,j)==(0,3):hv=True
            if (i,j)==(3,0):hw=True
            f*= (D[j-i] if i<j else E[i-j])[0]**(1<<min(i,j))
        z+=f*(1 if hv else Dv)*(1 if hw else Dw)
    return z
D4=det4_scaled(b,a,q,Nv,Dv,Nw,Dw)
dplus=D4+(b**5+b*b*c+b+c)*common
assert b*t*t*(dplus+(b**5*t*t+b*b*t+b)*common)==fac*common
print('PASS: Cramer equations, factored pair and fourth-minor invariant')

# Generic coefficient and determinant routines for any supplied char-2 algebra.
def leads(one,b,c,d,limit=63,shear=True):
    zero=one+one
    den=({**{i:one for i in range(2,15,2)},3:b,7:b+c,11:b,15:b+c+d}
         if shear else {3:b,7:c,15:d})
    h=[one]
    for k in range(1,limit+1):
        v=one if shear and k<=14 and not k%2 else zero
        for i,x in den.items():
            if k>=i:v=v+x*h[k-i]
        h.append(v)
    return h

def minor(D,E,k):
    one=D[1]**0;zero=one+one
    I=[i for i in range(len(D)) if k>>i&1]
    z=zero
    for pp in permutations(I):
        w=one
        for i,j in zip(I,pp):
            if i==j:w=zero;break
            w=w*(D[j-i] if i<j else E[i-j])**(1<<min(i,j))
        z=z+w
    return z

# Literal coefficients and final minors for all exceptional cases.
p=L([(1,0)]);q=L([(0,1)]);z=L(0);o=L(1)
h=leads(o,o,p,q,shear=False)
assert [h[i] for i in [3,5,7,9,11]]==[o,z,p,o,z]
h=leads(o,o,z,q,shear=False)
assert [h[i] for i in [15,17,19,21]]==[o+q,z,z,o+q]
# A=0, B=1, C=0: D=1, first six matrix is singular identically.
D=[z,o,z,o,z,p];E=[z,o,z,o,z,q];h=leads(o,o,z,o,shear=False)
assert minor(D,E,63)==z and h[63]==o
# A=B=0, C=1: d4=1,e4=0, determinant 23=(v+w)^2.
D=[z,o,z,p,o];E=[z,z,o,q,z]
assert minor(D,E,15)==p+q and minor(D,E,23)==(p+q)**2
h=leads(o,z,o,b,shear=False)
assert [h[i] for i in [7,9,15,17,21,23]]==[o,z,b,z,o,z]
# A=1, B=0, C nonzero, D=C: force C=D=1 by triple 25.
h=leads(o,z,p,q)
assert [h[i] for i in [3,5,7,9,15,17,19,21,25]]==[z,z,p,p,p+q,p+q,z,p**3,p**3+p]
D=list(map(L,[0,1,0,1,1,0]));E=list(map(L,[0,0,1,1,0,1]));h=leads(o,z,o,o)
assert h[33]==z and h[35]==o and minor(D,E,63)==o and h[63]==z
# A=1, B=C=0: pair at 17 and pair at 33 are nonzero,
# but triple at 35 is zero and e1=0 after the 4-cycle normalization.
h=leads(o,z,z,b)
assert h[15]==b and h[17]==b and h[33]==b and h[35]==z
assert all(h[i]==z for i in range(1,15))
# A=B=C=D=1 singular r=1 case.
D=[z,o,o,o,o];E=D[:];h=leads(o,o,o,o)
assert h[17]==o and h[19]==z and minor(D,E,31)==z and h[31]==o
print('PASS: all exceptional literal minor identities')

# First nonzero branch p=b^2+1; transposition lets us take r=b.
h=leads(o,b,b**3,b**7)
D=[z,o,o,o,o];E=[z,b,b,b,b]
assert minor(D,E,15)==h[15]
assert h[11]==b**3+b and h[13]==b**5+b
assert h[17]==b and h[19]==b**3+b and h[21]==b**5+b
assert minor(D,E,31)+h[31]==b**15
print('PASS: first invariant branch')

class Q:
    """Laurent coefficient quadratic algebra r^2=(1+b^-2)r+1."""
    t=L(1)+b**-2
    def __init__(self,x=0,y=0):
        if isinstance(x,Q):self.x,self.y=x.x,x.y
        else:self.x,self.y=L(x),L(y)
    def __add__(x,y):
        y=Q(y);return Q(x.x+y.x,x.y+y.y)
    __radd__=__add__
    __sub__=__add__
    __rsub__=__add__
    def __mul__(x,y):
        y=Q(y);z=x.y*y.y
        return Q(x.x*y.x+z,x.x*y.y+x.y*y.x+Q.t*z)
    __rmul__=__mul__
    def __pow__(x,n):
        if n<0:
            assert not x.y
            return Q(x.x**n)
        z=Q(1)
        while n:
            if n&1:z=z*x
            x=x*x;n//=2
        return z
    def __eq__(x,y):
        y=Q(y);return x.x==y.x and x.y==y.y
    def __bool__(x):return bool(x.x or x.y)
    def __repr__(x):return repr((x.x,x.y))

# Second branch p=(b^2+1)/b. All formulas are Laurent polynomials.
B=Q(b);R=Q(0,1);a=R*B**-1;q=B*B*(R+Q(Q.t));c=B*B+B+1;d=B**5+B*B+1
v=(B+1)*B**-3+c*B**-5*R
w=B**5+B**3+B+1+(B**4+B**3+B*B)*R
h=leads(Q(1),B,c,d)
assert a*q==B and B**3*a+q==h[7]
assert v*w==h[9] and a*a*w+B*q*q*v==h[11] and a*w+B**4*q*v==h[13]
assert minor([Q(),Q(1),a,v],[Q(),B,q,w],15)==h[15]
# Pair and two triples force x,y if b^6+1 != 0.
A=B*w*w;C=v*v;E=q**5;F=a**5
assert A*F+C*E==B**6+1
X=(B**4+B*B+B+1)*B**-10+(B**7+B**6+B**5+B**4+B**3+B+1)*B**-12*R
Y=B**10+B**7+B**6+B**3+B*B+B+(B**10+B**9+B**8+B**7+B**6+B**4+B**3)*R
assert A*X+C*Y==h[19] and E*X+F*Y==h[21]
assert X*Y==h[17]
D=[Q(),Q(1),a,v,X];E=[Q(),B,q,w,Y]
assert minor(D,E,31)+h[31]==B*(B**3+B+1)*(B**6+B**5+B*B+B+1)
print('PASS: second invariant branch Laurent identities, cubic/sextic obstruction')

# Independent bit-polynomial implementation for the last finite quotients.
class GF:
    def __init__(self,f):self.f=f;self.degree=f.bit_length()-1
    def mul(self,x,y):
        z=0
        while y:
            if y&1:z^=x
            x<<=1;y>>=1
            if x>>self.degree:x^=self.f
        return z
    def pow(self,x,n):
        if n<0:return self.pow(self.inv(x),-n)
        z=1
        while n:
            if n&1:z=self.mul(z,x)
            x=self.mul(x,x);n//=2
        return z
    def inv(self,x):
        assert x
        z=self.pow(x,(1<<self.degree)-2)
        assert self.mul(x,z)==1
        return z
    def poly(self,x,exps):
        z=0
        for e in exps:z^=self.pow(x,e)
        return z

def rem(a,b):
    while a and a.bit_length()>=b.bit_length():a^=b<<(a.bit_length()-b.bit_length())
    return a

def irreducible(f):
    n=f.bit_length()-1
    return all(rem(f,g) for k in range(1,n//2+1) for g in range(1<<k,1<<(k+1)))

for f in [7,11,103]:
    assert irreducible(f)
    K=GF(f);b0=2;t0=1^K.pow(b0,-2)
    class V:
        def __init__(self,x=0,y=0):
            if isinstance(x,V):self.x,self.y=x.x,x.y
            else:self.x,self.y=x,y
        def __add__(x,y):
            y=V(y);return V(x.x^y.x,x.y^y.y)
        __radd__=__add__
        __sub__=__add__
        __rsub__=__add__
        def __mul__(x,y):
            y=V(y);u=K.mul(x.y,y.y)
            return V(K.mul(x.x,y.x)^u,K.mul(x.x,y.y)^K.mul(x.y,y.x)^K.mul(t0,u))
        __rmul__=__mul__
        def __pow__(x,n):
            if n<0:return x.inv()**(-n)
            z=V(1)
            while n:
                if n&1:z=z*x
                x=x*x;n//=2
            return z
        def inv(x):
            norm=K.mul(x.x,x.x)^K.mul(x.y,x.y)^K.mul(t0,K.mul(x.x,x.y))
            j=K.inv(norm)
            return V(K.mul(x.x^K.mul(t0,x.y),j),K.mul(x.y,j))
        def __eq__(x,y):
            y=V(y);return x.x==y.x and x.y==y.y
        def __bool__(x):return bool(x.x or x.y)
        def __repr__(x):return str((x.x,x.y))
    B=V(b0);R=V(0,1);a=R*B**-1;q=B*B*R**-1;c=B*B+B+1;d=B**5+B*B+1
    assert d
    v=(B+1)*B**-3+c*B**-5*R
    w=B**5+B**3+B+1+(B**4+B**3+B*B)*R
    h=leads(V(1),B,c,d)
    if f==7:
        # b^3=1, b!=1. The first pair/triple force X=Y=1.
        assert B*w*w==B and v*v==B and h[19]==V(0) and h[17]==V(1)
        D=[V(),V(1),a,v,V(1)];E=[V(),B,q,w,V(1)]
        assert minor(D,E,31)+h[31]==V(1)
        print('PASS: GF(4) singular exception')
        continue
    X=(B**4+B*B+B+1)*B**-10+(B**7+B**6+B**5+B**4+B**3+B+1)*B**-12*R
    Y=B**10+B**7+B**6+B**3+B*B+B+(B**10+B**9+B**8+B**7+B**6+B**4+B**3)*R
    D=[V(),V(1),a,v,X];E=[V(),B,q,w,Y]
    # k=35 and k=37: forced linear system for d5,e5.
    A=B*Y**2;C=X**2;E2=q*w**4;F=a*v**4
    delta=A*F+C*E2
    delta_inv=delta.inv();assert delta*delta_inv==V(1)
    d5=(h[35]*F+C*h[37])*delta_inv;e5=(A*h[37]+h[35]*E2)*delta_inv
    D.append(d5);E.append(e5)
    assert all(minor(D,E,k)==h[k] for k in range(1,63))
    assert minor(D,E,63)==V(0) and h[63]==V(1)
    print('PASS: modulus',f,'delta',delta,'d5,e5',d5,e5,'all proper minors, 0 != 1 at 63')
print('ALL EXACT FOUR-CLUB CERTIFICATES PASS')
