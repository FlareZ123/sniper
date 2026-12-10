#!/usr/bin/env python3
"""All-order exact optimizer site classification.
Run with standard Python 3; imports and executes pinned neighboring same-parity
certificate to reuse its outward-rounded interval arithmetic and Binet constants."""
from pathlib import Path
import runpy
base=runpy.run_path(str(Path(__file__).with_name("same-parity-maximum109.py")))
for key in ("I","asI","S","Q","r","ell","c","gam","shift","add","mul","ONE","Z","hi","sm","sh"):
    globals()[key]=base[key]
from itertools import product
from functools import lru_cache

# Strict versions of two earlier estimates, needed for equality classification.
T0=base["T"];BT0=base["BT"];PT0=base["PT"]
for m in range(6,T0+5):
    i=5 if m==8 else 3
    target=Q(10,3)if m==8 else 1+base["alpha"][m-2]
    h=base["mu"](base["eval_exact"](base["leaf"](i,m-i-1)))
    assert h>target if m!=7 else h==target
# The previous certificate proves the strict tail base margin.
for a,b in product([*range(2,T0+1),None],[*range(T0+1),None]):
    if a is not None and b is not None and a>b+3:continue
    if a is None and b is not None and T0+1>b+3:continue
    m=sm(a,b,4);terms=[(z,b0+3,s) for z,b0,s in base["leaf"](a,b,1)]
    if m is not None:
        assert base["eval_exact"](terms)[0]<base["N"][m]
    else:
        assert (PT0[0]-base["eval_i"](terms)[0]).a>0
print("strict far-deletion count and base margins PASS")

T=38;C=T+7
q=Q(2,3);e=4*q**T;eps=e*(7+2*T)/(1-e)
assert e<1 and q*(9+2*T)<7+2*T
N=[1,1,1];D=[0,0,1]
for j in range(3,3*C+10):N.append(N[j-2]+N[j-3]);D.append(D[j-2]+D[j-3]+N[j])
AT=c*I(1-e,1+e);BT=gam+I(-eps,eps);PT=AT,AT*BT
@lru_cache(None)
def p(j):
    if j is None:return PT
    if j<0:return Z
    a=I(N[j])/r**j;b=I(Q(D[j],N[j]))-j*ell
    return a,a*b
@lru_cache(None)
def H(a,b):
    v=shift(mul(p(a),p(b)),1,1)
    if a!=0:v=add(v,shift(mul(p(sh(a,-1)),p(b)),2,1))
    if b!=0:v=add(v,shift(mul(p(a),p(sh(b,-1))),2,1))
    return v
@lru_cache(None)
def cand(m):
    # A leaf index m-4, arm m-3 (reflection of leaf3, arm2).
    # B leaf index 2, arm m-3.
    a=H(sh(m,-4),3);b=shift(mul(H(sh(m,-4),0),p(2)),1)
    u=H(2,sh(m,-3));v=shift(mul(H(2,sh(m,-6)),p(2)),1)
    return a,b,u,v
def ep(x,y):return x[0]+y[0],x[1]+y[1]
def mp(x,y):return x[0]*y[0],x[1]*y[0]+x[0]*y[1]
def f(j):return(0,0)if j<0 else (N[j],D[j])
def z(a):return a[0],a[1]+a[0]
@lru_cache(None)
def eh(a,b):return z(ep(ep(mp(f(a),f(b)),mp(f(a-1),f(b))),mp(f(a),f(b-1))))
@lru_cache(None)
def ef(m,i,j):
    if i==j:return mp(f(j),f(m-j-1))
    if i<j:return mp(eh(i,j-i-1),f(m-j-1))
    return mp(f(j),eh(i-j-1,m-i-1))
def diff(a,b):return a[1]*b[0]-b[1]*a[0]
def coeff(A,B,C,E):return diff(A,C),diff(A,E)+diff(B,C),diff(B,E)
def shpoly(t,k):return t[0]+k*t[1]+k*k*t[2],t[1]+2*k*t[2],t[2]
def combine(A,B,k):return add(A,(B[0]*k,B[1]*k)) if isinstance(A[0],I) else ep(A,(B[0]*k,B[1]*k))
def val(t,k):return t[0]+k*t[1]+k*k*t[2]
# k=0 choice, k>=1 eventual pair, first k for eventual pair, early pair.
EX={6:(2,(3,2),1,None),7:(2,(3,2),1,None),8:(2,(5,2),1,None),9:(3,(3,2),1,None),10:(2,(3,2),2,(2,7)),11:(5,(3,2),6,(5,2)),12:(2,(3,2),1,None),13:(2,(3,2),3,(2,10)),14:(2,(3,2),2,(5,11))}
finite=0
for m in range(6,3*C+3):
    i0,pair,K,early=EX.get(m,(2,(3,2),2,(2,m-3)))
    for i in range(1,m-1):
        H0=eh(i,m-i-1);d0=diff(eh(i0,m-i0-1),H0);assert d0>=0,(m,i,'zero')
        if m==7:assert (d0==0)==(i in (2,3,4))
        elif i not in (i0,m-1-i0):assert d0>0,(m,i,'zero strict')
        for j in range(2,m-2):
            F0=ef(m,i,j)
            if early:
                a,b=early;v=coeff(eh(a,m-a-1),ef(m,a,b),H0,F0)
                for k in range(1,K):
                    assert val(v,k)>=0,(m,i,j,k,v)
                    if (i,j) not in ((a,b),(m-1-a,m-1-b)):assert val(v,k)>0,(m,i,j,k,'strict')
            a,b=pair;v=coeff(eh(a,m-a-1),ef(m,a,b),H0,F0);w=shpoly(v,K)
            assert min(w)>=0,(m,i,j,'large',w)
            if (i,j) not in ((a,b),(m-1-a,m-1-b)):assert w[0]>0,(m,i,j,'strict large',w)
            finite+=1
print('finite all-k site signs PASS:',finite)
# All symbols None >= C; candidate indices after shifts are >= T.
E=[*range(1,C),None];G=[*range(C),None];J=[*range(2,C),None]
count=0;worst=[10**30]*4
def test(m,A,B,desc,skipB=False,skipA=False):
    global count
    a,b,u,v=cand(m)
    if not skipB:
        x=diff(combine(u,v,1),combine(A,B,1));assert x.a>0,('k1',desc,x);worst[0]=min(worst[0],x.a)
    if not skipA:
        aa,bb=combine(a,b,2),combine(A,B,2)
        xs=(diff(aa,bb),diff(aa,B)+diff(b,bb),diff(b,B))
        assert all(x.a>0 for x in xs),('k>=2',desc,xs)
        for j,x in enumerate(xs):worst[j+1]=min(worst[j+1],x.a)
    count+=1
for a,b in product(E,repeat=2):
    if a is not None and b is not None:continue
    if a==2 or b==2:continue
    m=sm(a,b,1);x=diff(H(2,sh(m,-3)),H(a,b));assert x.a>0,('leaf',a,b,x)
for a,b in product(J,repeat=2):
    if a is not None and b is not None:continue
    m=sm(a,b,1);test(m,H(a,b),shift(mul(p(a),p(b)),1),('same',a,b))
for a,b,c0 in product(E,G,J):
    if all(x is not None for x in (a,b,c0)):continue
    m=sm(a,b,c0,2);A=H(a,sm(b,c0,1));B=shift(mul(H(a,b),p(c0)),1)
    skipA=(b==0 and c0==2)
    skipB=(a==2 and c0==2)
    test(m,A,B,(a,b,c0),skipB,skipA)
print('symbolic all-k site signs PASS:',count,'min lower signs:',[Q(x,S)for x in worst])
