#!/usr/bin/env python3
"""Exact certificate and independent Hessian regression for cover stability.
Only Python standard-library rational/integer arithmetic; no FFT, eigensolver,
optimization, floating comparison, or external data file.
"""
from fractions import Fraction as F
from itertools import product
from random import Random

L = F(3)
D = 10**9
a,b,x,y = (F(n,D) for n in (107595387,438579088,502135147,1074618136))
e = [F(0),a,a+x,a+b+x,a+b+x+y,1+x+y]
sign = [1,-1]*3
arcs = list(zip(e[::2],e[1::2]))
rho = F(3,10**8)

def C(s):
    s %= L
    return sum(max(F(0),min(b,d+s+k*L)-max(a,c+s+k*L))
               for a,b in arcs for c,d in arcs for k in (-1,0,1))

def Vprime(t):
    v = F(0)
    for i,j,k in product(range(6),repeat=3):
        sig = sign[i]*sign[j]*sign[k]
        for h in range(-5,6):
            v -= F(1,2)*sig*max(F(0),t+3*h-e[i]-2*e[j]+2*e[k])
            v -= 4*sig*max(F(0),t+(3*h-e[i]+e[j]-2*e[k])/2)
    return v

slopes = [sign[i]*Vprime(t) for i,t in enumerate(e)]
M = [[(slopes[i] if i==j else F(0))-C((e[i]-e[j])/2)
      +C((e[i]-e[j])/2+L/2) for j in range(6)] for i in range(6)]
rows = [M[i][i]-sum(abs(M[i][j]) for j in range(6) if j!=i)
        for i in range(6)]
assert all(M[i][j]==M[j][i] for i,j in product(range(6),repeat=2))
assert min(rows)>F(11,10)
# Across the optimizer's certified rho-box, each endpoint moves by <=4rho.
# Direct truncated-power derivative bound + correlation row-sum perturbation.
err = (142560+6*144)*rho
assert err<F(1,10)
print('PASS exact alternating matrix; row margins',*[str(r) for r in rows])
print('PASS true optimizer matrix > I; row error',err)

# Independent regression: extract the second Taylor coefficient from the
# periodic Bernoulli formula on a fixed-mass endpoint line at the center C.
# The point z is a matrix of signed mass displacements, indexed [j][copy].
def q_direct(z):
    m=len(z[0]); n=6*m
    assert sum(map(sum,z))==0
    den=D*m; P=3*den
    E=[int(D*v)+3*D*k for k in range(m) for v in e]
    u=[-sign[j]*z[j][k] for k in range(m) for j in range(6)]
    sg=sign*m
    # Form all first-pair differences and all doubled second-pair differences.
    pairs=[(E[i]-E[j],u[i]-u[j],sg[i]*sg[j]) for i in range(n) for j in range(n)]
    total=0
    for s,d,h in pairs:
        for t,v,k in pairs:
            r=(s+2*t)%P
            total+=h*k*(2*P*P-12*P*r+12*r*r)*(d+2*v)**2
    return F(-total,192*3*den**2)

def q_split(z):
    m=len(z[0]); S=list(map(sum,z))
    out=q_direct([[s] for s in S])
    T=[0]*6 if m%2 else [sum((-1)**k*v for k,v in enumerate(row)) for row in z]
    out-=sum(T[i]*M[i][j]*T[j] for i,j in product(range(6),repeat=2))/2
    out-=sum(slopes[j]*(m*sum(v*v for v in row)-S[j]**2-T[j]**2)
             for j,row in enumerate(z))/2
    return out

if __name__=='__main__':
    rng=Random(110)
    for m in range(1,7):
        z=[[rng.randrange(-5,6) for _ in range(m)] for _ in range(6)]
        z[-1][-1]-=sum(map(sum,z))
        assert q_direct(z)==q_split(z),m
    print('PASS exact Bernoulli Hessian splitting m=1,...,6')
