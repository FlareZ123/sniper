#!/usr/bin/env python3
"""Exact rank-three core + free-block formula and independent full-profile check."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb
import random,time,argparse
from saturation_check_agent61 import free_profiles,rank_binary,graph_rank

def C(p,j):return comb(p,j) if 0<=j<=p else 0
class Basis:
    def __init__(self):self.rows={}
    def add(self,v):
        v=list(map(Q,v))
        for i,u in self.rows.items():
            c=v[i]
            if c:v=[x-c*y for x,y in zip(v,u)]
        for i,c in enumerate(v):
            if c:self.rows[i]=[x/c for x in v];return
    def __len__(self):return len(self.rows)

def dims(n,lines,p):
    a=[n-l.bit_count() for l in lines]
    U=[[int(not (l>>e)&1) for l in lines] for e in range(n)]
    A=Basis();B=Basis()
    for u in U:A.add(u);B.add(u)
    assert len(A)==n
    A.add([1]*len(a));B.add([1]*len(a));out=[(len(A),len(B))]
    for t in range(1,min(p,len(set(a)))+1):
        v=[Q(1,x+t) for x in a];A.add(v);B.add(v)
        for u in U:B.add([x*y for x,y in zip(u,v)])
        out.append((len(A),len(B)))
    return out

def profile(n,lines,p,ab=None):
    if ab is None:ab=dims(n,lines,p)
    h0=[C(p,k)+n*C(p,k-1)+n*C(p,k-2)+C(p,k-3) for k in range(p+4)];hb=h0[:]
    for j in range(p+1):
        a,b=ab[min(j,len(ab)-1)];c=C(p,j);i=min(C(p,j-1),c);hb[j+1]+=(a-n)*c+(b-a)*i
    return h0,hb

def rank3(n,lines):
    return [min(2,m.bit_count()) if any(m&l==m for l in lines) else 3 for m in range(1<<n)]

def from_rank(rank):
    n=len(rank).bit_length()-1;assert rank[-1]==3
    lines=[m for m,r in enumerate(rank) if r==2 and all(rank[m|(1<<i)]==3 for i in range(n) if not m>>i&1)]
    return n,lines

def from_long(n,L):
    L=list(L);assert all(2<=a.bit_count()<n for a in L)
    assert all((a&b).bit_count()<=1 for a,b in combinations(L,2))
    for a,b in combinations(range(n),2):
        m=(1<<a)|(1<<b)
        if not any(m&l==m for l in L):L.append(m)
    return L

def random_lines(n,rng):
    L=[]
    for _ in range(rng.randrange(1,2*n+1)):
        k=rng.randrange(3,max(4,min(n-1,n//2+2)))
        m=sum(1<<i for i in rng.sample(range(n),k))
        if all((m&a).bit_count()<=1 for a in L):L.append(m)
    return from_long(n,L)

def lc(a):return all(y*y>=x*z for x,y,z in zip(a,a[1:],a[2:]))
def uni(a):return all(a[i]>=a[i-1] or not any(a[j]>a[j-1] for j in range(i+1,len(a))) for i in range(1,len(a)))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--mode',choices=['exact','screen'],default='exact');p.add_argument('--trials',type=int,default=100);args=p.parse_args();rng=random.Random(61);start=time.time();count=0
    if args.mode=='exact':
        cases=[from_rank(graph_rank(4,list(combinations(range(4),2)))),from_rank(rank_binary(list(range(1,8)))),from_rank([min(3,i.bit_count()) for i in range(32)])]
        for n in range(5,9):
            for k in range(3):cases.append((n,random_lines(n,rng)))
        for i,(n,lines) in enumerate(cases):
            print('case',i,n,lines,'dims',dims(n,lines,30),flush=True)
            r=rank3(n,lines)
            for p in (0,1,2,3,5,8,15,25):
                exp=profile(n,lines,p);act=free_profiles(r,p)
                assert exp==act,(n,lines,p,exp,act)
                count+=1
            print('PASS so far',count,'time',round(time.time()-start,1),flush=True)
    else:
        for trial in range(args.trials):
            n=rng.randrange(6,35);lines=random_lines(n,rng);ab=dims(n,lines,n)
            for p in (0,1,2,3,4,5,8,15,25,40,65,100,200,500):
                a,b=profile(n,lines,p,ab);d=[y-x for x,y in zip(a,b)]
                if not lc(b) or not uni(d):raise AssertionError((trial,n,lines,ab,p,a,b,d))
                count+=1
            if trial%10==0:print('ok',trial,count,'time',round(time.time()-start,1),flush=True)
    print('PASS',count,'time',round(time.time()-start,1),flush=True)
