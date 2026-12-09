#!/usr/bin/env python3
"""Exact diagnostics for the exceptional even polygonal-snake lower theorem.
Standard library; pair witnesses from the block-sum detour formula.
"""
from itertools import combinations_with_replacement
from functools import lru_cache


def row_rigidity(m):
    h=3*m; length=h-1; full=(1<<length)-1
    choices=[]
    for e in range(1,h-1):
        a=sum(1<<j for j in range(e-1,e+2) if 0<=j<length)
        b=sum(1<<j for j in range(e-2,e+1) if 0<=j<length)
        choices.extend([(e,0,a,b),(e,1,b,a)])
    count=0
    for combo in combinations_with_replacement(choices,m):
        L=R=0
        for e,s,a,b in combo:L|=a;R|=b
        if L==R==full:
            assert len({s for e,s,a,b in combo})==1
            assert sorted(e for e,s,a,b in combo)==list(range(1,h-1,3))
            count+=1
    assert count==2
    return count


class Snake:
    def __init__(self,m,t):
        self.h=3*m; self.k=6*m; self.p=self.k-1; self.t=t
        p=self.p; self.N=p*t+1; self.full=(1<<self.N)-1
        self.lam=[];self.rho=[];self.fib={}
        for x in range(self.N):
            a,j=divmod(x,p)
            if j:
                ell=p-self.cdist(j,p);r=self.cdist(0,j)
            else:ell=r=0
            L,R=p*a+ell,p*a+r
            self.lam.append(L);self.rho.append(R)
            self.fib[L+R]=self.fib.get(L+R,0)|(1<<x)
        self.local={}
        for i in range(p+1):
            for j in range(i+1,p+1):
                self.local[i,j]=sum(1<<z for z in range(p+1) if self.cdist(i,z)==self.cdist(j,z))

    def cdist(self,i,j):
        if i==j:return 0
        return self.k-min(abs(i-j),self.k-abs(i-j))

    def block(self,x,y):
        a,j=divmod(x,self.p)
        # For x<y, a cut belongs to the block on its right.
        return a if y<=(a+1)*self.p else None

    def distance(self,x,y):
        if x==y:return 0
        if x>y:x,y=y,x
        a=self.block(x,y)
        return self.cdist(x-a*self.p,y-a*self.p) if a is not None else self.rho[y]-self.lam[x]

    @lru_cache(None)
    def ties(self,x,y):
        if x>y:return self.ties(y,x)
        p=self.p;a=self.block(x,y)
        if a is None:return self.fib.get(self.lam[x]+self.rho[y],0)
        i,j=x-a*p,y-a*p
        ret=self.local[i,j]<<(a*p)
        if self.cdist(i,0)==self.cdist(j,0):ret|=(1<<(a*p))-1
        if self.cdist(i,p)==self.cdist(j,p):ret|=self.full^((1<<((a+1)*p+1))-1)
        return ret

    @staticmethod
    def bits(S):
        while S:
            x=S&-S;S^=x;yield x.bit_length()-1

    def closure(self,S,extra=None):
        # S is known closed if an extra is specified.
        queue=list(self.bits(S)) if extra is None else [extra]
        seen=0 if extra is None else S
        S=S if extra is None else S|(1<<extra)
        while queue:
            x=queue.pop()
            if seen>>x&1:continue
            for y in self.bits(seen):
                new=self.ties(x,y)&~S
                if new:
                    S|=new
                    if S==self.full:return S
                    queue.extend(self.bits(new))
            seen|=1<<x
        return S


def witness(m,t):
    p=6*m-1
    ordinary=[p*a+3*a+1 for a in range(m)]
    right=[p*t-x for x in ordinary]
    if t%2:left=ordinary
    else:left=[p-1]+[p*a+p-1-(3*(a-1)+1) for a in range(1,m+1)]
    return left+right


def test(m,t,raw=False):
    s=Snake(m,t);points=witness(m,t)
    assert len(set(points))==2*m+(t%2==0)
    S=sum(1<<x for x in points)
    assert s.closure(S)==S,(m,t,'closed')
    if raw:
        for x in points:
            for y in range(s.N):
                if x!=y:
                    a=sum(1<<z for z in range(s.N) if s.distance(x,z)==s.distance(y,z))
                    assert a==s.ties(x,y),(m,t,x,y)
    for v in range(s.N):
        if not (S>>v&1):
            assert s.closure(S,v)==s.full,(m,t,v,'extension')
    s.ties.cache_clear()
    return s.N-len(points)


def main():
    print('two-row rigidity covers',sum(row_rigidity(m) for m in (3,5)),flush=True)
    count=0
    for m in (3,5,7):
        for t in ((2*m+3,2*m+4,12*m+3,12*m+4) if m<7 else (2*m+3,2*m+4)):
            count+=test(m,t,raw=(m==3 and t<12*m))
            print('maximal witness PASS',m,t,flush=True)
    print('all single-adjoin closures to full',count,flush=True)

if __name__=='__main__':main()
