"""Finite exact regressions for the residual arithmetic theorems.
Not a proof of the analytic sieve, the log bound, or prime enumeration.
"""
from fractions import Fraction as F
from math import gcd, isqrt, lcm, prod
from random import Random

rng = Random(20261215)
# The two congruences eliminating T; integer-scaled identities.
N = 100000
for _ in range(N):
    e, d = rng.randrange(3, 500), rng.randrange(1, 200)
    E = e+d
    z, b, t, th, T = rng.randrange(-500,501), rng.randrange(-50,51), rng.choice([-1,1]), rng.choice([-1,1]), 1 << d
    K, D = E*E-e*e, z*z-d*d
    P = (z*z-(E+e)**2)*D
    H = 4*z*z*th-b*D*D
    NN = b*(2*z-3*z*z-d*d)
    A = 4*z*z*T*(pow(2,e,e)-t)+NN
    B = b*D*D+4*z*z*(T*t-th)
    assert (A-t*(pow(2,e,e)-t)*B-(t*H*pow(2,e,e)-(H-NN))) % e == 0
    assert (P-D*D)%e == 0
    # Ternary polynomial coefficient comparison, exact rational form.
    alpha, beta = F(rng.randrange(-100,101), e), F(rng.randrange(-100,101), E)
    k, y = rng.randrange(1,200), 1 << rng.randrange(1,30)
    U = alpha*y+beta
    coeff = [k*alpha*alpha-1, k*(2*alpha*beta-t*alpha*alpha), k*(beta*beta-e*e-2*t*alpha*beta), -k*t*(beta*beta-e*e)+t]
    assert k*(y-t)*(U*U-e*e)+t-y**3 == sum(c*y**i for i,c in enumerate(reversed(coeff)))

ineq=0
for d in range(6, 300, 2):
    for z in range(-400,401,2):
        if z==0 or abs(z)==d: continue
        D=(z*z-d*d)**2
        assert D>10*z*z+2*d*d+4*abs(z)
        for b in (-7,-1,1,7):
            for th in (-1,1):
                H=4*z*z*th-b*D
                NN=b*(2*z-3*z*z-d*d)
                assert H*NN>0 and abs(H)>2*abs(NN)
        ineq+=1

# Uniform character bound, including r=0 and every lambda != +/-2.
def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
quartics=0
for p in range(5, 128):
    if not prime(p): continue
    square={i*i%p for i in range(p)}
    for r in range(p):
        zz=[2*n*(r*n+1)%p for n in range(p)]
        # t=-1 follows by changing n to -n; test t=+1.
        for lam in range(1,p):
            if lam in (2,p-2): continue
            good=sum((w*w+lam*w+1)%p in square for w in zz)
            excess=max(0,2*good-p-4)
            assert excess*excess<=9*p
            quartics+=1

# Independent small CRT count for primes 5 modulo 8, including odd parity.
ps=[5,13,29]
M=lcm(2,*[lcm(p,p-1) for p in ps])
for r in (1,3,7,23,65):
    for t in (-1,1):
        local=[]
        for p in ps:
            sq={i*i%p for i in range(p)}
            mm=0
            for a in range(1,p-1,2):
                lam=pow(2,a+1,p)
                assert lam not in (2,p-2)
                mm=max(mm,sum((w*w+lam*w+1)%p in sq for w in [2*n*(r*n+t)%p for n in range(p)]))
            local.append(F(mm,p))
        sqs=[{i*i%p for i in range(p)} for p in ps]
        count=0
        for n in range(1,M,2):
            zz=2*n*(r*n+t)
            if all((zz*zz+1+zz*pow(2,n+1,p))%p in sq for p,sq in zip(ps,sqs)):
                count+=1
        assert count<=F(M,2)*prod(local)
print(f'PASS residue/ternary={N} gap_inequalities={ineq} quartic_families={quartics} CRT_modulus={M} CRT_cases=10')
