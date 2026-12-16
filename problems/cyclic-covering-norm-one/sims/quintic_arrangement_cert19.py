"""Exact combinatorial and integral genericity certificate in degree five.
The fixed-seed evaluations establish nonzero minor polynomials in every
odd characteristic by power-of-two gcds. They do not sample finite-field
arrangements or assert that one matrix works for all conditions.
"""
from itertools import combinations
from collections import defaultdict
from random import Random
from math import gcd

def det(a):
    a=[list(r) for r in a]; n=len(a); d=1; sign=1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=a[i][j]*p-a[i][k]*a[k][j]
                assert x%d==0
                a[i][j]=x//d
        for i in range(k+1,n):a[i][k]=0
        d=p
    return sign*a[-1][-1]

m=5;N=1<<m
sigma=lambda s:((s<<1)&(N-1))|(1-((s>>(m-1))&1))
def power(s,k):
    for _ in range(k):s=sigma(s)
    return s
def orbits(k):
    seen=set();O=[]
    for s in range(N):
        if s in seen:continue
        o=[];t=s
        while t not in seen:seen.add(t);o.append(t);t=power(t,k)
        O.append(o)
    return O
assert sorted(map(len,orbits(1)))==[2,10,10,10]
assert all(power(s,5)==N-1-s for s in range(N))
def balanced(S):return all(sum((s>>i)&1 for s in S)==len(S)//2 for i in range(m))
def candidates(delta,k):
    O=orbits(k);ans=set()
    for mask in range(1<<len(O)):
        if sum(len(o) for j,o in enumerate(O) if mask>>j&1)!=2*delta:continue
        S=tuple(sorted(s for j,o in enumerate(O) if mask>>j&1 for s in o))
        if not balanced(S):continue
        if any(set(S)&{power(s,j) for s in S} for j in range(1,k)):continue
        ans.add(S)
    return ans
sets=defaultdict(set)
for d in range(2,9):
    for k in (1,2,5):
        if k*d>16:continue
        ss=candidates(d,k);sets[d]|=ss
        print(d,k,len(ss))
assert [len(sets[d]) for d in range(2,9)]==[75,129,0,5,3,0,2]
assert sets[8]=={tuple(s for s in range(N) if s.bit_count()%2==b) for b in (0,1)}
def base(M,s):
    R=[M[2*i+((s>>i)&1)] for i in range(m)]
    return [(-1)**j*det([[r[k] for k in range(m+1) if k!=j] for r in R]) for j in range(m+1)]
def good(n):return n>0 and n&(n-1)==0
def dot(x,y):return sum(a*b for a,b in zip(x,y))
R={s:0 for d,ss in sets.items() for s in ss}
D={p:0 for p in combinations(range(N//2),2)}
rng=Random(519321)
for i in range(100):
    M=[[rng.randrange(-5,6) for _ in range(m+1)] for _ in range(2*m)]
    P=[base(M,s) for s in range(N)]
    for s in R:
        if good(R[s]):continue
        r=min(len(s)//2+2,m+1)
        for ix in combinations(s,r):
            for cols in combinations(range(m+1),r):
                R[s]=gcd(R[s],det([[P[j][k] for k in cols] for j in ix]))
                if good(R[s]):break
            if good(R[s]):break
    C=[[dot(M[2*j+1-((s>>j)&1)],P[s])*dot(M[2*j+((s>>j)&1)],P[N-1-s]) for j in range(m)] for s in range(N//2)]
    for a,b in D:
        for j,k in combinations(range(m),2):D[a,b]=gcd(D[a,b],C[a][j]*C[b][k]-C[a][k]*C[b][j])
    print('matrix',i,'rank remaining',sum(not good(x) for x in R.values()),'line remaining',sum(not good(x) for x in D.values()),flush=True)
    if all(good(x) for x in (*R.values(),*D.values())):break
else:raise AssertionError('not completed')
print('rank gcds',sorted(set(R.values())),'line gcds',sorted(set(D.values())))
