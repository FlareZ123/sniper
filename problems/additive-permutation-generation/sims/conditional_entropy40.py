"""Numerical diagnostic for the exact conditional-entropy bound. Stdlib only."""
from decimal import Decimal as D, getcontext
from itertools import product
getcontext().prec = 60
half = D(1)/2
def psi(t):
    return -t*t.ln() if t else D(0)
def h(t):
    return psi(t)+psi(1-t)
def phi(t):
    return psi(t)-psi(1-t)
def P(t):
    return (t*psi(t)+(1-t)*psi(1-t))/2 + (t*t+(1-t)**2)/4
V = D(4)/3*(P(half)-P(D(11)/28)) + 6*(P(D(1)/7)-P(D(0)))
C = (13*D(13).ln()+D(667)/24+D(35)/4*D(2).ln()-3*D(3).ln()-V)/10
assert D("6.38090205676190") < C < D("6.38090205676191")
def L(x,y,z):
    if z >= 0:
        q = (half+x,half+y,z)
    else:
        q = (half-x,half-y,-z)
    assert min(q) >= -D("1e-55") and abs(sum(q)-1)<D("1e-55")
    return sum(psi(max(D(0),v)) for v in q)
count = 0
for r in range(1,21):
    den = D(2*r)
    for i,j in product(range(-r,r+1),repeat=2):
        k = -i-j
        if abs(k)>r:
            continue
        x,y,z = D(i)/den,D(j)/den,D(k)/den
        a,b,s = sorted(map(abs,(x,y,z)))
        lhs = L(x,y,z)+L(x,z,y)+L(y,z,x)
        rhs = sum(psi(v)+h(half-v) for v in (a,b,s))+phi(half-s)
        assert abs(lhs-rhs)<D("1e-55"), (r,i,j,k,lhs,rhs)
        count += 1
print("row identity grid cases:",count,"PASS")
print("V =",V)
print("C =",C)
