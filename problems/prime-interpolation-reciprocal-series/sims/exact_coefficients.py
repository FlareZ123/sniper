from math import isqrt
from fractions import Fraction

def primes(n):
    p=[]; k=2
    while len(p)<n:
        if all(k%q for q in p if q<=isqrt(k)):
            p.append(k)
        k+=1
    return p

N=1000
v=primes(N); ds=[]
while v:
    ds.append(v[0]); v=[b-a for a,b in zip(v,v[1:])]
C=[2]; F=[1]; Q=10**30; worst=(0,0)
for m in range(1,N):
    F=[-m*F[0]]+[F[j-1]-m*F[j] for j in range(1,len(F))]+[F[-1]]
    C=[m*c for c in C]+[0]; C=[c+ds[m]*f for c,f in zip(C,F)]
    assert C[-1]==ds[m] and all(C)
    if m<3:
        t=sum(Fraction(1,x) for x in C)
        assert t!=0
        print('n',m+1,'scaled reciprocal sum',t)
        continue
    upper=sum((Q*abs(ds[m])+abs(c)-1)//abs(c) for c in C[:-1])
    assert (m+1)**2*upper<4*Q
    worst=max(worst,((m+1)**2*upper,m+1))
print('All n=4..1000 exact upper bound <4/n^2; maximum ceiling estimate:',worst[0]/Q,'at',worst[1])
