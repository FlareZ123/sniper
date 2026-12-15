"""Exact Pareto recurrence for hollow determinants and universal growth bound."""
from fractions import Fraction
N=70
states={(1,0,0)}
D=[1,0]
for n in range(2,N+1):
    cand={(a+c,b,2*b) for a,b,c in states}|{(b,a+c,2*a) for a,b,c in states}
    states={x for x in cand if not any(x!=y and all(u<=v for u,v in zip(x,y)) for y in cand)}
    assert all(any(all(u<=v for u,v in zip(x,y)) for y in states) for x in cand)
    D.append(max(x[2] for x in states))
t=Fraction(500,1139)
s=t*sum(d*t**n for n,d in enumerate(D))+t*(2*t)**(N+1)/(1-2*t)
assert s<1
A=(442,2097);d=1000
def mul(x,y):return (x[0]*y[0]-x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def power(n):
    p=(1,0)
    for _ in range(n):p=mul(p,A)
    return p
N=power(12)
for l in (2,3,6,7,8,11,12):
    a=power(12-l)
    N=tuple(x+2*d**l*y for x,y in zip(N,a))
nsq=lambda a:sum(x*x for x in a)
assert 2143**2<nsq(A)
assert nsq(N)<d*d*nsq(A)**11
print('PASS: 70 exact state frontiers, geometric tail, Gaussian pole; 2.143 < rho < 2.278')
