"""Exact scalar lower certificates at p=3/2 for d=4,...,10."""
from fractions import Fraction as F
from math import comb,isqrt
S=10**12

def root(m):
    n=isqrt(m*S*S)
    return F(n,S),F(n+1,S)

def Bcoef(p):
    n=len(p)-1
    return [sum((p[j]*F(comb(k,j),comb(n,j)) for j in range(k+1)),F(0)) for k in range(n+1)]

def rescale(p,a,b):
    n=len(p)-1
    return [sum((p[j]*comb(j,k)*a**(j-k)*(b-a)**k for j in range(k,n+1)),F(0)) for k in range(n+1)]

def poly_mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

for d,c in [(4,F(8,1000)),(5,F(35,10000)),(6,F(18,10000)),(7,F(1,1000)),(8,F(5,10000)),(9,F(2,10000)),(10,F(5,100000))]:
    L,M=2*d+1,2*d-1
    ll,lu=root(L); ml,mu=root(M)
    al=(L*ll+M*ml-2)/(2*d*d); au=(L*lu+M*mu-2)/(2*d*d)
    bl=(L*ll-M*mu-6*d)/(2*d**3); bu=(L*lu-M*ml-6*d)/(2*d**3)
    hp=(2-(d+2)*ll+3*d)/d**3
    kpd=((2-d)*ml+2-3*d)/d**3
    assert bu<0
    assert c*F(3,2)*(d+F(3,2)) > hp-bl
    assert au<F(3,2) and -bl+c*d*d<F(1,2)
    assert au-bl+c*d*d<2
    assert (-bu)-2*c*d*d+(-kpd)*F(d-2,d-1)>0
    h=[au,bu-c*d*d,F(0),c]
    prod=poly_mul(poly_mul(h,h),[F(1),F(2,3)])
    p=[-x for x in prod];p[0]+=F(9,4)
    vals=[]
    for i in range(12):
        vals+=Bcoef(rescale(p,F(i,8),F(i+1,8)))
    assert min(vals)>0,(d,min(vals))
    print(d,'positive Bernstein margin',float(min(vals)), 'positive tangent',float(c*F(3,2)*(d+F(3,2))-(hp-bl)), 'negative tangent',float((-bu)-2*c*d*d+(-kpd)*F(d-2,d-1)))
assert 13*root(23)[0]+F(3,2)*root(21)[0]>68
assert (11*root(11)[1]-1+18)/36<F(3,2)
