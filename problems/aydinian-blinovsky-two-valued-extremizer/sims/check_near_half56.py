"""Exact diagnostics for the near-half theorem (not an exhaustive vector proof)."""
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial
from random import Random

n0=10**8
d=F(1,10**6); h=F(1,200); a=F(3,1250); b=F(1,20); E=F(1,10)
checks=[d*n0/(n0-1)/a**2<F(7,40),3*d+12/(h*h*(n0-1))<F(1,200),
 F(41,50)*F(5,16)>F(2501,10000),2*a<h,
 d/(E/8)+F(1,n0-1)/(E/16)**2+2*d+F(1,n0-1)<F(1,200),
 4*h<E/4,b*b/(E/2+b*b)<F(219,1000)**2,
 1/(1-a*a/(2*b*b))<F(501,500),
 sum(F(25,2)**i/factorial(i) for i in range(30))>200000,
 (F(219,1000)+F(1,100000))*F(501,500)<F(11,50),
 F(41,50)*F(39,100)>F(2501,10000),
 ((1-d)/2)**2-F(1,n0-1)>F(2499,10000),((1+d)/2)**2<F(2501,10000),
 (d*n0/2+1)/(n0-2)<F(1,1000),F(6,n0-5)<F(1,10**6),
 F(499,1000)*F(501,1000)>F(249,1000),
 F(249,1000)*(1-6*F(249,1000))+F(26,10**6)<0,
 F(3,16)+F(12,10**6)<F(19,100),F(249,1000)**2/(4*F(19,100))>F(2,25),
 F(1,4)*F(n0-2,n0-3)<F(251,1000),F(251,1000)*E/F(6,25)**2<F(11,25),
 2*F(2499,10000)*F(14,25)>F(2501,10000),2*(1-E)-F(1,2)**2>F(31,25)**2,
 F(251,1000)*E/F(3,5)**2<F(7,100),F(2499,10000)*(F(93,100)+F(2,25))>F(2501,10000),
 ((1-d)/2-F(1,n0))/((1+d)/2)>F(99,100),F(99,100)*F(31,25)>F(6,5),
 2*F(1,100)*E/F(1,5)**2==F(1,20),2*F(19,20)*F(99,100)==F(1881,1000)]
assert all(checks)

def matchings(indices):
    if not indices:
        yield ()
    else:
        i=indices[0]
        for j in indices[1:]:
            rest=tuple(x for x in indices if x not in (i,j))
            for m in matchings(rest):
                yield ((i,j),)+m

def moment_checks(x):
    n=len(x); p2=sum(y*y for y in x); p4=sum(y**4 for y in x)
    e4=sum(x[i]*x[j]*x[l]*x[m] for i,j,l,m in combinations(range(n),4))
    assert e4==F(p2*p2,8)-F(p4,4)
    count=0
    for k in range(1,n):
        sums=[sum(x[i] for i in u) for u in combinations(range(n),k)]
        lam=[F(comb(k,j),comb(n,j)) if j<=k else F(0) for j in range(5)]
        assert F(sum(y*y for y in sums),len(sums))==F(k*(n-k),n*(n-1))*p2
        rhs=p4*(lam[1]-7*lam[2]+12*lam[3]-6*lam[4])+p2*p2*(3*lam[2]-6*lam[3]+3*lam[4])
        assert F(sum(y**4 for y in sums),len(sums))==rhs
        count+=2
    for k in range(1,n//2+1):
        zs=[]
        for u in combinations(range(n),2*k):
            zs.extend(sum(x[i]*x[j] for i,j in m) for m in matchings(u))
        pe=F(2*k,n*(n-1)); pef=F(2*k*(2*k-2),n*(n-1)*(n-2)*(n-3))
        assert F(sum(z*z for z in zs),len(zs))==pe*F(p2*p2-p4,2)+6*pef*e4
        count+=1
    return count

rng=Random(561231)
count=0
for n in range(4,9):
    for _ in range(32):
        x=[rng.randrange(-10,11) for _ in range(n-1)]; x.append(-sum(x))
        count+=moment_checks(x)
for m in range(256):
    f=[i for i in range(8) if m>>i&1]
    if all(i==j or (i&j)!=i for i in f for j in f):
        assert len(f)<=3
witnesses=0
for n in range(3,201):
    for k in range(1,(n+1)//2):
        assert all((2*k-n*j>=0)==(j==0) for j in range(3))
        assert comb(n-2,k)*n*(n-1)==comb(n,k)*(n-k)*(n-k-1)
        witnesses+=1
print(f'PASS: {len(checks)} rational margins; {count} exact enumerated moment identities; 256 antichains/families; {witnesses} witness ratios.')
