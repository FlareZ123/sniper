# Direct rational identity comparison on distinct numerical high nodes.
from math import prod,factorial
from fractions import Fraction as F
import random

def rising(x,n):return prod(range(x,x+n))
def direct(M,Q,x):
    return sum((F(1,x+m-q)-F(factorial(q-1)*prod(q-x-u for u in M if u!=m),rising(x+m-q,q)*prod(m-u for u in M if u!=m))) for q in range(1,Q+1) for m in M if m>=q)
def reduced(L,b,Q,x):
    h=len(b);V=prod(L[j]-L[i] for j in range(len(L)) for i in range(j));FL=prod(rising(x,m) for m in L);FH=[rising(x+v,Q) for v in b];D=[prod(Q+v-m for m in L) for v in b];Dprod=prod(D);Fprod=prod(FH);tot=0
    for q in range(1,Q+1):
        tot+=sum(V*FL*Dprod*Fprod//(x+m-q) for m in L if m>=q)+sum(V*FL*Dprod*Fprod//(x+v+Q-q) for v in b)
        for j,m in enumerate(L):
            if m<q:continue
            low=factorial(q-1)*((-1)**(len(L)-1-j))*prod(L[k]-L[i] for k in range(len(L)) if k!=j for i in range(k) if i!=j)*rising(x,m-q)*prod(rising(x,u)*(q-x-u) for i,u in enumerate(L) if i!=j)
            tot-=low*prod(FH[k]*(D[k]//(Q+b[k]-m))*(x+b[k]+Q-q) for k in range(h))
        W=[x+v for v in range(Q-q,Q)]+[x+Q-q]+[Q-m for m in L];dp=[1]+[0]*(len(W)-1)
        for v in b:
            dp=[sum(dp[s]*rising(x+v,Q-q)*prod(v+c for i,c in enumerate(W) if not s<=i<=t) for s in range(t+1)) for t in range(len(W))]
        tot-=V*factorial(q-1)*FL*prod(q-x-m for m in L)*dp[-1]
    return tot,V*FL*Dprod*Fprod
rng=random.Random(9217)
for i in range(200):
    Q=rng.randint(2,10);L=sorted(rng.sample(range(Q),rng.randint(2,min(Q,5))));b=sorted(rng.sample(range(20),rng.randint(1,6)));x=rng.randint(1,12)
    n,den=reduced(L,b,Q,x)
    assert F(n,den)==direct(L+[Q+v for v in b],Q,x),(L,b,Q,x)
print('PASS 200 direct rational identity evaluations')
