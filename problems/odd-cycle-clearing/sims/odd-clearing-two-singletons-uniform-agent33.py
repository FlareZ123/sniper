#!/usr/bin/env python3
"""Uniform necessary-flow certificate for the second half-band obstruction.
Adapted from Agent19's endpoint-uniform proof; reachability is required only
from actual initial support, and both asymmetric arm reflections are tested.
"""
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache
F=lambda s:2*s-3 if s<=1 else s//2-s%2
I=lambda z:2*z+3*max(0,(2-z)//2)
IB=lambda z:2*z+3*max(1,(2-z)//2)
FB=lambda s:2*s-3*max(1,(s+2)//2)

def it(f,n,s):
    for _ in range(n):s=f(s)
    return s

@lru_cache(None)
def lb(L,z,mode):
    if mode==0:return None if z>0 else 0
    if mode==1:return it(I,L,z)
    if mode==2:return -it(F,L,-z)
    return it(IB,L,z)

@lru_cache(None)
def ub(L,s,mode):
    if mode==0:return None if s<0 else -((-(-1)**L*s)%3)
    if mode==1:return it(F,L,s)
    if mode==2:return -it(I,L,-s)
    return it(FB,L,s)

@lru_cache(None)
def lbaff(z,mode):
    v=lb(6,z,mode)
    if v is None:return None
    if mode==0:return Q(0),0
    if mode==1:
        assert v>=1
        return Q(v,64),0
    if mode==2:assert v>=-1
    else:assert v>=1
    return Q(v+3,64),-3

@lru_cache(None)
def ubaff(s,mode,par):
    if mode==0:
        v=ub(6+par,s,mode)
        return None if v is None else (Q(0),v)
    v=ub(6,s,mode)
    assert v<=0
    if mode==2:
        assert v<0
        return Q(v,64),0
    return Q(v-3,64),3

@lru_cache(None)
def comp(k,s):
    if k==1:return ((s,),)
    return tuple((v,*rest) for v in range(s+1) for rest in comp(k-1,s-v))

@lru_cache(None)
def clusters(pat,z,w,final):
    M=2+z+w-(final in range(1,5));ret=[]
    if not 0<=M<=6:return ()
    for c in comp(6,M):
        bal=[0,pat[0]+z,pat[1],pat[2],pat[3]+w];adj=[0]*5
        for i in range(3):
            f,g=c[2*i:2*i+2];u=i+1;v=u+1
            bal[u]+=-2*f+g;bal[v]+=f-2*g
            if f:adj[u]|=1<<v
            if g:adj[v]|=1<<u
        if any(bal[i]!=(i==final) for i in range(1,5)):continue
        ret.append(tuple(adj))
    return tuple(set(ret))

def conn(adj,final,pat):
    support=1|sum(1<<(i+1) for i,v in enumerate(pat) if v)
    seen=1<<final
    while True:
        new=seen
        for i,v in enumerate(adj):
            if v&seen:new|=1<<i
        if new==seen:return seen&support==support
        seen=new

def addmode(adj,a,b,mode):
    if mode&1:adj[a]|=1<<b
    if mode&2:adj[b]|=1<<a

@lru_cache(None)
def conn_full(pat,z,w,final,ma,mb):
    for c in clusters(pat,z,w,final):
        adj=list(c);addmode(adj,0,1,ma);addmode(adj,0,4,mb)
        if conn(adj,final,pat):return True
    return False

@lru_cache(None)
def conn_split(pat,z,w,ma,mb,mc):
    for c in clusters(pat,z,w,5):
        adj=list(c)+[0];addmode(adj,0,5,ma);addmode(adj,1,5,mb);addmode(adj,0,4,mc)
        if conn(adj,5,pat):return True
    return False

pairs=[(z,w) for z,w in product(range(-6,5),repeat=2) if max(z,0)+max(w,0)<=4 and 0<=2+z+w<=6]
pat=(0,1,0,1);pats=(pat,pat[::-1]);counts=[0]*4
# Full arms, final r or one of four cluster vertices. L>=6.
for par,final,(z,w),ma,mb in product(range(2),range(5),pairs,range(4),range(4)):
    A0=1<<(6+par)
    if (5*A0-6-(final==0)-(-1)**par*(z+w))%3:continue
    if not conn_full(pat,z,w,final,ma,mb):continue
    p,q=lbaff(z,ma),lbaff(w,mb)
    if p is None or q is None:continue
    a=p[0]+q[0]-5;b=p[1]+q[1]+6+(final==0)
    assert a>=0 and a*A0+b>0,("full",par,final,z,w,ma,mb,a,b)
    counts[0]+=1

# Final in either arm: both asymmetric reflections. Split lengths 1..5, >=6.
for pat,k,ell in product(pats,range(1,6),range(1,6)):
    if k+ell<6:continue
    A=1<<(k+ell)
    for (z,w),ma,mb,mc in product(pairs,range(4),range(4),range(4)):
        if (5*A-6-(-1)**k-(-1)**(k+ell)*(z+w))%3:continue
        if not conn_split(pat,z,w,ma,mb,mc):continue
        v=ub(ell,-z,mb);q=lb(k+ell,w,mc)
        if v is None or q is None:continue
        p=lb(k,1-v,ma)
        if p is None:continue
        assert p+q>5*A-6,("finite",pat,k,ell,z,w,ma,mb,mc,p,q)
        counts[1]+=1

for pat,par,ell,(z,w),ma,mb,mc in product(pats,range(2),range(1,6),pairs,range(4),range(4),range(4)):
    Q0=1<<(6+par);R=1<<ell;A0=Q0*R
    if (5*A0-6-(-1)**par-(-1)**(par+ell)*(z+w))%3:continue
    if not conn_split(pat,z,w,ma,mb,mc):continue
    v=ub(ell,-z,mb);q=lbaff(w,mc)
    if v is None or q is None:continue
    p=lbaff(1-v,ma)
    if p is None:continue
    a=p[0]+(q[0]-5)*R;b=p[1]+q[1]+6
    assert a>=0 and a*Q0+b>0,("k-large",pat,par,ell,z,w,ma,mb,mc,a,b)
    counts[2]+=1

for pat,pk,pe,(z,w),ma,mb,mc in product(pats,range(2),range(2),pairs,range(4),range(4),range(4)):
    Q0=1<<(2-pk);R0=1<<(6+pe);A0=Q0*R0
    if (5*A0-6-(-1)**pk-(-1)**(pk+pe)*(z+w))%3:continue
    if not conn_split(pat,z,w,ma,mb,mc):continue
    v=ubaff(-z,mb,pe);q=lbaff(w,mc)
    if v is None or q is None:continue
    assert v[0]<=0 and v[0]*R0+v[1]<=0
    if ma==0:continue
    a=q[0]-v[0]-5;b=(1 if ma==1 else 4)-v[1];c=q[1]+6-(0 if ma==1 else 3)
    assert a>=0 and a*R0+b>=0 and (a*R0+b)*Q0+c>0,("ell-large",pat,pk,pe,z,w,ma,mb,mc,a,b,c)
    counts[3]+=1
print('uniform exact two-singleton inequalities',counts,'total',sum(counts),'PASS')
