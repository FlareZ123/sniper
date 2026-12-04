"""Exact sufficient cutoffs from Agent28 priority repair and existing lower bounds."""
from fractions import Fraction as F
from functools import lru_cache
from math import comb,prod,isqrt
@lru_cache(None)
def D(j,a):
    if a<=0:return 0
    if j<2:return 10**30
    return min(comb(s,2)*x*x+D(j//s,max(0,a-(s-1)*x))
               for s in range(2,j+1) for x in range(1,(a+s-2)//(s-1)+1))
def Fp(p,b):
    S=max(6,isqrt(12*b+8)+1)
    terms=[]
    for j in range(4,p+1):
        a=2
        while D(j,a)<=b:a+=1
        terms.append(a)
    return max(2*p,(p*S+2)//3,S+sum(terms))
@lru_cache(None)
def J(a,t,r):
    return sum((F((-1)**(j+1)*comb(a,j),prod(j*(t-1)+i for i in range(1,r+1)))
                for j in range(1,a+1)),F(0)) # r=1,2 so (r-1)!=1
@lru_cache(None)
def R(p,t,r):
    return max((p-s+1)*((r-s%r)*J(s//r,t,r)+(s%r)*J(s//r+1,t,r))
               for s in range(r,p+1))
L9=[57,61,65,68,72,76,79,83,87,90,94,98,102,106,109,112,115,119,122,125,128,132,135,138,141,144,148,151,154,157,161,164,167,170,174,177]
OLD={10:124,11:157,12:197,13:240,14:288,15:340,16:399,17:463,18:531,19:605,20:685}
EXPECTED={10:89,11:109,12:130,13:154,14:180,15:206,16:234,17:265,18:296,19:331,20:366}
for p,old in OLD.items():
    # Only existence of a successful (r,t) matters. No minimization completeness needed.
    opts=[(r,t,R(p,t,r)) for r in (1,2) for t in range(1,2*old//p+2)]
    prefix=10**30; failed=[]; holes=[]; witnesses={}
    for q in range(old):
        prefix=min(prefix,Fp(p,q)-q)
        if q<p:continue
        l9=L9[q-9] if q<=44 else 177+2*(q-44)
        lower=max(l9+2*(p-9),3*q+prefix)
        upper,r,t=min((r*q+p*t+int(q*rr),r,t) for r,t,rr in opts)
        if upper>=lower:failed.append(q)
        else:witnesses[q]=(lower,upper,r,t)
    cut=1+max(failed,default=p-1)
    assert all(q in witnesses for q in range(cut,old))
    # Report solved intervals below cutoff as well, so agents can avoid repetition.
    ints=[]
    for q in sorted(witnesses):
        if ints and q==ints[-1][1]+1:ints[-1][1]=q
        else:ints.append([q,q])
    assert cut==EXPECTED[p]
    if p==10:assert ints==[[30,55],[89,123]]
    print(p,old,cut,ints,witnesses.get(cut),flush=True)
print("PASS",sum(OLD[p]-p for p in OLD),"exact finite comparisons")
