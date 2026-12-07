#!/usr/bin/env python3
"""Exact scalar screen for max-A=3 UD codes containing a^r, r=2 or 3.
Checks every possible first negative H2/H3 through the e=1 stock window.
Produces a literal-check obligation consisting of (S,m,j,histogram) tuples.
No external solver is used here. m=S+1 denotes absent pure-b after truncation.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import combinations
from math import comb, gcd
import argparse, json, time

P = [(1,5),(1,4),(2,7),(3,10),(1,3),(7,20),(3,8),(2,5),(3,7),(4,9),(1,2),(3,5),(2,3)]
DUAL_P = [(a,b) for b in range(2,31) for a in range(1,b) if gcd(a,b)==1 and 10*a>b and 10*a<7*b]
DUAL_P.sort(key=lambda q: abs(20*q[0]-7*q[1])/q[1]) # only ordering, not a proof test

def ud(code):
    seen=set();todo=[]
    def add(s):
        if not s:return False
        if s not in seen:seen.add(s);todo.append(s)
        return True
    for w in code:
        for v in code:
            if w!=v and w.startswith(v) and not add(w[len(v):]):return False
    while todo:
        s=todo.pop()
        for w in code:
            if s.startswith(w) and not add(s[len(w):]):return False
            if w.startswith(s) and not add(w[len(s):]):return False
    return True

def row(w,r):
    return w.strip('a'),(len(w)-len(w.lstrip('a')))%r

def words(t,i):
    for pos in combinations(range(t+i),i):
        a=set(pos);yield ''.join('a' if k in a else 'b' for k in range(t+i))

@lru_cache(None)
def census(r,h,m):
    # m=3 here means no pure-b word of B<=2. Removing a longer marker relaxes UD.
    fixed=['a'*r]+(['b'*m] if m<=2 else [])
    need=r-h-int(m==1)
    if need<0:return ()
    groups=[]
    for t in (1,2):
        rows=defaultdict(list)
        for i in (1,2,3):
            for w in words(t,i):
                k=row(w,r)
                if k==('b'*t,0) and m<=t and t%m==0:continue
                rows[k].append((w,i))
        groups.append(tuple(rows.values()))
    result=set()
    def visit(t,k,code,p1,p2,left):
        if t==1 and not 0<=left<=len(groups[0])-k:return
        if k==len(groups[t-1]):
            if t==1:visit(2,0,code,p1,p2,0)
            else:result.add((tuple(p1),tuple(p2)))
            return
        visit(t,k+1,code,p1,p2,left)
        for w,i in groups[t-1][k]:
            if (t==2 or left>0) and ud(code+[w]):
                p=p1 if t==1 else p2;p[i-1]+=1
                visit(t,k+1,code+[w],p1,p2,left-int(t==1));p[i-1]-=1
    visit(1,0,fixed,[0]*3,[0]*3,need)
    return tuple(sorted(result))

@lru_cache(None)
def caps(r,t,m):
    return tuple(sum(comb(t-1+k-p,k-p) for p in range(min(r-1,k)+1))-int(m<=t and t%m==0) for k in (0,1,2,3))

def g(r,k):
    if k<0:return 0
    if r==0:return 3**k
    return sum(comb(v+r-1,r-1)*3**(k-v) for v in range(k+1))
def c(i,j,k):return g(j-i,k) if i<j else 2**(i-j)*g(0,k-(i-j))
def offset(r,S,m,j):return g(j,S)-g(j,S-m)-c(r,j,S)
def T(s):return (s*s+7*s+14)//2

def H(r,S,m,j,prof):
    return offset(r,S,m,j)-sum(c(i,j,S-t)*p[i-1] for t,p in enumerate(prof,1) if t<=S for i in (1,2,3))

@lru_cache(None)
def duals(r,S,m,j,a,b):
    terms=[]
    for t in range(3,S+1):
        prev=0
        for k,ct in enumerate(caps(r,t,m)):
            n=ct-prev;prev=ct
            if n:terms.append((n,[(0,0)]+[(c(i,j,S-t),a**t*(b-a)**i*b**(S+3-t-i)) for i in range(max(k,1),4)]))
    ratios={(0,1)}
    for _,opts in terms:
        for c1,w1 in opts:
            for c2,w2 in opts:
                if w1>w2 and c1>c2:ratios.add((c1-c2,w1-w2))
    return tuple((l,d,sum(n*max(d*k-l*w for k,w in opts) for n,opts in terms)) for l,d in sorted(ratios))

def budget(r,S,m,a,b):
    return b**(S+3)-(b-a)**r*b**(S+3-r)-(a**m*b**(S+3-m) if m<=S else 0)-1

def dual_excludes(r,S,m,j,p1,p2):
    B=H(r,S,m,j,(p1,p2))
    for a,b in DUAL_P:
        K=budget(r,S,m,a,b)-sum((p1[i-1]*a*b+p2[i-1]*a*a)*(b-a)**i*b**(S+1-i) for i in (1,2,3))
        if K<0:return True
        if any(l*K+add<d*(B+1) for l,d,add in duals(r,S,m,j,a,b)):return True
    return False

@lru_cache(None)
def coeff(S,t,i):return tuple(a**t*(b-a)**i*b**(S+3-t-i) for a,b in P)
def subtract(K,co,n):return tuple(k-w*n for k,w in zip(K,co))

def scalar(r,S,m,j,p1,p2):
    K=tuple(budget(r,S,m,a,b) for a,b in P)
    u1=1;u2=1-int(r==2);h=0;stock=0
    future=T(S)-(T(S-m) if m<=S else 0)-int(r==2)
    for t,p in ((1,p1),(2,p2)):
        x,y,z=p
        for i,n in enumerate(p,1):K=subtract(K,coeff(S,t,i),n)
        u1+=int(t<m)-x;u2+=u1-y;old=h;h=3*h+u2-z
        if h<0 or h-old+z<0:return
        if t<=S-(1 if j==3 else 2):stock+=2**(S-t-1)*h
        future-=x*(S+3-t)+y
    if min(K)<0 or 1+stock>=future:return
    def walk(t,K,u1,u2,h,stock,future,profile):
        _,c1,c2,c3=caps(r,t,m)
        co1,co2,co3=[coeff(S,t,i) for i in (1,2,3)]
        for x in range(min(c1,*(k//w for k,w in zip(K,co1)))+1):
            K1=subtract(K,co1,x);f1=future-x*(S+3-t);u1n=u1+int(t<m)-x
            if f1<=1+stock:break
            for y in range(min(c2-x,*(k//w for k,w in zip(K1,co2)))+1):
                K2=subtract(K1,co2,y);fn=f1-y;u2n=u2+u1n-y
                if fn<=1+stock:break
                zmax=min(c3-x-y,*(k//w for k,w in zip(K2,co3)))
                hbase=3*h+u2n
                if t==S:
                    if j==3:
                        zlo=max(0,hbase+1);zhi=min(zmax,hbase+fn-stock-1)
                    else:
                        d=-(2*h+u2n)
                        if d<=0:continue
                        zlo=0;zhi=min(zmax,fn-stock-d-1)
                    for z in range(zlo,zhi+1):yield profile+((x,y,z),)
                else:
                    if 2*h+u2n<0:continue
                    zhi=min(zmax,hbase);zlo=0
                    mult=2**(S-t-1) if t<=S-(1 if j==3 else 2) else 0
                    if mult:zlo=max(zlo,hbase-(fn-stock-2)//mult)
                    for z in range(zlo,zhi+1):
                        hn=hbase-z;sn=stock+mult*hn
                        yield from walk(t+1,subtract(K2,co3,z),u1n,u2n,hn,sn,fn,profile+((x,y,z),))
    yield from walk(3,K,u1,u2,h,stock,future,(p1,p2))

def run(r,h,out):
    # h = r - number of source words with exactly one b.
    # Stock excludes S>=9,7,6 for h=1,2,3 respectively.
    start=time.monotonic();counts=Counter();calls=Counter()
    for S in range(2,{1:9,2:7,3:6}[h]):
        if S>=3 and 1+h*2**(S-2)>=T(S):continue
        for m in range(1,S+2):
            for p1,p2 in census(r,h,min(m,3)):
                for j in (2,3):
                    if H(r,1,m,2,(p1,))<0 or H(r,1,m,3,(p1,))<0:raise AssertionError('degree one')
                    if S==2:
                        if H(r,2,m,j,(p1,p2))<0:
                            counts[S,m,j]+=1;out.write(json.dumps([S,m,j,(p1,p2)])+'\n')
                        continue
                    if H(r,2,m,2,(p1,p2))<0 or H(r,2,m,3,(p1,p2))<0:continue
                    hs=(H(r,1,m,3,(p1,p2)),H(r,2,m,3,(p1,p2)))
                    future=T(S)-(T(S-m) if m<=S else 0)-int(r==2)-p1[0]*(S+2)-p2[0]*(S+1)-p1[1]-p2[1]
                    stock=sum(2**(S-t-1)*hs[t-1] for t in (1,2) if t<=S-2)
                    if 1+stock>=future:continue
                    calls['duals']+=1
                    if dual_excludes(r,S,m,j,p1,p2):continue
                    calls['scalar']+=1
                    for p in scalar(r,S,m,j,p1,p2):
                        assert H(r,S,m,j,p)<0
                        counts[S,m,j]+=1;out.write(json.dumps([S,m,j,p])+'\n')
    print('r,h',r,h,'calls',dict(calls),'survivors',sum(counts.values()),'windows',sorted(counts.items()),'seconds',round(time.monotonic()-start,3),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('r',type=int);p.add_argument('h',type=int);p.add_argument('--out',required=True);a=p.parse_args()
    assert 2<=a.r<=3 and 1<=a.h<=a.r
    with open(a.out,'w') as f:run(a.r,a.h,f)
