# Exact independent-comparison test for the all-tail numerator theorem.
from math import comb, factorial
from fractions import Fraction
import random
from pathlib import Path
namespace={}
base=Path(__file__).with_name('shifted-full-agent70.py')
exec(base.read_text().split('nsmall=nlarge=nliteral=0')[0],namespace)
C,beta,cofactors,inners,old_moment=(namespace[k] for k in ('C','beta','cofactors','inners','old_moment'))

def mullinear(poly,constant):
    z=[0]*(len(poly)+1)
    for i,c in enumerate(poly):
        z[i]+=constant*c
        z[i+1]+=c
    return z

def cert(lam,mu):
    a,r,s=lam[0],len(lam),len(mu);B=lam[1];m=r-s-1
    U=cofactors(lam,mu)
    rows=[]
    for j in range(s,r-1):
        p=[0]*(B+1)
        for i in range(j+1):
            f=j-i;q=lam[i+1]-f
            for h in range(q,B-f+1):
                p[h]+=abs(U[j][i])*C(B-q-f,h-q)
        assert all(0<=v<=C(B,h) for h,v in enumerate(p))
        assert all(v==C(B,h) for h,v in enumerate(p) if B-h<j-s+1)
        if rows: assert all(v>=u for u,v in zip(rows[-1],p))
        rows.append(p)
    q=[0]*(B+m+1)
    for h in range(B+1):
        q[h+m]+=C(B,h)-rows[-1][h]
        q[h]+=rows[0][h]
        for l in range(1,m):q[h+l]+=rows[l][h]-rows[l-1][h]
    assert all(v>=0 for v in q)
    assert all(v==0 for h,v in enumerate(q) if h<m or h>B)
    assert q[m]>0
    new=[0]*(B-m+1)
    for h in range(m,B+1):
        fac=factorial(s+h)//factorial(s)*q[h]
        poly=[fac]
        for k in range(1,B-h+1):poly=mullinear(poly,B-s+k)
        for i,c in enumerate(poly):new[i]+=c
    e=[0]*r
    for j in range(r-2,-1,-1):
        e[j+1]=(0 if j<s else (-1)**j)-sum(e[i]*(C(lam[i]-mu[j]+i-j-1,lam[i]-mu[j]) if j<s else C(lam[i]+i-j-2,lam[i]-1)) for i in range(j+2,r))
    J=[(-1)**(s+k)*C(s+k,k)*sum(e[i]*C(lam[i]+i-1,lam[i]-1-k) for i in range(1,r)) for k in range(B)]
    J.append(0)
    K=[2*(j+s+1)*J[j]-(j+1)*J[j+1] for j in range(B)]
    old=[0]*B
    for j,k in enumerate(K):
        poly=[k]
        for l in range(B):
            if l!=j:poly=mullinear(poly,B+2+l)
        for i,c in enumerate(poly):old[i]+=c
    while old and old[-1]==0:old.pop()
    assert new==old,(lam,mu,new,old)
    assert all(v>0 for v in new)
    return len(new)

n=coeffs=0
for a in range(2,9):
    for mask in range(1,1<<(a-1)):
        lam=(a,)+tuple(j for j in range(a-1,0,-1) if mask>>(j-1)&1)
        for mu in inners(lam):
            if len(lam)-len(mu)<2:continue
            coeffs+=cert(lam,mu);n+=1
rng=random.Random(70121042)
for i in range(250):
    r=rng.randint(2,18);lam=tuple(sorted(rng.sample(range(1,81),r),reverse=True));s=rng.randrange(r-1);mu=[]
    for j in range(s):
        hi=min(lam[j]-1,lam[j+1],mu[-1]-1 if mu else lam[0])
        if hi<1:break
        mu.append(rng.randint(1,hi))
    cert(lam,tuple(mu))
print('PASS',n,'exhaustive connected shapes;',coeffs,'positive coefficients; 250 larger random shapes; exact nested Bernstein and old numerator comparisons')
