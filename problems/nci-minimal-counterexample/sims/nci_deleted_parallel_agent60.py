#!/usr/bin/env python3
"""Exact certificate for a losing lattice on a truncated AG(2,49).
No third-party packages, floating-point arithmetic only for diagnostic display.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial
from functools import lru_cache

q=49; v=q*q; b=q*(q+1); r=q+1; h=21
D=21; N=126; H=130; scale=4096
K=32; Q=1<<K; SUMQ=1<<64
triples=[(5,7,9),(2,6,9),(1,6,8),(3,4,9),(3,5,8),(0,4,10),(2,4,8),(1,3,7),(4,6,7),(2,3,10),(1,9,10),(0,3,6),(0,1,5),(0,2,7),(5,6,10),(0,8,9),(7,8,10)]
removed=[e for tr in triples for e in combinations(tr,2)]
assert len(removed)==len(set(removed))==51
edges=[tuple(e) for e in combinations(range(11),2) if e not in set(removed)]+triples
edges[0]+=tuple(range(11,21))
assert len(edges)==h and sum(len(e)-1 for e in edges)==q-1
assert all(len(set(e)&set(f))<=1 for e,f in combinations(edges,2))
W=tuple(sorted(sum(x in e for e in edges)-1 for x in range(q)))
assert W==(-1,)*28+(0,)*10+(4,)*7+(5,)*4 and sum(W)==h-1

# Rigorous rational upper bound for 2**z, via atanh expansion for ln 2
# and exp Taylor remainder.  For 0<=u<1, 0<=u*ln2<1.
J=22
L=sum((F(2, (2*i+1)*3**(2*i+1)) for i in range(J)),F(0)) + F(2, (2*J+1)*3**(2*J+1))*F(9,8)
assert L<1
@lru_cache(None)
def power2_upper(z):
    z=F(z); m=z.numerator//z.denominator; u=z-m
    if not u:
        return F(2**m) if m>=0 else F(1,2**(-m))
    t=u*L; term=F(1); ans=term
    for j in range(1,19):
        term=term*t/j; ans+=term
    ans+=F(2,factorial(19))
    # Relative rounding with 48-bit mantissa, before scaling by 2**m.
    a=ceilfrac(ans*(1<<48)); ans=F(a,1<<48)
    return ans*2**m if m>=0 else ans/2**(-m)

def ceilfrac(x):
    return -(-x.numerator//x.denominator)

# Exact counts: uniform assignment of the line labels.
sd={(0,0):1};jd={(0,0,0,0):1}
for a,p in Counter(W).items():
    sn=defaultdict(int);jn=defaultdict(int)
    for i in range(p+1):
        c=comb(p,i)
        for (x,s),n in sd.items():sn[x+i,s+a*i]+=c*n
        for j in range(p-i+1):
            cc=c*comb(p-i,j)
            for (x,y,s,t),n in jd.items():jn[x+i,y+j,s+a*i,t+a*j]+=cc*n
    sd,jd=sn,jn
single=[0]*(q+1);joint=[[0]*(q+1-x) for x in range(q+1)]
single_all=[0]*(q+1);joint_all=[[0]*(q+1-x) for x in range(q+1)]
for (x,s),n in sd.items():
    single_all[x]+=n
    if -1<=s<=h:single[x]+=n
for (x,y,s,t),n in jd.items():
    joint_all[x][y]+=n
    if -1<=s<=h and -1<=t<=h and -1<=s+t<=h:joint[x][y]+=n
assert all(single_all[x]==comb(q,x) for x in range(q+1))
assert all(joint_all[x][y]==comb(q,x)*comb(q-x,y) for x in range(q+1) for y in range(q+1-x))

# Reuse Agent35's polynomial lower bounds on the local negative logs.
sp=(-6560,6560,-1045,3)
jp=[(-32264,32264,-8403,4042,18),(-15964,15964,-2801,-3862,6)]
A,B,C,Z=sp
def ps(x):return F(A+B*x+C*x*(x-1),Z*scale)
def pj(j,x,y):
    a,c,e,g,z=jp[j]
    return F(a+c*(x+y)+e*(x*(x-1)+y*(y-1))+g*x*y,z*scale)
def es(t):return F(A*b+B*r*t+C*t*(t-1),Z*scale)
def ej(j,s,t):
    a,c,e,g,z=jp[j]
    return F(a*b+c*r*(s+t)+e*(s*(s-1)+t*(t-1))+g*s*t,z*scale)

for x in range(q+1):
    assert single[x]*power2_upper(ps(x))<=single_all[x],x
for x in range(q+1):
    for y in range(q+1-x):
        for j in range(len(jp)):
            assert joint[x][y]*power2_upper(pj(j,x,y))<=joint_all[x][y],(j,x,y)
print('exact local inequalities PASS',flush=True)

# The omitted lines are pairwise disjoint; weight each occupancy by a
# rigorous dyadic upper bound on the factor lost by deleting its line.
U=[ceilfrac(Q*power2_upper(ps(x))) for x in range(q+1)]
V=[[[ceilfrac(Q*power2_upper(pj(j,x,y))) for y in range(q+1-x)] for x in range(q+1)] for j in range(len(jp))]
assert all(u>0 for u in U)
poly=[comb(q,x)*U[x] for x in range(q+1)]
P=[1]
for _ in range(D):
    T=[0]*min(len(P)+q,H+1)
    for x,a in enumerate(P):
        for y in range(min(q,len(T)-x-1)+1):T[x+y]+=a*poly[y]
    P=T
rest=v-D*q
assert rest>=0
sceil=0
for t in range(N,H+1):
    weighted=sum(a*comb(rest,t-x) for x,a in enumerate(P[:t+1]) if t-x<=rest)
    bound=F(weighted,Q**D)*power2_upper(-es(t))
    sceil+=ceilfrac(SUMQ*bound)
print('single expectation upper',float(F(sceil,SUMQ)),flush=True)

# Greedy multinomial mode: the product p_i**m_i/m_i! is maximized by
# taking the n largest factors in the three decreasing lists p_i/j.
# The next available factor is compared by exact cross multiplication.
def mode(n,a,b,c):
    p=(a,b,c); m=[0,0,0]
    for _ in range(n):
        i=0
        for j in (1,2):
            if p[j]*(m[i]+1)>p[i]*(m[j]+1):i=j
        m[i]+=1
    assert sum(m)==n
    assert all(m[i]==0 or p[i]*(m[j]+1)>=p[j]*m[i] for i in range(3) for j in range(3))
    return m

# Bound all ordered disjoint pairs by the independent-color experiment
# conditioned on totals (s,t,v-s-t). The omitted-line expectations
# factor; the probability of any required residual totals is <= mode.
coeff=[[(comb(q,x)*comb(q-x,y))*V[j][x][y] for x in range(q+1) for y in range(q+1-x)] for j in range(len(jp))]
xy=[(x,y,q-x-y) for x in range(q+1) for y in range(q+1-x)]
pairs=[(s,t) for t in range(1,N) for s in range(max(1,N-t),t+1) if s+t>H]
# One can use the best of the two independently valid upper bounds.
jceil=0
for ix,(s,t) in enumerate(pairs):
    a,b0,c=s,t,v-s-t
    m=mode(rest,a,b0,c)
    # Here each m_i<=target; not needed by the proof, but simplifies exact division.
    assert m[0]<=a and m[1]<=b0 and m[2]<=c
    common_num=comb(rest,m[0])*comb(rest-m[0],m[1])
    common_den=Q**D * a**(a-m[0])*b0**(b0-m[1])*c**(c-m[2])
    ax=[a**x for x in range(q+1)];by=[b0**y for y in range(q+1)];cz=[c**z for z in range(q+1)]
    powers=[ax[x]*by[y]*cz[z] for x,y,z in xy]
    bounds=[]
    for j in range(len(jp)):
        val=sum(p*w for p,w in zip(powers,coeff[j]))
        bounds.append(F(val**D*common_num,common_den)*power2_upper(-ej(j,s,t)))
    jceil+=ceilfrac(SUMQ*min(bounds))
    if ix%1000==0:print('pairs processed',ix,'/',len(pairs),flush=True)
print('joint expectation upper',float(F(jceil,SUMQ)),'pairs',len(pairs),flush=True)
assert F(sceil+jceil,SUMQ)<1
order=v+(h+1)*(b-D)+2
assert order==55841
print('PASS: exact expected count <1; order',order,'ceil sums',sceil,jceil,'den',SUMQ,flush=True)
