#!/usr/bin/env python3
"""Exact replay of third Agent 1 frontier; JSON witnesses were searched heuristically, then checked as rationals."""
from nested_frontier_agent1 import *
from pathlib import Path
import json, gzip

def partial6(n,d,d2,D,A,ru,rv,sv,ro,so):
    a=d-2;b=d2-2;p=n-d-d2+2
    assert 0<=ru<=a and 0<=rv and 0<=sv and rv+sv<=b and 0<=ro and 0<=so and ro+so<=p
    def miss(M,r,i):return Q(C(M-r,i),C(M,i))
    def worst(v,o):
        z=Q(0)
        for i in range(a+1):
            for j in range(v+1):
                for f in range(2):
                    if min(i+f,j+f)<1:continue
                    deg=d if min(i+f,j+f)>=2 else D+1
                    l=max(0,deg-i-j-f)
                    if l>o:continue
                    w=(miss(a,ru,i)*miss(v,rv,j)*miss(o,ro,l)+miss(a,a-ru,i)*miss(v,sv,j)*miss(o,so,l))/(2**f)
                    z=max(z,w)
        return z
    vb=b-rv-sv;ob=p-ro-so
    z=d+rv+sv+ro+so
    if vb:z+=vb*worst(b-1,p)
    if ob:z+=ob*worst(b,p-1)
    return z<A+1


@lru_cache(maxsize=100000)
def pair_repair2(M,e,w,q,l,A):
    if q<3 or l<q:return False
    f,j=F(l,q-1,l)
    Z=(M-l-2)*f-max(0,w-l-2)*(f-j)
    z=Z.numerator//Z.denominator
    P=M-l
    for h in range(A-e-l+1):
        if e+l+h+(z+1)//2<=A:return True
        V=P-h
        if V<=0:break
        z=advance(V,z,0,0,l//2,False)
    return False

@lru_cache(maxsize=100000)
def nested2(M,e,w,q,A):
    if paircase(M,e,w,q,A):return True
    if q<2:return False
    for l in range(q,M-1):
        if paircase(M,e,w,l,A):return True
        if disjoint(M,e,l,A):continue
        if q>=3 and pair_repair2(M,e,w,q,l,A):continue
        return False
    return False

@lru_cache(maxsize=100000)
def gb2(M,e,g,A):
    if g<4:return False
    return nested2(M,e,0,g-2,A)

def gamma_split2(n,b,A):
    return all(gb2(n,0,t,A) or gb2(n-t,t,b-t,A) for t in range(1,b+1))

def anchor3(n,b,A):
    for s in range(b-3):
        if sequential(n,b,s)<=A or interleave(n,b,s,A) is not None:return True
        if s and paircase(n,0,0,s,A):return True
        if s==b-4:return False
        M=n-2-s;q=b-4-s;w=b-2-s
        if w>=2 and 2+(2*M)//w<=A:continue
        if not nested2(M,2,w,q,A):return False
    return False

def five(n):
    A=3*(n-1)//5
    return all(all(dense(M,e,w,d,A) or e+(M+d)//2<=A for d in range(2,M)) for M,e,w in ((n,0,0),(n-2,2,3)))


@lru_cache(maxsize=500000)
def glower(M,x,b,o,g,l):
    d=lower(M,x,b,o,l)
    if d>x:return d
    for t in range(1,min(x,g-o-1)+1):
        if t==2:continue
        target=(g-t-o)*C(x,t)
        if (M-x)*C(x,t)+x*C(x-1,t)<target:return x+1
        lo,hi=d,x
        while lo<hi:
            mid=(lo+hi)//2
            if (M-x)*C(mid,t)+x*C(mid-1,t)>=target:hi=mid
            else:lo=mid+1
        d=lo
    return d
@lru_cache(maxsize=500000)
def gadvance(M,c,b,o,g,l,first):
    c=min(M,c)
    if c<=0:return 0
    if first:
        d=glower(M,M,b,o,g,l)
        return -1 if d>M else M-d
    z=0
    for x in range(c,0,-1):
        if x-1<=z:break
        d=glower(M,x,b,o,g,l)
        if d<=x:z=max(z,x-d)
    return z
@lru_cache(maxsize=100000)
def ginterleave(n,b,g,l,A):
    level={(0,0):[(n,n)]}
    for k in range(min(n,A)+1):
        nex={};M=n-k
        for (r,o),front in level.items():
            for x,y in front:
                if (x==0 and y==0 and r and o) or M==0:return k
                if k==A:continue
                if x:
                    z=gadvance(M,x,b,o,g,l,r==0)
                    if z<0:return -1
                    key=(r+1,o);a=z;c=min(y,M-1)
                    if key[0]>key[1]:key=key[::-1];a,c=c,a
                    insert(nex.setdefault(key,[]),a,c)
                if y:
                    z=gadvance(M,y,b,r,g,l,o==0)
                    if z<0:return -1
                    key=(r,o+1);a=min(x,M-1);c=z
                    if key[0]>key[1]:key=key[::-1];a,c=c,a
                    insert(nex.setdefault(key,[]),a,c)
        level=nex
    return None

@lru_cache(maxsize=100000)
def gb3(M,e,g,b,A):
    if g<2:return False
    q=max(0,g-2)
    if g>=4 and nested2(M,e,0,q,A):return True
    if ginterleave(M,b,g,q,A-e) is not None:return True
    if g<4:return False
    for l in range(q,M-1):
        if ginterleave(M,b,g,l,A-e) is not None:return True
        if paircase(M,e,0,l,A):return True
        if disjoint(M,e,l,A):continue
        if q>=3 and pair_repair2(M,e,0,q,l,A):continue
        return False
    return False

def gamma_split3(n,b,A):
    return all(gb3(n,0,t,b,A) or gb3(n-t,t,b-t,b-t,A) for t in range(1,b+1))

def verify6():
    rows=json.loads(gzip.open(Path(__file__).with_name('partial6_witnesses.json.gz'), 'rt').read())
    assert [r[0] for r in rows]==list(range(53,85))
    total=0
    for n,D,ws in rows:
        A=(n-1)//2
        assert nested(n-2,2,4,2,A) and paircase(n,0,0,2,A)
        L=next(d for d in range(2,n) if dense(n,0,0,d,A))
        assert D>=max(2,L-1) and 2*D+1<=A
        w={(d,d2):tuple(v) for d,d2,*v in ws}
        assert len(w)==len(ws)
        checked=set()
        for d in range(2,L):
            assert repair6(n,d,D,A,False)
            for d2 in range(d,D+1):
                if repair6(n,d+d2-2,D,A,True):continue
                assert (d,d2) in w
                assert partial6(n,d,d2,D,A,*w[d,d2])
                checked.add((d,d2))
        assert checked==set(w)
        total+=len(w)
        print('b6',n,D,len(w),'PASS',flush=True)
    print('PASS b6 53..84; exact partial-reference witnesses:',total)

def scan(lo,hi):
    counts=[0]*8;bad=[];caps=[]
    for n in range(lo,hi+1):
        miss=[];cap=(n+2)//2
        for b in range(5,cap+1):
            if n>=SMALL.get(b,10**6):counts[0]+=1;continue
            if b==5 and five(n):counts[1]+=1;continue
            if b==6 and n>=53:counts[2]+=1;continue
            A=3*(n-1)//b;a=sequential(n,b,0)
            if a<b:cap=b-1;break
            if a<=A:counts[3]+=1;continue
            if interleave(n,b,0,A) is not None:counts[4]+=1;continue
            if gamma_split2(n,b,A):counts[5]+=1;continue
            if anchor3(n,b,A):counts[6]+=1;continue
            if gamma_split3(n,b,A):counts[7]+=1;continue
            miss.append(b)
        caps.append(cap)
        if miss:bad.append((n,miss))
        print(n,cap,miss,flush=True)
    print('counts inherited,b5,b6,sequential,interleaved,gamma,anchor,gamma-interleave:',counts)
    print('UNRESOLVED b>=5',bad)
    return bad

if __name__=='__main__':
    verify6()
    assert all(five(n) for n in range(50,66))
    print('PASS b5 50..65')
    assert not scan(53,84)
    print('PASS b>=5 53..84; combine b4 n>=51 and second checkpoint 91')
