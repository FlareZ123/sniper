from math import comb
from fractions import Fraction

def values(d,p,q):
    n=d+1
    # scaled clique q_j(p/q) times q^floor(j/2), recurrence with parity
    Q=[1,1]
    for j in range(2,n+2):Q.append((q if j%2==0 else 1)*Q[j-1]+(j-1)*p*Q[j-2])
    t=(n-2)//2
    B=sum((-1)**i*comb(t,i)*p**i*Q[n-2*i] for i in range(t+1))
    R=sum((-1)**i*comb(t-1,i)*p**i*Q[n-1-2*i] for i in range(t))
    # A has floor((n+1)/2)=n/2; R degree floor((n-1)/2)=n/2-1.
    A=B+(n-2)*p*R
    # Z_G = (q A^2 + p B^2)/q^(n+1); q_n = Q[n]/q^(n/2)
    Z=q*A*A+p*B*B
    # compare Z_G^n vs q_n^(2(n+1)); common denominator q^(n(n+1))
    # sign of q_(n-1)q_(n-3) - q_(n-2)^2; both scale q^(n-2)
    T=q*Q[n-1]*Q[n-3]-Q[n-2]**2
    return T,Z**n<Q[n]**(2*(n+1))

cases=[]
for d in range(5,202,2):
    q=20;lo=0;hi=d*q
    while hi-lo>1:
        m=(lo+hi)//2
        if values(d,m,q)[0]>0:lo=m
        else:hi=m
    assert lo>0 and values(d,lo,q)[0]>0 and values(d,lo,q)[1],(d,lo)
    cases.append((d,lo))
print(cases)
