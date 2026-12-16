"""Exact symbolic arithmetic and finite modular-order checks for q1-cone-prime-powers-agent13.md.

Requires Python 3 and SymPy. The finite sweep is diagnostic; the theorem is analytic.
"""
from collections import Counter
import sympy as s

u=s.symbols('u')
t=1/(6*u); h=1/(17*u)
x=s.Rational(1,4); y=s.Rational(1,6)
D=lambda z:s.factor((1-t-z)*(z+t-h))
U=lambda z,w:s.factor((1-2*t)*(t-h/2)+(z-t)*(w-t))
cl=12*u/(9*u-2); ch=6*u/(5*u-1); c=s.Rational(12,7)
b=cl+s.Rational(40,7)
V=s.factor((b*U(x,y)-c*D(y))/4)
T=s.factor((b*U(x,x)-2*D(x)-c*V)/2)
assert s.cancel(V-(153*u**3+1023*u**2-436*u+44)/(1224*u**2*(9*u-2)))==0
assert s.cancel(T-(3213*u**3+11286*u**2-5700*u+616)/(17136*u**2*(9*u-2)))==0
assert cl.subs(u,s.Rational(1,5))==-12
assert ch.subs(u,s.Rational(2,9))==12
assert U(y,y).subs(u,s.Rational(1,5))==-s.Rational(2,153)
assert s.cancel(T*(9*u-2)).subs(u,s.Rational(2,9))==-s.Rational(7,102)
beta=11/(612*u)
assert s.cancel(u*D(x)+beta-(153*u+32)/816)==0
assert s.cancel(u*U(x,x)+beta-(51*u+44)/816)==0
assert s.cancel(u*T+beta-(1071*u**2+3762*u-976)/(5712*(9*u-2)))==0
d=D(x); v=U(x,x)
for a,den,shift,coeff in [
    (2*v*v-T*(d+T),4078368,4,[1147041,20723850,147911706,520374660,900069160,609919056]),
    (v*v+v*T-T*T-T*d,16313472,7,[1147041,31811913,330934554,1532641602,2684735157,102231269]),
]:
    n=s.cancel(a*den*u**3*(9*u-2)**2)
    assert s.Poly(n.subs(u,u+shift),u).all_coeffs()==coeff
    assert all(c>0 for c in coeff)
d,v,q=s.symbols('d v q')
C4=s.Matrix([[d,v,q,v],[v,d,v,q],[q,v,d,v],[v,q,v,d]])
C5=s.Matrix([[d,v,q,q,v],[v,d,v,q,q],[q,v,d,v,q],[q,q,v,d,v],[v,q,q,v,d]])
assert s.cancel(C4.inv()[0,2]-(2*v*v-q*(d+q))/((d-q)*(d+2*v+q)*(d-2*v+q)))==0
assert s.cancel(C5.inv()[0,2]+(v*v+v*q-q*q-q*d)/((d+2*v+2*q)*(v*v-3*v*q+v*d+q*q+q*d-d*d)))==0

def mul(x,y,m):
    a,b=x;c,d=y
    return ((a*c+2*b*d)%m,(a*d+b*c)%m)

def pow2(x,k,m):
    y=(1,0)
    while k:
        if k&1:y=mul(y,x,m)
        x=mul(x,x,m)
        k>>=1
    return y

def order(p,r):
    m=p**r
    iv=pow(7,-1,m)
    x=(-11*iv%m,6*iv%m)
    chi=1 if pow(2,(p-1)//2,p)==1 else -1
    v=(p-chi)*p**(r-1)
    assert pow2(x,v,m)==(1,0)
    for q in s.factorint(v):
        while v%q==0 and pow2(x,v//q,m)==(1,0):v//=q
    return v

def check(u):
    for p,r in s.factorint(5*u-1).items():
        if p in [2,3,7]:continue
        o=order(p,r)
        if o>2*u:return p,r,o
    return None

if __name__=='__main__':
    assert check(4)==(19,1,10)
    assert check(7)==(17,1,16)
    counts=Counter(a%7 for a in range(4,10001) if check(a))
    assert sum(counts.values())==1101
    print("symbolic checks passed; 1101 orders excluded by the simple period bound",dict(counts))
