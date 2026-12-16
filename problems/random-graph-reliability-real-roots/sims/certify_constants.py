#!/usr/bin/env python3
"""Exact rational inequalities for the n>=96 complete-graph proof."""
from fractions import Fraction as Q
from math import factorial

# Positive exponent Taylor bounds. Tail from term K+1 bounded by a geometric series.
def exp_lo(x, K=32):
    assert x>=0
    return sum((x**j/Q(factorial(j)) for j in range(K+1)), Q(0))
def exp_hi(x, K=32):
    assert 0<=x<K+2
    return exp_lo(x,K)+(x**(K+1)/factorial(K+1))/(1-x/Q(K+2))

def ceilq(x, den=10**10):
    return Q(-((-x.numerator*den)//x.denominator),den)

def log_unit_hi(x, K=12):
    assert 1<=x<=2
    y=(x-1)/(x+1)
    return 2*sum((y**(2*j+1)/Q(2*j+1) for j in range(K)),Q(0))+2*y**(2*K+1)/((2*K+1)*(1-y*y))
def log_hi(n):
    k=n.bit_length()-1
    return ceilq(k*log_unit_hi(Q(2))+log_unit_hi(Q(n,2**k)))

assert exp_lo(Q(457,100))>96 # t_hi(96)<0.09
assert exp_hi(Q(9,100))<Q(10942,10000)
assert exp_hi(Q(1))<Q(11,4)
assert exp_lo(Q(3,4))>Q(80,39) # exp(-3/4)/(.65)<.75
assert exp_hi(Q(3,4))<3
assert exp_hi(Q(7,5))<Q(9,2)
assert exp_lo(Q(6))>257
assert exp_lo(Q(4))>25
assert exp_lo(Q(3))<96 # also exp(3)<96 by upper bound below
assert exp_hi(Q(3))<96
# elementary tail sum identities for x^k, k*x^k, k^2*x^k, k>=K
def tails(x,K):
    s0=x**K/(1-x)
    s1=x**K*(K/(1-x)+x/(1-x)**2)
    s2=x**K*(K*K/(1-x)+2*K*x/(1-x)**2+x*(1+x)/(1-x)**3)
    return s0,s1,s2
s0,s1,s2=(Q(8,7)*v for v in tails(Q(3,4),49))
b=Q(10942,10000)

def bounds(R):
    A=[b**(k*(k-1)//2)*R**k/factorial(k) for k in range(49)]
    D=[A[k]-R**k/factorial(k) for k in range(49)]
    return (sum(D)+s0, sum(k*D[k]/R for k in range(49))+s1/R,
            sum(Q(k*(k-1),2)*A[k] for k in range(49))+s2/2,
            sum(A[1:])+s0)
# diff, z derivative diff, t derivative bound, unsigned B minus one
for R, tests in [(Q(1,2),(Q(21,1000),None,Q(26,100),Q(67,100))),
                 (Q(13,20),(Q(42,1000),None,None,Q(96,100))),
                 (Q(19,20),(Q(125,1000),Q(409,1000),Q(167,100),None)),
                 (Q(3,2),(Q(601,1000),None,Q(9),None))]:
    got=bounds(R)
    for value,limit in zip(got,tests):
        if limit is not None:assert value<limit,(R,float(value),float(limit))
    print('coefficient_envelope',str(R),*[float(v) for v in got])

# H bounds with n=max(96,2j+1). The expression is decreasing in n for n>=96.
C=Q(11,5); vals=[]
for j in range(1,128):
    n=max(96,2*j+1)
    # g=2/n exp(C + ((j+1)(log n-C/2)-(j-1)/2)/n)
    x=C+(Q(j+1)*(log_hi(n)-C/2)-Q(j-1,2))/n
    upper=ceilq(Q(2,n)*exp_hi(x))
    vals.append(upper**j)
# For j>=128, g<=3/5 via n>=257, 2exp(1.4)<9,
# exp((log n/2+.2)/n)<=16/15, sqrt(n)>=16.
assert Q(3,1)+Q(1,5)<Q(257,16)
T0,T1,_=tails(Q(3,5),128)
G1=vals[0]; Gtail=sum(vals[1:])+T0; Gtail1=sum((j+1)*v for j,v in enumerate(vals) if j>=1)+T1
assert G1<Q(21,100)
assert Gtail<Q(7,100)
assert Gtail1<Q(1,5)
print('H_bounds',float(G1),float(Gtail),float(Gtail1))

# Remaining integer/rational checks for the proof.
# exp(1)*exp(-9.5) < .01, by e^1<11/4 and exp(9.5)>275.
assert exp_lo(Q(19,2))>275
assert Q(14,10)*Q(1,100)<Q(999,1000)
assert 96*Q(16,25)**96<Q(1,10000)
assert (96*Q(16,25)**96)*(Q(1)+Q(400,96*95//2))<Q(1,1000)
assert 12*96**2*Q(3,4)**96<Q(1,1000)
assert Q(9,95)<Q(1,10)
assert Q(167,100)/(Q(591,1000)*Q(13,20))<Q(9,2)
assert Q(9)*40+Q(9,2)*Q(3,2)/(Q(3,2)-Q(19,20))<400
assert Q(21,100)/2+4*Q(7,100)<Q(2,5)
assert Q(21,100)/2+4*Q(1,5)+3*Q(7,100)/96<1
# r<=1.5, dist lower bounds with pi/4 in (.785,.786), 2sqrt(2)/pi>.89.
assert Q(89,100)*(Q(3,2)-Q(786,1000))-Q(601,1000)>Q(1,40)
assert Q(89,100)*(Q(19,20)-Q(786,1000))>Q(125,1000)
assert Q(89,100)*(Q(785,1000)-Q(13,20))>Q(42,1000)
assert Q(26,100)/(Q(33,100)**2)<3
print('PASS: all rational inequalities')
