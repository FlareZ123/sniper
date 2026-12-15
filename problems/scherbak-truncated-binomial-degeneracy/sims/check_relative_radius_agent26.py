from fractions import Fraction as F
from math import factorial

# Analytic constants are checked using exact rational arithmetic only.
def exp_lo(x, N=24):
    return sum((x**j/F(factorial(j)) for j in range(N+1)), F(0))
def exp_hi(x, N=24):
    assert 0 <= x < N+2
    return exp_lo(x,N) + x**(N+1)/F(factorial(N+1))/(1-x/F(N+2))

def Q(k): return k*(1+k)/(1-k)**2

def angular(k, H, B, K, m, low, high, root_upper):
    # h <= H*b: use universal lower bound 4/25.
    assert Q(k)*(H*B+1)/((1+H-k)*B+1) < F(4,25)
    # h >= H*b: AM-GM bound on K preceding raw ratios.
    C=1+1/H
    assert (C*K+1/H)/B <= m
    assert F(K**K,(K+1)**(K+1))*(1+C*(K+1)/(2*B))**(K+1) <= m
    # High, middle, and low cosine regions.
    W=lambda s: (1+s)*(1-2*m)/2
    V=lambda s: k*(1+k*(1+s)/(1-s))
    assert W(high)>Q(k)
    assert W(low)>V(low) and W(high)>V(high)
    assert root_upper**2 >= (1+low)/2
    assert (1-m)/(2*(1+root_upper)) > V(low)

angular(F(1,5),F(1,3),75,3,F(1,5),F(-1,5),F(1,3),F(16,25))
angular(F(1,4),F(1,4),1000,8,F(3,50),F(-1,4),F(1,3),F(5,8))
angular(F(4,15),F(1,5),4000,12,F(1,25),F(-1,3),F(1,2),F(7,12))
angular(F(7,25),F(1,5),1000000,100,F(1,250),F(-9,25),F(1,2),F(17,30))
print('PASS: four angular annulus parameter rows')

# Uniform second-order binomial correction.
k=F(7,25)
g1=k+((2*k)**2-k*k)/2
assert g1 < F(2,5)
assert exp_lo(F(83,100)) > F(25,11)
assert F(83,100)-k-g1 < F(4,25)
B=50
assert F(B-1,2*B)>F(2,5)
assert F((B-1)*(2*B-1),12*B*B)>F(4,25)
assert k*exp_lo(1+k)>1
print('PASS: relative binomial bound for k, alpha <= 7/25')

def outer(k,q,B,R):
    alpha=k/q; X=alpha/(1-k)
    assert alpha<=F(7,25) and X<1
    assert alpha*exp_hi(1+alpha)<R<1
    assert (1/(1-X)+q/(1-q))*R**B<1

outer(F(1,5),F(73,100),75,F(1959,2000))
outer(F(1,4),F(9,10),2048,F(399,400))
outer(F(4,15),F(24,25),19500,F(399,400))
outer(F(11,40),F(99,100),1000000,F(399,400))
print('PASS: four relative outer radii')

def D_upper(A,n,q,J):
    # Truncate H(q) from below; n is a lower bound for ambient n.
    p=F(1); term=F(1); H=term
    for j in range(1,min(A,J+1)):
        p*=F(A-j,A)*(n-A+1)/(n-A+1+j)
        H+=p*q**j
    return 1-(1-q)*H

def lower(q,D): return (1-q*D)/(1+D)
q=F(73,100)
# b >= 5a, a >= 15, with y=b/n partitioned into 100 intervals.
for i in range(100):
    lo=F(i,100); hi=F(i+1,100)
    D=D_upper(15,F(75)/hi,q,14)
    assert lower(q,D)>(3-lo)/(5-lo), (i,D)
print('PASS: b < 5a for a >= 15')
for A,k,q,J in [(512,F(1,4),F(9,10),200),(5200,F(4,15),F(24,25),500)]:
    D=D_upper(A,F(A)/k,q,J)
    assert lower(q,D)>3*k, (A,float(D))
    print(f'PASS: b < {1/k} a for a >= {A}')
A=275000;k=F(11,40);q=F(99,100)
D=q/((1-k)*A*(1-q)**2)
assert lower(q,D)>3*k
assert F(A)/k>=1000000
print('PASS: b < 40a/11 for a >= 275000')
