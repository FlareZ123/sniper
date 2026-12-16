from math import comb
from fractions import Fraction
from collections import Counter, defaultdict
from itertools import combinations
from functools import lru_cache

# AG(2,49), 17 edge-disjoint triples of 11 positive vertices.
q=49; k=49; v=2401; b=2450; r=50; N=122; S=range(122,146); scale=4096
triples=[(5,7,9),(2,6,9),(1,6,8),(3,4,9),(3,5,8),(0,4,10),(2,4,8),(1,3,7),(4,6,7),(2,3,10),(1,9,10),(0,3,6),(0,1,5),(0,2,7),(5,6,10),(0,8,9),(7,8,10)]
removed=[e for tr in triples for e in combinations(tr,2)]
assert len(removed)==len(set(removed))==51
edges=[tuple(e) for e in combinations(range(11),2) if e not in set(removed)]+triples
edges[0]+=tuple(range(11,21))
h=len(edges)
assert h==21 and sum(len(e)-1 for e in edges)==48
assert all(len(set(e)&set(f))<=1 for e,f in combinations(edges,2))
W=tuple(sorted(sum(x in e for e in edges)-1 for x in range(k)))
assert W==(-1,)*28+(0,)*10+(4,)*7+(5,)*4
assert sum(W)==h-1
assert v+b*(h+1)+2==56303

# The weight distribution under a uniform labeling is exchangeable.
# Grouped integer DP counts all subsets and all ordered disjoint pairs.
def C(n,m):return comb(n,m) if 0<=m<=n else 0
single_counts={(0,0):1}
joint_counts={(0,0,0,0):1}
for a,p in Counter(W).items():
    ds=defaultdict(int);dj=defaultdict(int)
    for i in range(p+1):
        c=C(p,i)
        for (x,s),n in single_counts.items():ds[x+i,s+a*i]+=c*n
        for j in range(p-i+1):
            cc=c*C(p-i,j)
            for (x,y,s,t),n in joint_counts.items():dj[x+i,y+j,s+a*i,t+a*j]+=cc*n
    single_counts=ds;joint_counts=dj
single=[0]*(k+1);joint=[[0]*(k+1-x) for x in range(k+1)]
single_all=[0]*(k+1);joint_all=[[0]*(k+1-x) for x in range(k+1)]
for (x,s),n in single_counts.items():
    single_all[x]+=n
    if -1<=s<=h:single[x]+=n
for (x,y,s,t),n in joint_counts.items():
    joint_all[x][y]+=n
    if -1<=s<=h and -1<=t<=h and -1<=s+t<=h:joint[x][y]+=n
assert all(single_all[x]==comb(k,x) for x in range(k+1))
assert all(joint_all[x][y]==comb(k,x)*comb(k-x,y) for x in range(k+1) for y in range(k+1-x))

@lru_cache(None)
def score(n,d):
    assert 0<n<=d
    return (d**scale//n**scale).bit_length()-1
sp=(-6560,6560,-1045,3)
jp=[(-32264,32264,32264,-8403,-8403,4042,18),(-15964,15964,15964,-2801,-2801,-3862,6)]
A,B,E,D=sp
for x in range(k+1):
    assert single[x]==0 or A+B*x+E*x*(x-1)<=D*score(single[x],single_all[x]),x
for x in range(k+1):
    for y in range(k+1-x):
        if joint[x][y]==0:continue
        z=score(joint[x][y],joint_all[x][y])
        for A,B,Cc,E,F,G,D in jp:
            assert A+B*x+Cc*y+E*x*(x-1)+F*y*(y-1)+G*x*y<=D*z,(x,y,z)

def powupper(z):
    m=z.numerator//z.denominator;u=z-m
    return (1-u/2)*(Fraction(1,2**m) if m>=0 else Fraction(2**(-m)))
A,B,E,D=sp
es=lambda t:Fraction(A*b+B*r*t+E*t*(t-1),D*scale)
def ej(s,t):
    return max(Fraction(A*b+B*r*s+Cc*r*t+E*s*(s-1)+F*t*(t-1)+G*s*t,D*scale) for A,B,Cc,E,F,G,D in jp)
sc=sum(comb(v,t)*powupper(es(t)) for t in S)
pairs=[(s,t) for t in range(1,N) for s in range(max(1,N-t),t+1) if s not in S and t not in S and s+t not in S]
jc=sum(comb(v,s+t)*comb(s+t,s)*powupper(ej(s,t)) for s,t in pairs)
print('local inequalities',k+1,len(jp)*(k+1)*(k+2)//2)
print('single upper',float(sc),'joint upper',float(jc),'sum',float(sc+jc),'residual splits',len(pairs))
assert sc+jc<Fraction(9,10)
print('PASS: exact expectation <9/10; order',v+b*(h+1)+2)
