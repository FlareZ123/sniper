"""Exact diagnostic: labelled gain-graph EGF vs direct prime-field rank enumeration,
and the finite rational part of the untruncated boundary threshold proof."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb, factorial


def mul(a,b,n):
    out=[Q(0)]*(n+1)
    for i,x in enumerate(a):
        if i>n: break
        for j,y in enumerate(b[:n+1-i]):
            out[i+j]+=x*y
    return out


def exp(a,n):
    assert a[0]==0
    out=[Q(1)]+[Q(0)]*n
    for k in range(1,n+1):
        out[k]=sum(j*a[j]*out[k-j] for j in range(1,k+1))/k
    return out


def egf(n,r,q,x,y):
    k=n-r
    b=(q-1)*y
    t=[Q(0)]+[Q(j**(j-1),factorial(j))*b**(j-1) for j in range(1,n+1)]
    u=t[:]
    for i,v in enumerate(mul(t,t,n)):
        u[i]-=b*v/2
    powu=[Q(1)]+[Q(0)]*n
    for _ in range(k):
        powu=mul(powu,u,n)
    a=[x*v for v in t]
    bt=[b*v for v in t]
    beta=Q(q-2,2*(q-1))
    power=bt[:]
    for j in range(2,n+1):
        power=mul(power,bt,n)
        for i,v in enumerate(power):
            a[i]+=beta*v/j
    return mul(powu,exp(a,n),n)[n]*factorial(n)/factorial(k)


def rank(cols,q,n):
    """Gaussian elimination modulo a prime q (brute diagnostic only)."""
    a=[list(c) for c in cols]; j=0
    for i in range(n):
        row=next((k for k in range(j,len(a)) if a[k][i]%q),None)
        if row is None:
            continue
        a[j],a[row]=a[row],a[j]
        v=pow(a[j][i],-1,q)
        a[j]=[(z*v)%q for z in a[j]]
        for k in range(j+1,len(a)):
            v=a[k][i]; a[k]=[(z-v*w)%q for z,w in zip(a[k],a[j])]
        j+=1
        if j==len(a):
            break
    return j


def columns(n,q):
    for i in range(n):
        yield tuple(int(i==j) for j in range(n)),1
    for i,j in combinations(range(n),2):
        for l in range(1,q):
            yield tuple(1 if k==i else l if k==j else 0 for k in range(n)),2


def brute(n,r,q,x,y):
    total=Q(0)
    for b in combinations(list(columns(n,q)),r):
        if rank([c for c,_ in b],q,n)==r:
            z=sum(k==1 for _,k in b)
            total+=x**z*y**(r-z)
    return total


for q in (2,3,5):
    for n in range(2,5):
        for r in range(1,n+1):
            if comb(n+(q-1)*comb(n,2),r)>100000:
                continue
            for x,y in [(Q(1),Q(1)),(Q(0),Q(2,3)),(Q(1,3),Q(2,5))]:
                assert egf(n,r,q,x,y)==brute(n,r,q,x,y),(n,r,q,x,y)
print("EGF equals brute force finite-field rank enumeration")


def zrec(r,beta):
    z=Q(0)
    for j in range(1,r-1):
        z=j*(beta+z)/(r+z)
    return z


def boundary(r,beta):
    return zrec(r,beta)>=1-2*beta


for r in range(11,23):
    assert boundary(r,Q(1,4))
assert sum(Q(3,4)**j for j in range(1,5))>2
for q,threshold in [(3,11),(4,6),(5,5),(7,4),(8,3)]:
    beta=Q(q-2,2*(q-1))
    assert all(not boundary(r,beta) for r in range(2,threshold))
    assert all(boundary(r,beta) for r in range(threshold,23))
print("all finite threshold tests pass; monotone beta and four-step bound cover rest")
