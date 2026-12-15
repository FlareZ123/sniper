"""Exact rational certificate for uniform central-pole gap signs, n=61..256.
No conjugacy-class enumeration or approximate root computation."""
from fractions import Fraction as Q
from math import isqrt
N=256
mu=[1]*(N+1);mu[0]=0
for n in range(2,N+1):
    mu[n]=-sum(mu[d] for d in range(1,n) if n%d==0)
# B[d] bounds absolute coefficients of every normalized product of distinct
# primitive necklace polynomials. T[n][h] also accounts for total degree n.
B=[0]*(N+1);B[0]=1
T=[[0]*(N+1) for _ in range(N+1)];T[0][0]=1
for j in range(3,N+1):
    hs=[j//d for d in range(1,j+1) if j%d==0 and mu[d]]
    for i in range(N,j-1,-1):
        for h,x in enumerate(T[i-j]):
            if x:
                for a in hs:T[i][h+a]+=x
    es=[j-a for a in hs if a<j]
    for d in range(N,-1,-1):
        B[d]+=sum(B[d-e] for e in es if e<=d)
def tail(sc):
    return sum(l*(sc/(sc+l*l-1))**6 for l in (3,5))+sc**6*(Q(1,7**11)+Q(1,20*7**10))
assert tail(Q(8))<Q(1,20)
assert 1-Q(1,60)**2>Q(99,100)**2
assert Q(203,100)**2*61>4*60+10
assert Q(63,25)**2*61>Q(25,4)*60+10
assert Q(203,100)**2>4 and Q(63,25)**2>Q(25,4)
assert Q(31,10)**2>Q(3,2)*Q(63,25)**2
assert Q(31,10)>Q(6,5)*Q(63,25)
assert Q(4*60,4*60+10)>Q(19,20)**2
assert Q(2)/(1+Q(19,20))<Q(51,50)**2
assert Q(10,7)**2>2
maxima=[(Q(0),0),(Q(0),0)]
for n in range(61,N+1):
    m=n-1;r=Q(isqrt(10**6*n)+1,1000)
    assert r*r>=n
    for k,(R,K) in enumerate(((Q(203,100),Q(10,7)),(Q(63,25),Q(51,50)))):
        rho=R*r;b=Q(1);total=Q(0)
        for d in range(1,m+1):
            b*=rho/(n-d+1)
            if d<2:continue
            j=n+1-d;c=min(B[d],T[n][n-d])
            if 2*j>=n:
                u=(d-1)*(K+Q(10,7)*tail(Q(8*n,j)))
            else:
                u=rho*rho*Q(5,48)*r
            total+=c*b*u
        assert total<Q(47,50),(n,k,float(total))
        if total>maxima[k][0]:maxima[k]=(total,n)
assert maxima[0][0]<Q(44,100)
assert maxima[1][0]<Q(71,100)
print('PASS central n=61..256, two ranges each; exact uniform upper bounds 44/100, 71/100; maximizing n:',[n for _,n in maxima])
