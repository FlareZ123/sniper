"""Exact joint dimension counts from three geometric passes per width.
Usage: python marked_exact.py 200
Output: exact counts at n<=N and dependence diagnostics at selected n.
"""
from collections import defaultdict
from fractions import Fraction
from math import log,pi,sqrt
import sys

N=int(sys.argv[1]) if len(sys.argv)>1 else 200
# Rows are q-degree, columns are height minus one.  At q-degree i
# all possible height degrees lie between zero and i.
def zero(M):
    return [[0]*(i+1) for i in range(M+1)]
def unit(M):
    a=zero(M);a[0][0]=1;return a
def trim(a,M):
    return [r[:] for r in a[:M+1]]
def divgeom(a,j):
    for i in range(j,len(a)):
        src=a[i-j];dest=a[i]
        for h,v in enumerate(src):
            if v:dest[h+1]+=v
    return a

def counts(N):
    # b_k=f_(k-1)/(D_(k-1)D_k), with b_1=1/(1-xq).
    # b_2=(2/(1-xq)^2-1)/(1-xq^2).
    b1=divgeom(unit(N-1),1)
    yield 1,b1
    if N<2:return
    b2=divgeom(divgeom(unit(N-2),1),1)
    for row in b2:
        for h in range(len(row)):row[h]*=2
    b2[0][0]-=1
    divgeom(b2,2)
    yield 2,b2
    prev,cur=b1,b2
    for k in range(3,N+1):
        M=N-k
        a=divgeom(trim(cur,M),k-1)
        b=divgeom(trim(prev,M),k-2)
        c=[[2*u-v for u,v in zip(ra,rb)] for ra,rb in zip(a,b)]
        divgeom(c,k)
        assert all(v>=0 for row in c for v in row)
        yield k,c
        prev,cur=cur,c

samples=sorted(set([n for n in (10,25,50,100,200,400,800,1200) if n<=N]+[N]))
J={n:[[0]*(n+1) for _ in range(n+1)] for n in samples}
tot=[0]*(N+1)
rare={n:[0,0] for n in samples}
for w,b in counts(N):
    for i,row in enumerate(b):tot[i+w]+=sum(row)
    for n in samples:
        if n>=w:
            for i,v in enumerate(b[n-w]):J[n][w][i+1]=v
        if n>=2*w:rare[n][0]+=sum(b[n-2*w])
        for h in range(1,n-2*w):
            i=n-2*w-h-1
            if i>=h-1:rare[n][1]+=b[i][h-1]
assert tot[1:min(N,10)+1]==[1,2,6,15,35,76,156,310,590,1098][:N]
print('n, total, E(centered tW), Var(tW), Cov(tW,tH), TV(W,H vs independent), Pr(R>=2), Pr(R,C>=2)')
for n in samples:
    a=J[n];L=tot[n]
    assert sum(map(sum,a))==L
    assert all(a[i][j]==a[j][i] for i in range(n+1) for j in range(n+1))
    marg=list(map(sum,a));M=sum(i*v for i,v in enumerate(marg));M2=sum(i*i*v for i,v in enumerate(marg));MH=sum(i*j*a[i][j] for i in range(n+1) for j in range(n+1))
    tv=Fraction(sum(abs(a[i][j]*L-marg[i]*marg[j]) for i in range(n+1) for j in range(n+1)),2*L*L)
    t=sqrt(13*pi*pi/(24*n))
    print(n,L,t*float(Fraction(M,L))-2*log(1/t),t*t*float(Fraction(M2,L)-Fraction(M,L)**2),t*t*float(Fraction(MH,L)-Fraction(M,L)**2),float(tv),float(Fraction(rare[n][0],L)),float(Fraction(rare[n][1],L)),sep=', ')
print('PASS: exact recurrence, sample transpose symmetry, area 1..10 totals')
