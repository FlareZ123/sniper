from itertools import combinations
import sympy as sp
from sympy.polys.numberfields.galois_resolvents import get_resolvent_by_lookup
from sympy.polys.numberfields import galois_group
x=sp.symbols('x')
def domination(n,edgewords):
    N=[1<<i for i in range(n)]
    for e in edgewords.split():
        i,j=map(int,e); N[i]|=1<<j;N[j]|=1<<i
    D=[0]*(n+1)
    for S in range(1<<n):
        c=0
        for i in range(n):
            if S>>i&1:c|=N[i]
        if c==(1<<n)-1:D[S.bit_count()]+=1
    return sp.Poly.from_list(D[::-1],x)
def factor_degrees(f,p):
    fac=sp.Poly(f,x,modulus=p).factor_list()[1]
    assert all(e==1 for q,e in fac)
    return sorted(q.degree() for q,e in fac)
f=x**5+6*x**4+17*x**3+28*x**2+29*x+14
F=x**6+8*x**5+27*x**4+48*x**3+44*x**2+20*x+3
Q=x**6+6*x**5+17*x**4+28*x**3+26*x**2+12*x+1
assert domination(10,'12 34 35 45 16 26 56 07 37 47 67 08 18 28 58 78 09 19 29 39 49')==sp.Poly(x**3*(x+2)**2*f,x)
assert domination(8,'15 35 45 16 26 36 46 07 27 37 47 57 67')==sp.Poly(x*x*F,x)
assert domination(10,'03 04 34 25 16 57 67 18 28 38 48 58 68 78 09 19 29 59 69 79')==sp.Poly(x*x*(x+2)**2*Q,x)
assert sp.discriminant(f)==380**2 and sp.discriminant(F)==1688**2
assert factor_degrees(f,3)==[5] and factor_degrees(f,7)==[1,1,3]
assert factor_degrees(F,3)==[1,5] and factor_degrees(F,11)==[3,3]
R=sp.Poly.from_list(get_resolvent_by_lookup(sp.Poly(F,x),1),x)
assert R.eval(171)==0 and R.is_sqf
assert R.all_coeffs()==[1,-1150,550401,-140326168,20099479144,-1533486372928,48685770208080]
h=x**3+2*x*x-x-1
assert sp.expand(Q.subs(x,x-1))==sp.expand(h.subs(x,x*x)) and sp.discriminant(h)==49
for p,o in [(f,60),(F,60),(Q,12)]:
    group,_=galois_group(p)
    assert group.order()==o
print('PASS: all three domination identities and exact Galois certificates')
