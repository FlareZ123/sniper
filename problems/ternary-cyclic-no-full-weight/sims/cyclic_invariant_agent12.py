#!/usr/bin/env python3
"""Independent cyclic group algebra (not DFT/field-factorization)."""
from collections import Counter
from itertools import product
from math import comb,isqrt
import sys
def prime(n):
    return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def ord3(n):
    x=3%n; f=1
    while x!=1:
        x=3*x%n; f+=1
    return f
def ring(n):
    assert prime(n) and n>3
    f=ord3(n); C=[(0,)]; label=[-1]*n; label[0]=0
    for a in range(1,n):
        if label[a]>=0: continue
        c=[]; b=a
        while label[b]<0:
            label[b]=len(C); c.append(b); b=b*3%n
        assert b==a and len(c)==f
        C.append(tuple(c))
    d=len(C); reps=[c[0] for c in C]; assert (d-1)*f==n-1
    table=[]
    for k in reps:
        a=[[0]*d for _ in range(d)]
        for u in range(n): a[label[u]][label[(k-u)%n]]+=1
        table.append([(i,j,v%3) for i,row in enumerate(a) for j,v in enumerate(row) if v%3])
    E=[tuple(int(i==j) for i in range(d)) for j in range(d)]; one=E[0]; zero=(0,)*d
    def mul(a,b):
        return tuple(sum(a[i]*b[j]*v for i,j,v in row)%3 for row in table)
    def sub(a,b): return tuple((x-y)%3 for x,y in zip(a,b))
    def smul(s,a): return tuple(s*x%3 for x in a)
    def add(a,b): return tuple((x+y)%3 for x,y in zip(a,b))
    idem=[one]
    for b in E[1:]:
        proj=[sub(one,mul(sub(b,smul(s,one)),sub(b,smul(s,one)))) for s in range(3)]
        idem=[h for e in idem for p in proj if (h:=mul(e,p))!=zero]
        if len(idem)==d: break
    assert len(idem)==d and len(set(idem))==d
    total=zero
    for i,e in enumerate(idem):
        assert mul(e,e)==e and e!=zero
        total=add(total,e)
        for g in idem[:i]: assert mul(e,g)==zero
    assert total==one
    def aug(e): return sum(len(c)*v for c,v in zip(C,e))%3
    z=[i for i,e in enumerate(idem) if aug(e)==1]; assert len(z)==1
    idem=[idem[z[0]]]+[e for i,e in enumerate(idem) if i!=z[0]]
    assert aug(idem[0])==1 and all(aug(e)==0 for e in idem[1:])
    char=[]
    for e in idem:
        k=next(i for i,v in enumerate(e) if v)
        row=[]
        for b in E:
            w=mul(b,e); s=w[k]*e[k]%3
            assert w==smul(s,e)
            row.append(s)
        char.append(row)
    return f,C,label,reps,idem,char,mul
def analyze(n):
    f,C,label,reps,idem,char,mul=ring(n); r=len(C)-1
    masks={}
    for x in product((1,2),repeat=r):
        word=(1,)+x
        if sum(a*b for a,b in zip(char[0],word))%3: continue
        mask=sum(1<<j for j,row in enumerate(char[1:]) if sum(a*b for a,b in zip(row,word))%3)
        masks.setdefault(mask,word)
    flag=[False]*(1<<r)
    for m in masks: flag[m]=True
    for j in range(r):
        for m in range(1<<r):
            if m>>j&1 and flag[m^(1<<j)]: flag[m]=True
    wmin=min((m.bit_count() for m in masks),default=r+1)
    cnt=Counter(m.bit_count() for m,v in enumerate(flag) if v)
    predicted=sum(comb(r,j) for j in range(r//2+1))
    print(n,f,r,'seed supports',len(masks),'min',wmin,'cover',sum(flag),'bound',2**r-sum(flag),'pred',predicted,'by size',[cnt[j] for j in range(r+1)],flush=True)
    if n==431:
        assert len(masks)==221 and wmin==4 and sum(flag)==501
        assert [cnt[j] for j in range(r+1)]==[0,0,0,0,15,120,190,120,45,10,1]
    return masks,flag
if __name__=='__main__':
    for n in map(int,sys.argv[1:] or ['431']): analyze(n)
