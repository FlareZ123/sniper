#!/usr/bin/env python3
"""Integer-only Holder/parallel-class certificate for AG(2,53), 13-edge projective-plane gadget and paired parallel classes.
No optimization libraries or floating-point arithmetic are needed.
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import comb, factorial

q=53; r=q+1; v=q*q; h=13; N=128; H=148
D=64; P=48; B=64; SUMQ=1<<64
S_ROWS=[(876,-130),(842,-119)]
J_ROWS=[(675,677,-149,-149,46),(718,882,-115,-132,-169)]

def norm(v):
    a=next(x for x in v if x)
    return tuple(x*a%3 for x in v)
points=sorted({norm(v) for v in product(range(3),repeat=3) if any(v)})
edges=[tuple(i for i,p in enumerate(points) if sum(a*b for a,b in zip(p,c))%3==0) for c in points]
assert len(points)==len(edges)==13 and all(len(e)==4 for e in edges)
edges[0]+=tuple(range(13,26))
assert len(edges)==h and sum(len(e)-1 for e in edges)==q-1
assert all(2<=len(e)<q for e in edges)
assert all(len(set(e)&set(f))<=1 for e,f in combinations(edges,2))
W=tuple(sorted(sum(x in e for e in edges)-1 for x in range(q)))
assert W==(-1,)*27+(0,)*13+(3,)*13 and sum(W)==h-1

# Exact single and joint admissibility counts from grouped assignments.
sd={(0,0):1}; jd={(0,0,0,0):1}
for a,p in Counter(W).items():
    sn=defaultdict(int); jn=defaultdict(int)
    for i in range(p+1):
        c=comb(p,i)
        for (x,u),n in sd.items(): sn[x+i,u+a*i]+=c*n
        for j in range(p-i+1):
            cc=c*comb(p-i,j)
            for (x,y,u,w),n in jd.items(): jn[x+i,y+j,u+a*i,w+a*j]+=cc*n
    sd,jd=sn,jn
S=[0]*(q+1); SA=[0]*(q+1)
J=[[0]*(q+1-x) for x in range(q+1)]; JA=[[0]*(q+1-x) for x in range(q+1)]
for (x,u),n in sd.items():
    SA[x]+=n
    if -1<=u<=h:S[x]+=n
for (x,y,u,w),n in jd.items():
    JA[x][y]+=n
    if -1<=u<=h and -1<=w<=h and -1<=u+w<=h:J[x][y]+=n
assert all(SA[x]==comb(q,x) for x in range(q+1))
assert all(JA[x][y]==comb(q,x)*comb(q-x,y) for x in range(q+1) for y in range(q+1-x))
print('exact local assignment counts PASS',flush=True)

# Dyadic upper bounds for 2**(k/D) by integer root comparisons.
# For k=0 the exact upper is 2**P; otherwise the integer ceiling is
# the least R with R**D >= 2**(D*P+k).
def ceilroot2(k):
    target=1<<(D*P+k)
    lo=1<<P; hi=1<<(P+1)
    while lo<hi:
        m=(lo+hi)//2
        if m**D>=target:hi=m
        else:lo=m+1
    assert lo**D>=target and (lo-1)**D<target
    return lo
R=[ceilroot2(k) for k in range(D)]

def ceildiv(a,b):
    assert a>=0 and b>0
    return (a+b-1)//b

def dot(a,b):return sum(x*y for x,y in zip(a,b))

# For two-class groups, each degree-profile weight is
# (n/d)**(r/2) * 2**(theta.features/D) / (x! y!).
# A pair of classes is a grid. Count simple graphs by stub matchings.
assert r%2==0
def moment_upper(terms,row):
    mhat=0
    for n,d,features,fac in terms:
        if not n:continue
        m,k=divmod(dot(row,features),D)
        a=n**(r//2)*R[k]; b=d**(r//2)*fac
        shift=m+B-P
        if shift>=0:a<<=shift
        else:b<<=-shift
        mhat+=ceildiv(a,b)
    return mhat

sterms=[(S[x],SA[x],(x,x*(x-1)),factorial(x)) for x in range(q+1)]
jterms=[(J[x][y],JA[x][y],(x,y,x*(x-1),y*(y-1),x*y),factorial(x)*factorial(y)) for x in range(q+1) for y in range(q+1-x)]
SM=[moment_upper(sterms,row) for row in S_ROWS]
JM=[moment_upper(jterms,row) for row in J_ROWS]

# Global Holder bound: factorial(s)*factorial(t) times (Mhat/2**B)**(2*q)
# times 2**(-2*dot(row,target)/(D*r)). Floor the exponent, round up.
def bound_ceiling(mhat,row,target,fac):
    floor_exp=2*dot(row,target)//(D*r)
    shift=B*2*q+floor_exp-64
    num=fac*mhat**(2*q)
    if shift>=0:return ceildiv(num,1<<shift)
    return num<<(-shift)
def best(rows,M,target,fac):return min(bound_ceiling(m,row,target,fac) for row,m in zip(rows,M))

sc=sum(best(S_ROWS,SM,(r*t,t*(t-1)),factorial(t)) for t in range(N,H+1))
ps=[(s,t) for t in range(1,N) for s in range(max(1,N-t),t+1) if s+t>H]
assert len(ps)==2862
jc=sum(best(J_ROWS,JM,(r*s,r*t,s*(s-1),t*(t-1),s*t),factorial(s)*factorial(t)) for s,t in ps)
assert sc+jc<SUMQ
order=v+(h+1)*q*r+2
assert order==42879
print('single ceilings',sc,'joint ceilings',jc,'denominator',SUMQ,flush=True)
print('PASS: expected forbidden events < 1; order',order,'single sizes',H-N+1,'joint profiles',len(ps),flush=True)
