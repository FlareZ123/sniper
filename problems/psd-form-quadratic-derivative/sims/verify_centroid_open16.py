#!/usr/bin/env python3
"""Exact relative-interior certificates at the 4x4 grid centroid."""
from fractions import Fraction as Q
from itertools import permutations, product
from collections import defaultdict
from math import prod, factorial

P=1009
R=[((1,2,3),(1,2,4),1,1),((1,2,3),(1,3,4),1,-1),
   ((1,2,4),(2,3,4),-1,1),((1,2,3),(2,3,4),-1,-1),
   ((1,2,3),(2,3,5),1,-1),((1,2,4),(2,3,5),1,1),
   ((1,3,5),(2,3,4),1,-1),((1,2,5),(2,3,5),-1,1),
   ((2,3,5),(1,3,4),1,1),((1,3,4),(2,3,5),1,-1),
   ((1,4,6),(2,3,5),1,1),((1,3,7),(2,5,6),-1,-1)]
R=[(Q(2*(p*prod(b)-q*prod(c)),sum(x*x for x in b)-sum(x*x for x in c)),b,c,p,q) for b,c,p,q in R]
S8=[(-22,(12,6,6),(9,9,9),-1,-1),(-20,(28,28,21),(14,7,7),-1,1),
   (-12,(20,15,10),(15,0,0),-1,1),(-5,(12,12,4),(4,4,4),-1,1),
   (0,(1,1,0),(1,0,0),1,1),(0,(2,2,0),(2,1,0),1,1),
   (0,(3,2,0),(3,0,0),1,1),(1,(1,1,1),(1,0,0),1,1),
   (1,(8,8,0),(8,8,0),1,1),(2,(1,0,0),(1,0,0),1,1),
   (3,(3,1,1),(3,0,0),1,1),(8,(4,3,3),(4,3,0),1,1)]
S3=[(-22,(12,6,6),(9,9,9),-1,-1),(-5,(12,12,4),(4,4,4),-1,1),
   (0,(1,1,0),(1,0,0),1,1),(0,(3,3,0),(2,2,0),1,1),
   (1,(1,1,1),(1,0,0),1,1),(1,(8,8,0),(8,8,0),1,1),
   (2,(1,0,0),(1,0,0),1,1),(3,(3,1,1),(3,0,0),1,1),
   (3,(4,0,0),(4,0,0),1,1),(8,(4,3,3),(4,3,0),1,1),
   (16,(4,3,2),(4,2,2),1,-1),(49,(76,76,57),(19,19,19),1,-1)]
E=[(6,0,0,0,0,0,0),(4,2,0,0,0,0,0),(3,1,1,1,0,0,0),
   (2,4,0,0,0,0,0),(2,2,2,0,0,0,0),(2,2,0,0,2,0,0),
   (1,3,1,1,0,0,0),(1,1,1,1,2,0,0),(0,6,0,0,0,0,0),
   (0,4,2,0,0,0,0),(0,4,0,0,2,0,0),(0,2,2,2,0,0,0),
   (0,2,2,0,2,0,0),(0,1,1,1,1,1,1)]

def comps(n,d):
    if d==1:yield (n,);return
    for i in range(n+1):
        for p in comps(n-i,d-1):yield (i,*p)

def ch(e):return ((e[1]+e[3])%2,(e[2]+e[3])%2,(e[4]+e[6])%2,(e[5]+e[6])%2)
def node(seed):
    s,b,c,p,q=seed
    return (s,p*b[0],b[1],b[2],q*c[0],c[1],c[2])
def smooth(v):
    s,*z=v;x=z[:3];y=z[3:]
    assert 2*(prod(x)-prod(y))==s*(sum(t*t for t in x)-sum(t*t for t in y))
    g=[sum(t*t for t in y)-sum(t*t for t in x)]+[2*(prod(x[j] for j in range(3) if j!=i)-s*x[i]) for i in range(3)]+[2*(-prod(y[j] for j in range(3) if j!=i)+s*y[i]) for i in range(3)]
    return any(g)
assert all(smooth(node(s)) for s in R+S8+S3)

def moment(seed):
    s,b,c,p,q=seed
    def av(v,k):return Q(sum(prod(x**y for x,y in zip(v,z)) for z in permutations(k)),6)
    return [s**e[0]*Q(1,2)*(av(b,e[1:4])*av(c,e[4:])*p**(e[1]%2)*q**(e[4]%2)+av(c,e[1:4])*av(b,e[4:])*q**(e[1]%2)*p**(e[4]%2)) for e in E]

def multi(e):return factorial(sum(e))//prod(factorial(i) for i in e)
sgn=[s for s in product([-1,1],repeat=3) if prod(s)==1]
G=[(1,*b,*c) for b in sgn for c in sgn]
def target(e,t,a):
    ans=Q(0)
    for i in range(7):
        f=list(e);f[i]-=2
        if f[i]<0:continue
        q=Q(sum(prod(x**j for x,j in zip(v,f)) for v in G),16)
        if f==[4,0,0,0,0,0,0]:q+=t
        ans+=q*Q(multi(f),multi(e))*(a if i==0 else 1)
    return ans

wr=[Q(1,1000)/max(abs(s),*b,*c)**6 for s,b,c,p,q in R]
mr=[moment(s) for s in R]
for t,a,S in [(8,Q(1),S8),(3,Q(4,3),S3)]:
    ms=[moment(s) for s in S]
    b=[target(e,t,a)-sum(w*m[i] for w,m in zip(wr,mr)) for i,e in enumerate(E)]
    A=[[Q(m[i]) for m in ms]+[b[i]] for i in range(len(E))]
    for j in range(12):
        k=next(k for k in range(j,len(A)) if A[k][j]);A[j],A[k]=A[k],A[j]
        v=A[j][j];A[j]=[x/v for x in A[j]]
        for k in range(len(A)):
            if k!=j and A[k][j]:
                v=A[k][j];A[k]=[x-v*y for x,y in zip(A[k],A[j])]
    assert all(not any(r) for r in A[12:]);ws=[A[j][-1] for j in range(12)]
    assert all(w>0 for w in wr+ws)
    for i,e in enumerate(E):assert sum(w*m[i] for w,m in zip(wr+ws,mr+ms))==target(e,t,a)
    print('PASS t,a',t,a,'24 strictly positive rational orbit weights; 14 exact moment equations; all smooth')

V=set()
for s,b,c,p,q in R:
    for u in set(permutations(b)):
        for v in set(permutations(c)):
            z=(s,p*u[0],u[1],u[2],q*v[0],v[1],v[2]);V.add(z);V.add((s,*z[4:],*z[1:4]))
assert len(V)==864
W=[]
for v in sorted(V):
    z=[Q(x) for x in v]
    W.append([[pow(x.numerator*pow(x.denominator,-1,P)%P,k,P) for k in range(7)] for x in z])
D=defaultdict(list)
for e in comps(6,7):D[ch(e)].append(e)

def rank(es,limit):
    piv={}
    for w in W:
        r=[prod(w[i][k] for i,k in enumerate(e))%P for e in es]
        for j in sorted(piv):
            if r[j]:
                v=r[j];p=piv[j];r=[(x-v*y)%P for x,y in zip(r,p)]
        j=next((i for i,x in enumerate(r) if x),None)
        if j is not None:
            a=pow(r[j],-1,P);piv[j]=[(x*a)%P for x in r]
            if len(piv)==limit:return limit
    return len(piv)

rr=[]
for c,es in sorted(D.items()):
    expect=90 if not any(c) else 56 if not any(c[:2]) or not any(c[2:]) else 46
    r=rank(es,expect);assert r==expect,(c,r,expect);rr.append(r)
assert sum(rr)==840
print('PASS sign-character modular ranks',rr,'total',sum(rr),'=924-84')
