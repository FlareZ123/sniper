"""Exact finite checks for the Agent14 conditional narrow MAK theorem.
Python 3 standard library only.  The unbounded arguments are in the manuscript.
"""
from itertools import permutations, product
from fractions import Fraction
from collections import Counter
P3=list(permutations(range(3))); PT={p:i for i,p in enumerate(P3)}
def typ(t): return PT[tuple(sum(x>y for y in t) for x in t)]
def row_basis(rows):
    piv=[]; rr=[]
    for row in rows:
        row=list(row)
        for p,r in zip(piv,rr):
            c=row[p]; row=[a-c*b for a,b in zip(row,r)]
        if any(row):
            p=next(j for j,x in enumerate(row) if x)
            z=row[p]; row=[Fraction(x,z) for x in row]
            piv.append(p);rr.append(row)
    return piv,rr

def features(w):
    n=len(w); a,b=w[:2]; c,d=w[-2:]; f=[0]*62
    def add(i,t): f[6*i+typ(t)]+=1
    add(0,w[:3]);add(1,w[-3:])
    for i in range(1,n-3):add(2,w[i:i+3])
    for j in range(1,n-1):add(3,(a,w[j],d))
    for j in range(2,n):add(4,(a,b,w[j]));add(5,(a,w[j-1],w[j]))
    for j in range(n-2):add(6,(w[j],c,d));add(7,(w[j],w[j+1],d))
    add(8,(a,b,d));add(9,(a,c,d));f[60+(a>d)]=1
    return f
N=list(range(48))+[60,61]; D=list(range(48,60))
# A104's unbounded rank theorem supplies the upper bounds 34,40.
for orders in [(4,5,6),(5,6)]:
    X=[features(w) for n in orders for w in permutations(range(n))]
    p,_=row_basis([[r[j] for j in N] for r in X]); assert len(p)==34
    basis=[N[j] for j in p]
    p2,r2=row_basis([[r[j] for j in basis+D] for r in X]); assert len(p2)==40
    Q=[tuple(r[34:]) for p,r in zip(p2,r2) if p>=34]
    assert len(Q)==6
    gauges=[]
    for k in (0,1):
        for i,j in [(-1,-1),(0,1 if k==0 else 2),(0 if k==0 else 1,2)]:
            vec=[0]*12
            for t,pat in enumerate(P3): vec[6*k+t]=1 if i==-1 else int(pat[i]<pat[j])
            gauges.append(vec)
    assert len(row_basis(gauges)[0])==6
    assert all(sum(x*y for x,y in zip(row,g))==0 for row in Q for g in gauges)
    print('rank and quotient gauges',orders,34,40)
# E(a,y,x)+A(y,c,x)-k(a,c,y) = binary order coefficient K(x,y).
P4=list(permutations(range(4))); X=[]
for a,c,x,y in P4:
    r=[0]*18;r[typ((a,y,x))]=1;r[6+typ((y,c,x))]=1;r[12+typ((a,c,y))]=-1;X.append(r)
piv=[];rr=[];ann=[]
for i,r in enumerate(X):
    z=r+[int(j==i) for j in range(24)]
    for p,s in zip(piv,rr):
        c=z[p];z=[a-c*b for a,b in zip(z,s)]
    if any(z[:18]):
        p=next(j for j in range(18) if z[j]);q=z[p];z=[Fraction(v,q) for v in z];piv.append(p);rr.append(z)
    else:ann.append(z[18:])
assert len(piv)==13 and len(ann)==11
from math import lcm
ann=[tuple(int(t*lcm(*(v.denominator if isinstance(v,Fraction) else 1 for v in r))) for t in r) for r in ann]
assert all(sum(r[i]*X[i][j] for i in range(24))==0 for r in ann for j in range(18))
modes=list(product(permutations(range(3)),product(range(2),repeat=3)))
def kval(a,c,x,y,mode):
    order,rev=mode;g=lambda z:(z>min(a,c))+(z>max(a,c));i,j=g(x),g(y)
    return int(order.index(j)<order.index(i)) if i!=j else int(y>x) if rev[i] else int(y<x)
def vec(mode1,mode2): return tuple(kval(a,c,x,y,mode1 if a<c else mode2) for a,c,x,y in P4)
valid={vec(m1,m2) for m1,m2 in product(modes,repeat=2) if all(sum(a*b for a,b in zip(l,vec(m1,m2)))==0 for l in ann)}
def one(p,x,y,s,l,h):
    gx=x>p;gy=y>p
    if gx!=gy:return int(gy==bool(s))
    return int(y>x) if (h if gx else l) else int(y<x)
expected={tuple(one((a,c)[p],x,y,s,l,h) for a,c,x,y in P4) for p,s,l,h in product(range(2),repeat=4)}
assert len(valid)==len(expected)==14 and valid==expected
print('additive rank-with-translation codes',len(valid))
# Distinct pointwise interval functions and refined first-descent identity, finite diagnostics only.
def mak(w):
    return sum(1+sum(y<a for y in w[i+2:])+sum(y<b for y in w[:i]) for i,(a,b) in enumerate(zip(w,w[1:])) if a>b)
def des(w): return sum(a>b for a,b in zip(w,w[1:]))
def front(w): return mak(w)-des(w)+(len(w)-1)*(w[0]<w[1])
def digit(v,x,p,s,l,h):
    m=len(v);k=sum(y<v[p] for y in v)+1;t=sum(y<x for y in v)
    if t<k:return s*(m+1-k)+(k-1-t if l else t)
    return (1-s)*k+(m-t if h else t-k)
def F(w,b,p,s,l,h):
    v=w[:-1]; return (front(v) if b else mak(v))+digit(v,w[-1],0 if p==0 else -1,s,l,h)
S=list(product(range(2),repeat=5)); W=list(permutations(range(5)))
sigs={tuple(F(w,*s) for w in W) for s in S};assert len(sigs)==28
suffix={tuple(10-F(w[::-1],*s) for w in W) for s in S}
assert len(suffix)==28 and not sigs&suffix
print('prefix/suffix signatures at n=5',len(sigs),len(suffix),len(sigs&suffix),len(sigs|suffix))
for n in range(2,9):
    allq=Counter();fd=Counter();ed=Counter();L=Counter();inv=Counter()
    for w in permutations(range(n)):
        q=mak(w)-des(w);allq[q]+=1
        if w[0]>w[1]:fd[q]+=1
        if w[0]>w[-1]:ed[q]+=1
        L[front(w)]+=1
        inv[sum(a>b for i,a in enumerate(w) for b in w[i+1:])]+=1
    assert fd==ed and L==inv
print('literal first-descent refinement and Mahonian prefix base n=2..8 PASS')
