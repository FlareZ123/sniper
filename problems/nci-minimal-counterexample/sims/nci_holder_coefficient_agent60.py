#!/usr/bin/env python3
"""Integer-only coefficient-refined Holder certificate, AG(2,41)."""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb

q=41; r=q+1; v=q*q; h=26; N=110; H=125
D=64; P=48; B=64; SUMQ=1<<64
S_ROWS=[(1039,-189),(1033,-187),(1027,-185),(1017,-182),(1005,-179)]
J_ROWS=[(828,1040,-161,-190,-243),(844,1043,-164,-192,-241),
        (867,1048,-169,-195,-233),(876,1040,-175,-201,-208),
        (673,831,-181,-210,26),(729,729,-203,-203,68),
        (717,755,-201,-205,78),(734,734,-197,-197,79),
        (724,724,-190,-190,76)]
tr=(0,1,2); used=set(combinations(tr,2))
edges=[e for e in combinations(range(8),2) if e not in used]+[tr]
assert edges[0]==(0,3)
edges[0]+=tuple(range(8,21))
assert len(edges)==h and sum(len(e)-1 for e in edges)==q-1
assert all(2<=len(e)<q for e in edges)
assert all(len(set(e)&set(f))<=1 for e,f in combinations(edges,2))
W=Counter(sum(x in e for e in edges)-1 for x in range(q))
assert W==Counter({-1:20,0:13,5:3,6:5})
assert sum(a*p for a,p in W.items())==h-1

sd={(0,0):1}; jd={(0,0,0,0):1}
for a,p in sorted(W.items(),key=lambda z:z[1]):
    sn=defaultdict(int); jn=defaultdict(int)
    for i in range(p+1):
        c=comb(p,i)
        for (x,u),n in sd.items(): sn[x+i,u+a*i]+=c*n
        for j in range(p-i+1):
            cc=c*comb(p-i,j)
            for (x,y,u,w),n in jd.items(): jn[x+i,y+j,u+a*i,w+a*j]+=cc*n
    sd,jd=sn,jn
S=[0]*(q+1); SA=[0]*(q+1)
J=defaultdict(int); JA=defaultdict(int)
for (x,u),n in sd.items():
    SA[x]+=n
    if -1<=u<=h:S[x]+=n
for (x,y,u,w),n in jd.items():
    JA[x,y]+=n
    if -1<=u<=h and -1<=w<=h and -1<=u+w<=h:J[x,y]+=n
assert all(SA[x]==comb(q,x) for x in range(q+1))
assert all(JA[x,y]==comb(q,x)*comb(q-x,y) for x in range(q+1) for y in range(q+1-x))
del sd,jd,sn,jn
print("exact local assignment counts PASS",flush=True)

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
def ceildiv(a,b): return (a+b-1)//b
def dot(a,b): return sum(x*y for x,y in zip(a,b))

def moment_term(n,d,features,row):
    if not n:return 0
    m,k=divmod(dot(row,features),D)
    a=n**r*R[k]; b=d**(r-1)
    shift=m+B-P
    if shift>=0:a<<=shift
    else:b<<=-shift
    return ceildiv(a,b)

def bound_ceiling(num,row,target):
    exp=dot(row,target)//(D*r)
    shift=B*q+exp-64
    return ceildiv(num,1<<shift) if shift>=0 else num<<(-shift)

# Retain the single trace coefficient exactly, using nonnegative integer
# convolution after upward rounding of each base coefficient.
single_bounds=[[] for _ in range(N,H+1)]
for row in S_ROWS:
    poly=[moment_term(S[x],SA[x],(x,x*(x-1)),row) for x in range(q+1)]
    out=[1]
    for _ in range(q):
        new=[0]*min(len(out)+q,H+1)
        for x,a in enumerate(out):
            for y in range(min(q,len(new)-x-1)+1):new[x+y]+=a*poly[y]
        out=new
    for t in range(N,H+1):
        single_bounds[t-N].append(bound_ceiling(out[t],row,(r*t,t*(t-1))))
sc=sum(min(bs) for bs in single_bounds)
assert sc==7245789004525632808
print("single",sc,flush=True)

# For joint pairs the evaluation bound already has adequate margin.
terms=[(J[x,y],JA[x,y],(x,y,x*(x-1),y*(y-1),x*y))
       for x in range(q+1) for y in range(q+1-x)]
JM=[sum(moment_term(n,d,f,row) for n,d,f in terms)**q for row in J_ROWS]
pairs=[(s,t) for t in range(1,N) for s in range(1,t+1) if s+t>H]
assert len(pairs)==2209
jc=sum(min(bound_ceiling(m,row,(r*s,r*t,s*(s-1),t*(t-1),s*t))
           for m,row in zip(JM,J_ROWS)) for s,t in pairs)
assert jc==440882087093743025
assert sc+jc<SUMQ
order=v+(h+1)*q*r+2
assert order==48177
print("PASS",order,sc,jc,SUMQ,flush=True)
