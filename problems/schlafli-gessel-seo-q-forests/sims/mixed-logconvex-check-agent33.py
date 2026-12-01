import sympy as s
from random import Random
q,r,x,a,b=s.symbols('q r x a b')
qi=lambda n:sum(q**j for j in range(n))
F=lambda n,i:q**i*x+qi(i)*a+q**i*qi(n-i)*b
P=lambda n:x*s.prod(F(n,i) for i in range(1,n)) if n else s.Integer(1)
for n in range(3,7):
    g=[F(n,i) for i in range(1,n)]; X=[g[i]*g[i+1] for i in range(n-2)]
    delta=a*b*q**(n-1); H=(g[0]+b*q**n)*(q*g[-1]+a);K=g[0]*g[-1];T=qi(n-2)
    for i in range(1,n-1):assert s.expand(F(n+1,i+1)*F(n-1,i)-X[i-1]+delta)==0
    assert s.expand(sum(q**i*s.prod(X[j] for j in range(n-2) if j!=i) for i in range(n-2))-T*s.prod(z**2 for z in g[1:-1]))==0
    for z in (K-2*delta*T,H-K-2*delta*T):
        assert min(s.Poly(z.subs(q,1+r),x,a,b,r).coeffs())>=0
    if n<=4:
        d=s.Poly((P(n+1)*P(n-1)-P(n)**2).subs(q,1+r),x,a,b,r)
        assert min(d.coeffs())>=0
    print('n',n,'identity/bounds pass',flush=True)
rng=Random(33)
for _ in range(1000):
    n=rng.randrange(3,100); q0=rng.randrange(1,8);x0,a0,b0=[rng.randrange(1,10) for i in range(3)]
    Q=lambda k: (q0**k-1)//(q0-1) if q0!=1 else k
    f=lambda n,i:q0**i*x0+Q(i)*a0+q0**i*Q(n-i)*b0
    from math import prod
    p=lambda n:x0*prod(f(n,i) for i in range(1,n))
    assert p(n+1)*p(n-1)>=p(n)**2
print('1000 integer cases pass')
