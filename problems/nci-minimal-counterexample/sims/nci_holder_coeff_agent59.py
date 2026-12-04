#!/usr/bin/env python3
"""Integer-only Holder/parallel-class certificate for AG(2,47), 19-edge gadget and exact coefficients.
No optimization libraries or floating-point arithmetic are needed.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb

q=47; r=q+1; v=q*q; h=19; N=115; H=129
D=64; P=48; B=64; SUMQ=1<<64
S_ROWS=[(1478,-296),(1414,-279),(1363,-266)]
J_ROWS=[(995,995,-350,-350,169),(1380,1541,-299,-313,-437),(881,979,-283,-293,91),(1331,1429,-287,-297,-352)]

triples=[(5,7,9),(2,6,9),(1,6,8),(3,4,9),(3,5,8),(0,4,10),(2,4,8),(1,3,7),(4,6,7),(2,3,10),(1,9,10),(0,3,6),(0,1,5),(0,2,7),(5,6,10),(0,8,9),(7,8,10)]
used=[p for e in triples for p in combinations(e,2)]
assert len(used)==len(set(used))==51
pairs=[e for e in combinations(range(11),2) if e not in set(used)]
assert pairs==[(1,2),(1,4),(2,5),(4,5)]
pairs.remove((1,2))
pairs.remove((4,5))
edges=pairs+triples
edges[0]+=tuple(range(11,21))
assert len(edges)==h and sum(len(e)-1 for e in edges)==q-1
assert all(2<=len(e)<q for e in edges)
assert all(len(set(e)&set(f))<=1 for e,f in combinations(edges,2))
W=tuple(sorted(sum(x in e for e in edges)-1 for x in range(q)))
assert W==(-1,)*26+(0,)*10+(4,)*11 and sum(W)==h-1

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

# If n/d is the local admissibility probability and d is its number
# of assignments, each summand of the Holder generating polynomial is
# d*(n/d)**r * 2**(theta.features/D). Round it UP to a multiple of 2**-B.
def moment_upper(terms,row):
    mhat=0
    for n,d,features in terms:
        if not n:continue
        m,k=divmod(dot(row,features),D)
        a=n**r*R[k]; b=d**(r-1)
        shift=m+B-P
        if shift>=0:a<<=shift
        else:b<<=-shift
        mhat+=ceildiv(a,b)
    return mhat

sterms=[(S[x],SA[x],(x,x*(x-1))) for x in range(q+1)]
jterms=[(J[x][y],JA[x][y],(x,y,x*(x-1),y*(y-1),x*y)) for x in range(q+1) for y in range(q+1-x)]
# Retain the single coefficient, not the value of the polynomial at 1.
# Each input coefficient is rounded upward separately to a multiple of 2^-B.
def coefficients(row):
    p=[moment_upper([term],row) for term in sterms]
    acc=[1]
    for _ in range(q):
        out=[0]*min(len(acc)+q,H+1)
        for i,a in enumerate(acc):
            for j in range(min(q,len(out)-i-1)+1):out[i+j]+=a*p[j]
        acc=out
    return acc
SC=[coefficients(row) for row in S_ROWS]
JM=[moment_upper(jterms,row) for row in J_ROWS]

# Each upper bound is (Mhat/2**B)**q times 2**(-dot(row,target)/(D*r)),
# with integer target coordinates scaled by r. Round the global exponent
# downward (losing less than a factor of two), then the whole term upward
# to a multiple of 2**-64.
def bound_ceiling(mhat,row,target):
    floor_exp=dot(row,target)//(D*r)
    shift=B*q+floor_exp-64
    num=mhat**q
    if shift>=0:return ceildiv(num,1<<shift)
    return num<<(-shift)

def coeff_ceiling(coeff,row,target):
    floor_exp=dot(row,target)//(D*r)
    shift=B*q+floor_exp-64
    if shift>=0:return ceildiv(coeff,1<<shift)
    return coeff<<(-shift)

def best(rows,M,target):return min(bound_ceiling(m,row,target) for row,m in zip(rows,M))

sc=0
for t in range(N,H+1):sc+=min(coeff_ceiling(c[t],row,(r*t,t*(t-1))) for c,row in zip(SC,S_ROWS))
ps=[(s,t) for t in range(1,N) for s in range(max(1,N-t),t+1) if s+t>H]
assert len(ps)==2500
jc=sum(best(J_ROWS,JM,(r*s,r*t,s*(s-1),t*(t-1),s*t)) for s,t in ps)
assert sc+jc<SUMQ
order=v+(h+1)*q*r+2
assert order==47331
print('single ceilings',sc,'joint ceilings',jc,'denominator',SUMQ,flush=True)
print('PASS: expected forbidden events < 1; order',order,'single sizes',H-N+1,'joint profiles',len(ps),flush=True)
