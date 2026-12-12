#!/usr/bin/env python3
"""Exact scalar and polynomial certificate for subcubic evaluation LC q>=4."""
from fractions import Fraction as F
from itertools import permutations
from SigmaSubcubic105 import add,mul,scale,integral,exp_upper
D=60000;q=5;U=((D//q,)*q,)
def prefix(p):
    s=0;z=[]
    for x in p[:-1]:s+=x;z.append(s)
    return tuple(z)
def prune(cand):
    keep=[];prefixes=[]
    for p in sorted(cand,key=prefix,reverse=True):
        z=prefix(p)
        if any(all(a>=b for a,b in zip(w,z)) for w in prefixes):continue
        keep.append(p);prefixes.append(z)
    return tuple(sorted(keep))
def combine(a,b):
    out=set()
    for p in a:
        for qv in b:
            for w in set(permutations(qv)):
                v=sorted(((D-x)*(D-y) for x,y in zip(p,w)),reverse=True);s=sum(v)
                r=[(D*x+s-1)//s for x in v[:-1]];r.append(D-sum(r))
                assert r[-1]>=0 and all(r[i]>=r[i+1] for i in range(len(r)-1))
                out.add(tuple(r))
    return prune(out)
H0={U:(1,-2,1),((D//4,)*4+(0,),):(0,2,-2),((D//3,)*3+(0,0),):(0,0,1)}
branches={k:(0,)+v for k,v in H0.items()};branches[U]=add(branches[U],(1,-1));H1={}
for i,(a,p) in enumerate(branches.items()):
    for j,(b,r) in enumerate(branches.items()):
        if i>j:continue
        c=combine(a,b);H1[c]=add(H1.get(c,()),scale(mul(p,r),1 if i==j else 2))
assert len(H1)==6 and sum(map(len,H1))==7
total=()
for p in H1.values():total=add(total,p)
assert total[0]==1 and not any(total[1:])
def calc(A,B):
    z=()
    for a,pa in A.items():
        for b,pb in B.items():
            L=F(min(sum(x*y for x,y in zip(p,reversed(r))) for p in a for r in b),D*D)
            x=(F(1,5)-L)*F(5,4);assert x>=0
            z=add(z,scale(mul(pa,pb),x-x*x/2+x*x*x/3))
    return integral(z)
k01,k11=calc(H0,H1),calc(H1,H1)
assert k01==F(318376968169825097,16052649984000000000)
assert k11==F(514432886285071742676494239109,100877736960000000000000000000000)
f01,f11=F(10201,10000),F(10052,10000)
assert exp_upper(k01)<f01 and exp_upper(k11)<f11
assert F(28,27)*(f11/f01)**2>1
for d,M in enumerate([F(27),F(8),F(10,3),F(14,9)]):
    assert F(16,5)**6/F(3)**3*(F(45,64)/f11)**(3*d)/M>1
print('PASS: q=4 hull and all four degree factors')
# Polynomial arithmetic in t=q-5, ascending integer coefficients.
def powp(p,n):
    r=(1,)
    for _ in range(n):r=mul(r,p)
    return r
def prod(*p):
    r=(1,)
    for x in p:r=mul(r,x)
    return r
def shift(p,c):return add(p,(c,))
def N(x,d):
    y,z,w=shift(x,-1),shift(x,-2),shift(x,-3)
    if d==0:return powp(x,3)
    a=prod(x,powp(y,3))
    if d==1:return a
    b=prod(x,y,powp(z,3))
    if d==2:return add(a,b)
    return add(add(a,scale(b,3)),prod(x,y,z,powp(w,3)))
x=(5,1);y=(4,1);z=(6,1)
for d in range(4):
    L=prod(powp(x,12),powp(y,7*d),powp(z,d))
    R=prod(powp(x,6*d),powp(y,3),powp(z,3),N(y,d),N(z,d))
    c=list(add(L,scale(R,-1)))
    while c and c[-1]==0:c.pop()
    assert c and min(c)>0
    print('degree',d,'polynomial degree',len(c)-1,'min coefficient',min(c),'constant',c[0])
print('PASS: all q>=5 via positive shifted coefficients')
