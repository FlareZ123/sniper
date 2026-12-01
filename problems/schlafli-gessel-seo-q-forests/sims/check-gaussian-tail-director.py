"""Diagnostics for q-SGS Gaussian perturbation theorem (not proof). Requires mpmath."""
from fractions import Fraction as F
from itertools import product
import mpmath as mp
mp.mp.dps = 80
checked = 0
for q,x,a,b,n in product([F(6,5),F(3,2),F(2),F(4)], [F(1,10),F(1),F(3)], [F(0),F(1),F(7)], [F(1,2),F(2)],range(1,9)):
    p=1/q; v=b/(q-1); A=a/b; C=x/v+A-1
    def br(i): return (q**i-1)/(q-1)
    lhs=x; rhs=x*v**(n-1)*q**(n*(n-1))
    beta0=min(F(1),1+(x/v-1)*p)
    for i in range(1,n):
        base=q**i*(x+b*br(n-i))
        assert a*br(i)/base <= A*p**(n-i)/beta0
        lhs*=base+a*br(i)
    for j in range(1,n): rhs*=1-A*p**n+C*p**j
    assert lhs==rhs
    checked+=1
print('Exact rational reversed product and relative factor bounds:', checked)
for q,x,a,b in [(1.05,1,1,1),(1.2,0.1,7,0.5),(1.5,1,1,1),(2,1,5,1),(3,3,1,2),(4,1,1,1)]:
    q,x,a,b=map(lambda z:mp.mpf(str(z)),(q,x,a,b)); p=1/q; v=b/(q-1); A=a/b; C=x/v+A-1; beta=min(1,1+C*p)
    g=mp.sqrt(mp.pi/mp.log(q))*mp.exp(-mp.pi**2/(4*mp.log(q))); theta=(1+p)/(1-p)
    def e(N): return p**N/beta*(2*A*((N-1)/(1-p)+p/(1-p)**2)+abs(C)/(1-p)**2)
    N=1
    while A*p**N>beta/2 or mp.expm1(2*e(N))*theta>=g: N+=1
    def norm_err(n):
        return sum(mp.log1p(-A*p**n/(1+C*p**j)) for j in range(1,n))-sum(mp.log1p(C*p**j) for j in range(n,n+1000))
    er={n:norm_err(n) for n in range(N,N+24)}
    for n in er: assert abs(er[n])<=p**n/beta*(2*A*(n-1)+abs(C)/(1-p))+mp.mpf('1e-70')
    R=mp.matrix(12); G=mp.matrix(12)
    for i in range(12):
        for j in range(12):
            G[i,j]=p**((i-j)**2); R[i,j]=G[i,j]*mp.exp(er[N+i+j]-(er[N+2*i]+er[N+2*j])/2)
    assert max(sum(abs(R[i,j]-G[i,j]) for j in range(12)) for i in range(12)) <= mp.expm1(2*e(N))*theta+mp.mpf('1e-70')
    print('tail q=',q,'N=',N,'margin=',mp.nstr(g-mp.expm1(2*e(N))*theta,8))
for q,x,b in [(1.05,1,1),(1.2,10,1),(1.5,0.1,1),(2,1,5),(3,3,2),(4,10,1)]:
    q,x,b=map(lambda z:mp.mpf(str(z)),(q,x,b)); p=1/q; v=b/(q-1); beta0=min(1,1+(x/v-1)*p)
    t=mp.log(q)/2; g=mp.sqrt(mp.pi/t)*mp.exp(-mp.pi**2/(4*t)); theta=(1+mp.sqrt(p))/(1-mp.sqrt(p))
    A=beta0*(1-p)/p*mp.log1p(g/theta)/2; a=A*b; delta=A*p/(beta0*(1-p))
    logB=[]; logRatio=[]
    for n in range(25):
        logB.append(sum(mp.log(x+b*(q**j-1)/(q-1)) for j in range(n)))
        logRatio.append(sum(mp.log1p(a*(1-p**i)/((q-1)*(x+b*(q**(n-i)-1)/(q-1)))) for i in range(1,n)))
        assert 0<=logRatio[-1]<=delta
    for s in (0,1):
        E=mp.matrix(12)
        for i in range(12):
            for j in range(12):
                k=s+i+j
                E[i,j]=mp.exp(-t*(i-j)**2+logB[k]-(logB[s+2*i]+logB[s+2*j])/2)*mp.expm1(logRatio[k])
        assert max(sum(abs(E[i,j]) for j in range(12)) for i in range(12))<mp.expm1(delta)*theta
    print('mixed q=',q,'a/b=',mp.nstr(A,8),'margin=',mp.nstr(g-mp.expm1(delta)*theta,8))
print('PASS: all diagnostic checks (not proof)')
