"""Exact local-inequality certificate: no floating-point arithmetic used."""
from fractions import Fraction as F

# Parameters: t=17/60, and local score upper-bound coefficients.
t=F(17,60)
A,B,C,D,E=F(25565,10000),F(746,10000),F(2461,10000),F(448,10000),F(-40348,10000)
SCALE=10**9

def ln_interval(z, terms=20):
    assert 1 <= z <= 2
    x=(z-1)/(z+1)
    lower=2*sum((x**(2*j+1)/ (2*j+1) for j in range(terms)),F(0))
    upper=lower+2*x**(2*terms+1)/((2*terms+1)*(1-x*x))
    return lower,upper

ln2low,_=ln_interval(F(2))
assert ln2low > F(1,2)

def log2_upper_scaled(z):
    assert z>=1
    power=0
    while z>=2:
        z/=2
        power+=1
    _,upper=ln_interval(z)
    y=SCALE*(power+upper/ln2low)
    return (y.numerator+y.denominator-1)//y.denominator

def Z(a):
    return F(1) if a==1 else 2*(1+t*(a-2))

logs={a:log2_upper_scaled(Z(a)) for a in range(1,70)}
Tlog=log2_upper_scaled(1/(2*t))
# Enumerate all chain lengths and entering/exiting side positions.
seen=set()
for d in range(3,70):
    for a in range(1,d):
        b=d-a
        for i in range(a):
            for j in range(b):
                r=a+j-i
                L,R=sorted((r+2,d-r+2))
                k=int(0<i<a-1)+int(0<j<b-1)
                u=int(a==1)+int(b==1)
                seen.add((L,R,min(a,b),max(a,b),k,u))
minimum=None
for L,R,a,b,k,u in sorted(seen):
    q=F(int(L==3 and R==4))-F(int(L==4)+int(R==4),2)
    bound=A+B*(L+R)+C*(k-u)+D*q+E*(F(1,L)+F(1,R))
    cost=F(logs[a]+logs[b]+k*Tlog,2*SCALE)
    gap=bound-cost
    assert gap>=0,(L,R,a,b,k,u,gap)
    minimum=gap if minimum is None else min(minimum,gap)

# For d>=70, c<=log2(d/2+26/17). Its derivative is <=2/d.
# The right side is at least the following affine function of d.
assert A+B*74-C-D+E*(F(1,3)+F(1,71)) > 6
assert F(70,2)+F(26,17)<64
assert B>F(2,70)
exponent=(A+F(19,2)*B+E/2)/2
assert exponent==F(6239,10000)
print('PASS: types',len(seen),'min rational gap',minimum,'exponent',exponent)
