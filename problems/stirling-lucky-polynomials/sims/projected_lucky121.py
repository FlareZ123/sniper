#!/usr/bin/env python3
"""Exact high-prefix lucky-polynomial marginals, via first crossings."""
from collections import defaultdict, Counter
from functools import lru_cache
from math import comb, prod
import argparse

def W(c,j):
    return prod(c-2*i-1 for i in range(j))

class Projector:
    def __init__(self,N):
        self.N=N
        self.beta=3*(N+2)*(2*N+4).bit_length()+16
        self.B=1<<self.beta
        self.mask=self.B-1

    @lru_cache(None)
    def K(self,a,c,r):
        assert a>=2*r>=0 and c>=0
        if c==0:
            return int(r==0)
        z=self.B*self.K(a,c-1,r)
        if c>=2:
            z+=(c-1)*self.S(a,c-2,r)
        if r:
            z+=self.S(a-2,c,r-1)
        return z

    @lru_cache(None)
    def P(self,A,k):
        if A<2*k:
            return 0
        return self.P(A-1,k)+self.K(A,1,k)

    @lru_cache(None)
    def S(self,a,b,r):
        z=self.K(a,b+1,r)
        for t in range(b//2+1):
            for e in range(r+1):
                k=t+e
                if 2*k<=a+b-1:
                    z+=comb(k,e)*W(b,t)*self.K(a-2*e,b-2*t,r-e)*self.P(a+b-1,k)
        return z

    @lru_cache(None)
    def T(self,n,M):
        if n==0:
            return 1
        if M<=0:
            return 0
        if M>n:
            return self.T(n,n)
        z=self.B*sum(self.T(n-1,m) for m in range(1,M+1))
        for u in range(1,min(M,n-1)+1):
            z+=(n-2+u)*(self.T(n-1,u)-self.T(n-1,u-1))
        for r in range((n-2-M)//2+1):
            z+=(n-2+M)*self.P(n-2-M,r)*self.Dagg(n-2,M,r)
        return z

    def Dagg(self,p,M,r):
        l=p-2*r
        assert l>=M>=0
        return prod(l+M+2*j for j in range(r))*self.T(l,M)

    @lru_cache(None)
    def row(self,a,c,s):
        """One group: D_s(P+v^c)=sum_t row(a,c,s)[t] D_t(P)."""
        out=defaultdict(int)
        for j in range(min(s,c//2)+1):
            t=s-j
            b=c-2*j
            w=comb(s,j)*W(c,j)
            if b==0:
                out[t]+=w
            elif a>=2*t:
                for k in range((a-2*t)//2+1):
                    out[t+k]+=w*self.K(a-2*t,b,k)
        return tuple(sorted((t,x) for t,x in out.items() if x))

    def high_suffix(self,p,v,Q):
        """Sum F(P+Q) over admissible lower P of size p, max<=v-1."""
        assert Q and Q[0]==v and v>=1
        assert all(Q[i]<=p+i+1 for i in range(len(Q)))
        assert all(Q[i]<=Q[i+1] for i in range(len(Q)-1))
        return self.value(p,v,tuple(sorted(Counter(Q).items())),0)

    @lru_cache(None)
    def value(self,p,v,groups,s):
        if not groups:
            return self.Dagg(p,v-1,s)
        u,c=groups[-1]
        lower=groups[:-1]
        m=p+sum(k for _,k in lower)
        a=m+1-u
        assert a>=0 and m+c-2*s>=v-1
        z=0
        for t,w in self.row(a,c,s):
            assert m-2*t>=v-1
            z+=w*self.value(p,v,lower,t)
        return z

    def prefix(self,n,highs):
        h=len(highs)
        assert h<=n
        if not h:
            return self.T(n,n)
        assert all(2*i<=x<=n+i for i,x in enumerate(highs,1))
        assert all(highs[i]<highs[i+1] for i in range(h-1))
        Q=tuple(reversed([n+1+i-x for i,x in enumerate(highs,1)]))
        v=Q[0]
        return sum(self.high_suffix(n-h-e,v,(v,)*e+Q)
                   for e in range(n-h-v+2))

    def decode(self,z,n):
        out=[]
        for _ in range(n+1):
            out.append(z&self.mask)
            z>>=self.beta
        assert z==0
        return tuple(out)

def states(n,h):
    def walk(a):
        if len(a)==h:
            yield a
            return
        i=len(a)+1
        for x in range(max(2*i,a[-1]+1 if a else 0),n+i+1):
            yield from walk(a+(x,))
    yield from walk(())

def literal(n,B):
    """Literal indexed-gap insertion on the complete binary highs."""
    d={():1}
    for m in range(n):
        e=defaultdict(int)
        for a,w in d.items():
            for g in range(2*m+1):
                b=tuple(sorted([x+2*(x>g) for x in a]+[g+1,g+2])[1:])
                e[b]+=w*(B if not a or g<a[0] else 1)
        d=e
    return d

def selftest(limit):
    P=Projector(limit)
    count=0
    for n in range(limit+1):
        d=literal(n,P.B)
        assert sum(d.values())==P.T(n,n)
        for h in range(n+1):
            D=defaultdict(int)
            for s,x in d.items():
                D[s[:h]]+=x
            assert len(D)==comb(n+h,h)-(comb(n+h,h-1) if h else 0)
            for a,x in D.items():
                assert P.prefix(n,a)==x,(n,h,a,P.decode(P.prefix(n,a),n),P.decode(x,n))
                count+=1
        assert sum(P.decode(P.T(n,n),n))==prod(range(1,2*n,2))
    print('PASS literal full-polynomial prefix marginals:',count,'through order',limit)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--test',type=int,default=8)
    ap.add_argument('--n',type=int,default=0)
    ap.add_argument('--h',type=int,default=2)
    args=ap.parse_args()
    selftest(args.test)
    if args.n:
        P=Projector(args.n)
        z=0;c=0
        for a in states(args.n,args.h):
            z+=P.prefix(args.n,a);c+=1
        assert z==P.T(args.n,args.n)
        print('PASS all projected states:',c,'n',args.n,'h',args.h)
