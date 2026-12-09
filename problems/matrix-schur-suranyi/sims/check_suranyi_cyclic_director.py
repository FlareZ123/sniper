"""Deterministic exact diagnostics for cyclic equalization and rank-one sampling.
No external dependencies. Tests are corroboration, not proofs of universal claims.
"""
from fractions import Fraction as F
from itertools import product
from random import Random
from math import prod

R = Random(20261204)

def matmul(A,B):
    n=len(A)
    return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)) for i in range(n))

def eye(n):
    return tuple(tuple(int(i==j) for j in range(n)) for i in range(n))

def tr(A): return sum(A[i][i] for i in range(len(A)))
def scale(c,A): return tuple(tuple(c*x for x in row) for row in A)
def add(A,B): return tuple(tuple(x+y for x,y in zip(a,b)) for a,b in zip(A,B))
def mpow(A,k):
    ans=eye(len(A))
    for _ in range(k): ans=matmul(ans,A)
    return ans

def psd(d):
    X=[[R.randint(-3,3) for _ in range(d)] for _ in range(d)]
    return tuple(tuple(sum(X[k][i]*X[k][j] for k in range(d)) for j in range(d)) for i in range(d))

def rank1(d):
    v=[R.randint(-3,3) for _ in range(d)]
    return tuple(tuple(a*b for b in v) for a in v)

def deficit(xs):
    m=len(xs);d=len(xs[0]); z=scale(0,eye(d)); total=z; high=z; p=eye(d); diag=0
    for X in xs:
        Y=mpow(X,m-1);diag+=tr(matmul(X,Y));total=add(total,X);high=add(high,Y);p=matmul(p,X)
    return (m-1)*diag-tr(matmul(total,high))+m*tr(p)

def scalar_g(xs):
    m=len(xs);return (m-1)*sum(x**m for x in xs)-sum(xs)*sum(x**(m-1) for x in xs)+m*prod(xs)

def rotations(word):
    return [word[i:]+word[:i] for i in range(len(word))]

def reps(m):
    for w in product((0,1),repeat=m):
        if w==min(rotations(w)+rotations(w[::-1])) and 0<w.count(0)<=w.count(1):
            yield w

def run_blocks(w):
    # rotate to start at a zero preceded by one, so one-runs do not wrap
    k=next(i for i in range(len(w)) if w[i]==0 and w[i-1]==1)
    w=w[k:]+w[:k]
    blocks=[]; block=[]
    for i,c in enumerate(w):
        if c==1:block.append(i)
        elif block:blocks.append(block);block=[]
    if block:blocks.append(block)
    return w,blocks

# Exact arbitrary-dimensional rare-twice cases, all 2x2 words, and rank-one.
ct=[0,0,0,0]
for m in range(3,13):
    for w in reps(m):
        if w.count(0)<=2:
            for _ in range(4):
                A,B=psd(3),psd(3)
                assert deficit([A if x==0 else B for x in w])>=0
                ct[0]+=1
        for _ in range(3):
            A,B=psd(2),psd(2)
            assert deficit([A if x==0 else B for x in w])>=0
            ct[1]+=1
            A,B=rank1(3),psd(3)
            assert deficit([A if x==0 else B for x in w])>=0
            assert deficit([scale(R.randint(0,4),B if x==0 else A) for x in w])>=0
            ct[2]+=1;ct[3]+=1

# Exact sampling identity, for both frequency regimes (including where the
# sufficient coefficient criterion fails). Use A=e e^T, e=(1,2,2)/3,
# and a diagonal B; block samples independent, repeated inside each B-run.
e=(F(1,3),F(2,3),F(2,3));p=tuple(t*t for t in e)
P=tuple(tuple(a*b for b in e) for a in e)
ct_identity=ct_criterion=0
for m in range(3,9):
    for w0 in product((0,1),repeat=m):
        if not (0<w0.count(0)<m) or w0!=min(rotations(w0)+rotations(w0[::-1])):continue
        w,blocks=run_blocks(w0);a=[R.randint(0,4) for _ in w];l=[R.randint(0,5) for _ in e]
        B=tuple(tuple(l[i] if i==j else 0 for j in range(3)) for i in range(3))
        M=lambda k:sum(p[i]*l[i]**k for i in range(3))
        ys=[a[i] for i in range(m) if w[i]==1]
        U=(m-1)*sum(y**m for y in ys)-sum(ys)*sum(y**(m-1) for y in ys)
        C=sum(a[i]**(m-1)*a[j] for bi,I in enumerate(blocks) for bj,J in enumerate(blocks) if bi!=bj for i in I for j in J)
        Delta=tr(mpow(B,m))-M(m);Gamma=M(m)-M(m-1)*M(1)
        assert 0<=Gamma<=Delta
        ex=F(0)
        for state in product(range(3),repeat=len(blocks)):
            vals=list(a)
            for I,j in zip(blocks,state):
                for i in I: vals[i]*=l[j]
            g=scalar_g(vals);assert g>=0
            ex+=prod(p[j] for j in state)*g
        G=deficit([scale(a[i],P if w[i]==0 else B) for i in range(m)])
        assert G==ex+Delta*U-Gamma*C
        ct_identity+=1
        if U>=C:
            assert G>=0;ct_criterion+=1
print('PASS rare-twice, 2x2, rank-one unscaled, rank-one frequent scaled:',ct)
print('PASS sampling identity, certified coefficient condition:',ct_identity,ct_criterion)
