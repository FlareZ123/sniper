"""Exact rational diagnostics for the analytic near-alpha=2 theorem.
Finite tests are NOT the proof of the all-degree/all-real statements.
"""
from fractions import Fraction as F
from random import Random


def cheb_u(x, N):
    out = [F(1), 2*x]
    while len(out) <= N:
        out.append(2*x*out[-1] - out[-2])
    return out


def kernel(N, r, x):
    u = cheb_u(x, N+1)
    t = sum((N+1-k)*r**(k-1)*u[k-1] for k in range(1,N+1))
    t0 = sum((N+1-k)*r**(k-1)*(-1)**(k-1)*k for k in range(1,N+1))
    if r < 1:
        D = 1-2*r*x+r*r
        closed = N-2*(N+1)*r*x+(N+2)*r*r
        closed += r**(N+1)*(u[N+1]-2*r*u[N]+r*r*u[N-1])
        assert D*D*t == closed
        assert (1+r)**3*t0 == N+(N+2)*r-r**(N+1)*(N+2+N*r)
    assert t >= t0
    if 0 < r < 1 and x > -1:
        assert t > t0
    if r <= F(1,16):
        assert t-t0 >= (N-1)*r*(x+1)


def gap(n, a, x):
    cs = [F(1)]
    for j in range(1,n+1):
        cs.append(cs[-1]*(j-1-a)*(j-1-n)/((j-a-n)*j))
    assert sum(cs) == 0
    u = cheb_u(x,n-2)
    return sum(-k*sum(cs[j]*cs[j+k] for j in range(1,n-k+1))
               *(u[k-1]-(-1)**(k-1)*k) for k in range(2,n))


def limit(n,x):
    u=cheb_u(x,n-2)
    val=F(0)
    for k in range(2,n):
        d=F(2,(n+1)**2)*(F(2*n*(n-k),(k+1)*(k-1))
             -F((n-1)*(n-k-1),(k+1)*(k+2)))
        a=F(2*n,(k-1)*(k+1))-F(n-1,(k+1)*(k+2))
        b=F(n-1,(k+1)*(k+2))
        assert d == F(2,(n+1)**2)*((n-k)*a+b)
        val += d*(u[k-1]-(-1)**(k-1)*k)
    assert val >= F(3,256)*(x+1)


def main():
    count=0
    for N in range(2,34,2):
        for i in range(9):
            for j in range(17):
                kernel(N,F(i,8),F(j-8,8));count+=1
    rng=Random(26120454)
    for _ in range(1200):
        N=2*rng.randint(1,60);r=F(rng.randrange(201),200)
        x=F(rng.randrange(-200,201),200)
        kernel(N,r,x);count+=1
    for N in (2,4,10,40,100,200):
        for r in (F(1,10000), F(1,16),F(999,1000),F(1)):
            for x in (F(-1),F(-999999,1000000),F(-1,4),F(0),F(1,4),F(999999,1000000),F(1)):
                kernel(N,r,x);count+=1
    print('weighted kernel identities and inequalities:',count,'PASS')
    cases=0
    for n in (3,5,7,9,15,21,31,43):
        H=sum(F(1,j) for j in range(1,n+2));N=n-1
        delta=F(3,512)/( (4+12*H)*(N*(N+1)//2-1))
        assert delta <= F(1,6)/H
        for x in (F(-1),F(-999,1000),F(-1,2),F(0),F(1,2),F(999,1000),F(1)):
            limit(n,x)
            for eps in (delta,delta/2):
                assert gap(n,2-eps,x) >= eps*F(3,512)*(x+1)
                cases+=1
    print('normalized limiting gap and exact finite band:',cases,'PASS')

if __name__=='__main__':
    main()
