#!/usr/bin/env python3
"""Finite diagnostics for the simultaneous-order and edit-robust obstruction.
The manuscript, not these tests, proves the asymptotic statements.
"""
from collections import defaultdict
from itertools import combinations
from random import Random


def L(m,i): return m+2*i
def S(m,i): return m+2*i+1


def entry(m,u,x):
    g,t=divmod(u,m)
    if x<m:
        return g==2 or (g==1 and t<x)
    i,low=divmod(x-m,2)
    return (g==0 and (t<=i if low else t<i)) or (g==1 and not low) or (g==2 and t>=i)


def anti(m,u,v,x,y,flips):
    assert u<v and x<y
    vals=[bool(entry(m,r,c)) ^ ((r,c) in flips) for r,c in ((u,x),(u,y),(v,x),(v,y))]
    assert vals==[False,True,True,False], (m,u,v,x,y,vals)


class DSU:
    def __init__(self): self.d={}
    def root(self,k):
        if k not in self.d: self.d[k]=k
        while self.d[k]!=k:
            self.d[k]=self.d[self.d[k]];k=self.d[k]
        return k
    def join(self,a,b): self.d[self.root(a)]=self.root(b)


def verify_exact(m):
    d=DSU();cols=[{u for u in range(3*m) if entry(m,u,x)} for x in range(3*m)]
    assert len({tuple(sorted(x)) for x in cols})==3*m
    assert len({tuple(x for x in range(3*m) if u in cols[x]) for u in range(3*m)})==3*m
    for x,y in combinations(range(3*m),2):
        a,b=cols[x]-cols[y],cols[y]-cols[x]
        if a and b:
            assert max(b)<min(a)
            for u in b:
                for v in a: d.join(('r',u,v),('c',x,y))
    roots={d.root(('c',x,x+1)) for x in range(m,3*m-1)}
    assert len(roots)==1
    for h in range(1,m+1):
        repl=list(range(m));ordered=list(range(m));cost=0
        for i in range(0,m,h):
            j=min(i+h,m)-1
            for k in range(i,j+1):
                repl.extend((L(m,i),S(m,j)))
                cost+=len(cols[L(m,k)]^cols[L(m,i)])+len(cols[S(m,k)]^cols[S(m,j)])
            ordered.extend([L(m,i)]*(j-i+1)+[S(m,j)]*(j-i+1))
        assert cost<=4*m*(h-1)
        assert ordered==sorted(ordered)
        assert sorted(repl)==sorted(ordered)
    return 3*m-2


def verify_deletion(m,rows,columns):
    c=max(u for u in range(m,2*m) if u not in rows)
    h=min(x for x in range(m) if x not in columns)
    assert h<=c-m
    I=[i for i in range(m) if i not in rows and 2*m+i not in rows and L(m,i) not in columns and S(m,i) not in columns]
    assert len(I)>=m-len(rows)-len(columns)
    d=DSU()
    def join(u,v,x,y):
        assert u not in rows and v not in rows and x not in columns and y not in columns
        anti(m,u,v,x,y,set());d.join(('r',u,v),('c',x,y))
    for i in I: join(i,c,L(m,i),S(m,i))
    for i,j in zip(I,I[1:]):
        join(i,c,L(m,i),S(m,j));join(j,c,L(m,i),S(m,j))
        join(i,2*m+i,L(m,i),S(m,j));join(i,2*m+i,h,L(m,j))
        join(c,2*m+i,h,L(m,j));join(c,2*m+i,S(m,i),L(m,j))
    chain=[x for i in I for x in (L(m,i),S(m,i))]
    assert len({d.root(('c',x,y)) for x,y in zip(chain,chain[1:])})==1
    deg=[sum(entry(m,u,x) for u in range(3*m) if u not in rows) for x in chain]
    assert sum(abs(a-b) for a,b in zip(deg,deg[1:])) >= (2*len(I)-1)*(m-1-len(rows))
    return len(chain)


def verify_robust(m,flips):
    E=len(flips);assert m>=2048 and E*131072<=m*m
    d=max(1,(64*E+m-1)//m);assert 1024*d<=m
    byc=defaultdict(set);byr=defaultdict(set)
    for u,x in flips: byc[x].add(u);byr[u].add(x)
    c=min(range(m+(m+1)//2,2*m),key=lambda u:len(byr[u]))
    assert len(byr[c])<=d
    def good(x): return len(byc[x])<=d and (c,x) not in flips
    def choose(xs): return next(x for x in xs if good(x))
    a=choose(L(m,i) for i in range(m//8));b=choose(S(m,i) for i in range(m//8))
    z=choose(L(m,i) for i in range((7*m+7)//8,m));v=choose(S(m,i) for i in range((7*m+7)//8,m))
    h=choose(range(m//8))
    badmarker=set().union(*(byc[x] for x in (a,b,z,v,h)))
    assert len(badmarker)<=5*d
    lo=(m+3)//4;hi=3*m//4
    t=next(i for i in range(lo,hi+1) if i not in badmarker and 2*m+i not in badmarker)
    edges=DSU();checks=0
    def join(u,v,x,y):
        nonlocal checks
        anti(m,u,v,x,y,flips);edges.join(('r',u,v),('c',x,y));checks+=1
    join(t,c,a,v);join(t,2*m+t,a,v);join(t,2*m+t,h,z);join(c,2*m+t,h,z);join(c,2*m+t,b,z)
    chain=[]
    for start in range(lo,hi-32*d+2,32*d):
        X=next((L(m,i) for i in range(start,start+8*d) if good(L(m,i))),None)
        Y=next((S(m,i) for i in range(start+16*d,start+24*d) if good(S(m,i))),None)
        if X is not None and Y is not None: chain.extend((X,Y))
    assert 128*d*(len(chain)//2)>=m
    for x,y in zip(chain,chain[1:]):
        i=(x-m)//2;j=(y-m)//2
        if (x-m)%2==0:
            t=next(t for t in range(i,j+1) if t not in badmarker|byc[x]|byc[y])
            join(t,c,x,y);join(t,c,a,v)
        else:
            t=next(t for t in range(i,j) if 2*m+t not in badmarker|byc[x]|byc[y])
            join(c,2*m+t,x,y);join(c,2*m+t,b,z)
    assert len({edges.root(('c',x,y)) for x,y in zip(chain,chain[1:])})==1
    def degree(x):
        base=m+x if x<m else (m+1 if (x-m)%2 else 2*m)
        return base+sum(1-2*entry(m,u,x) for u in byc[x])
    deg=list(map(degree,chain));tv=sum(abs(a-b) for a,b in zip(deg,deg[1:]))
    assert 256*d*tv>=m*m
    assert all((a>b)==((x-m)%2==0) for a,b,x in zip(deg,deg[1:],chain))
    return len(chain),checks


def main():
    rng=Random(29);e=0;de=0;ch=0;chk=0
    for m in range(2,31): e+=verify_exact(m)
    for m in (20,40,100,200):
        for _ in range(32):
            rows=set(rng.sample(range(3*m),rng.randrange(m//10+1)))
            cols=set(rng.sample(range(3*m),rng.randrange(m//10+1)))
            de+=verify_deletion(m,rows,cols)
    for m in (2048,4096,8192,16384,65536):
        E=m*m//131072
        for mode in range(6):
            flips=set()
            while len(flips)<E:
                if mode==0: u,x=rng.randrange(3*m),rng.randrange(3*m)
                elif mode==1: u,x=rng.randrange(3*m),rng.randrange(max(1,m//64))
                elif mode==2: u,x=rng.randrange(max(1,m//64)),rng.randrange(3*m)
                elif mode==3:
                    i=rng.randrange(m);u,x=i,S(m,i)
                    if (u,x) in flips: u=rng.randrange(3*m)
                elif mode==4: u,x=rng.randrange(m,2*m),rng.randrange(m,3*m)
                else:
                    u,x=rng.randrange(3*m),rng.randrange(m,3*m)
                flips.add((u,x))
            n,k=verify_robust(m,flips);ch+=n;chk+=k
    print(f'PASS {e} exact rigidity comparisons; {de} deletion-surviving chain columns; {ch} edit-surviving chain columns; {chk} retained anti-diagonal links')


if __name__=='__main__': main()
