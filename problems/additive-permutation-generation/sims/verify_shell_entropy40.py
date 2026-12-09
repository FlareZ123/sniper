"""Exact rational check of the seven-shell constants and finite construction.
Run without -O. No third-party dependencies or floating-point comparisons.
"""
from fractions import Fraction as Q

def log_unit(y):
    assert Q(1,2)<=y<=1
    z=(1-y)/(1+y)
    t=20
    h=2*sum((z**(2*i+1)/(2*i+1) for i in range(t)), Q(0))
    tail=2*z**(2*t+1)/((2*t+1)*(1-z*z))
    return -h-tail,-h

L2,U2=log_unit(Q(1,2))
def log_bounds(y):
    assert 0<y<=1
    k=0
    while y<Q(1,2):
        y*=2; k+=1
    l,u=log_unit(y)
    return l+k*L2,u+k*U2

def F(t):
    if not t: return Q(0),Q(0)
    l,u=log_bounds(t)
    return t*t*(l/2-Q(1,4)),t*t*(u/2-Q(1,4))

def G(s):
    l,u=F((1-s)/2)
    l1,u1=F((1+s)/2)
    return 2*(l+l1),2*(u+u1)

ell,rho=Q(1,7),Q(5,7)
lv,uv=Q(0),Q(0)
for j in range(12):
    a,b=G(rho*ell**j),G(ell**j)
    lv+=3*(b[0]-a[1]);uv+=3*(b[1]-a[0])
# Omitted bands contained in [0,ell**12]; 0<=g(s)<=s.
uv+=Q(3,2)*ell**24
assert Q('0.0962091148365')<lv<=uv<Q('0.0962091148367')
l13,u13=log_bounds(Q(1,13))
lo=(-13*u13+Q(667,24)-Q(3,4)*U2-uv)/10
hi=(-13*l13+Q(667,24)-Q(3,4)*L2-lv)/10
assert Q('6.1559659584249')<lo<=hi<Q('6.1559659584251')
for p in range(2,31):
    M=(rho**p*(1+2*ell**p)-3*ell**p)/(1-ell**(p+1));B=(2*M*rho-rho**p)/3
    assert -M*ell+B==ell**p*(-1+M-2*B)
    assert M>p*(2*rho*ell)**(p-1) and 2*M<p*rho**(p-1)
    assert 6*M*ell<rho**p-(2*ell)**p
rows=[(0,0,0)];r=0
for k in range(1,7):
    for i in range(1,2*r+2):
        j=i+r if i<=r+1 else i-r-1
        a,b=r+i,3*r+1+j;c=a+b
        rows.extend([(a,b,-c),(b,-c,a),(-c,a,b),(-a,-b,c),(-b,c,-a),(c,-a,-b)])
    r=7*r+3
    assert len(rows)==7**k and all(sum(v)==0 for v in rows)
    for j in range(3): assert sorted(v[j] for v in rows)==list(range(-r,r+1))
print('PASS: exact V and C enclosures, p=2..30 identities, six finite constructions through n=',len(rows))
print('V in (0.0962091148365, 0.0962091148367); C in (6.1559659584249, 6.1559659584251)')
