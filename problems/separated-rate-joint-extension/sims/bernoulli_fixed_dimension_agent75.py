from fractions import Fraction as Q
from math import comb, factorial, prod
from itertools import product
import random

def det(mat):
    a=[list(map(Q,row)) for row in mat];s=Q(1)
    for i in range(len(a)):
        k=next((k for k in range(i,len(a)) if a[k][i]),None)
        if k is None:return Q(0)
        if k!=i:a[k],a[i]=a[i],a[k];s=-s
        p=a[i][i];s*=p
        for k in range(i+1,len(a)):
            r=a[k][i]/p
            for j in range(i+1,len(a)):a[k][j]-=r*a[i][j]
    return s

def falling(n,m):return prod(n-i for i in range(m))
def M(d,v):return [[sum(Q(comb(i,j))*(-v)**(m-j)/factorial(m-j) for j in range(min(i,m)+1)) for m in range(d)] for i in range(d)]
def wdet(d,v,w):
    a=M(d,v)
    return det([[(1-w)*int(i==j)+w*a[i][j] for j in range(d)] for i in range(d)])

def check_thinning(r,c,x):
    q=1+1/c;p=1/q;d=len(r);ws=[x*q**n/(1+x*q**n) for n in r]
    mat=[[falling(n,m)*(1-w+w*p**m) for m in range(d)] for n,w in zip(r,ws)]
    probs=[[w*comb(n,k)*p**k*(1-p)**(n-k)+(1-w)*int(k==n) for k in range(n+1)] for n,w in zip(r,ws)]
    val=Q(0)
    for ns in product(*(range(n+1) for n in r)):
        val+=prod(probs[i][k] for i,k in enumerate(ns))*prod(ns[j]-ns[i] for j in range(d) for i in range(j))
    assert val==det(mat)

def s2(v):return 1-v/4
def s3(v):return (v-4)*(v-2)/8
def s4(v):return (v-2)*(v**3-18*v*v+96*v-96)/192
for v in [Q(i,7) for i in range(50)]:
    for d,formula in [(2,s2),(3,s3),(4,s4)]:assert wdet(d,v,Q(1,2))==formula(v)
print('balanced matrix determinant formulas: 150 PASS')
for v in [Q(i,17) for i in range(70)]:
    for w in [Q(i,11) for i in range(12)]:
        s=w*(1-w)
        assert wdet(2,v,w)==1-v*s
        assert wdet(3,v,w)==1+s*v*(v-6)/2
print('all-tilt Wronskians rank 2/3: 1680 PASS')
rng=random.Random(75)
for i in range(60):
    d=rng.randrange(2,5);r=sorted(rng.sample(range(8),d));c=Q(rng.randrange(1,9),rng.randrange(1,5));x=Q(rng.randrange(1,5),rng.randrange(1,8));check_thinning(r,c,x)
print('literal independent thinning / determinant: 60 PASS')
# Rational bisection of the PSD cutoff, checking all leading determinants.
for d in range(2,11):
    lo=Q(0);hi=Q(4)
    for i in range(27):
        mid=(lo+hi)/2
        if all(wdet(j,mid,Q(1,2))>0 for j in range(2,d+1)):lo=mid
        else:hi=mid
    print('d',d,'d*v bracket',float(d*lo),float(d*hi))
