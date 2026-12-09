#!/usr/bin/env python3
"""Exact, no-n-cutoff Pillai extension search from a supplied certified base.

Every branch is either arithmetically excluded or exhaustively enumerated.
A capacity exception is an incomplete run, never an exclusion.
Python integer arithmetic; sieve for all prefix primes.
"""
from math import gcd,isqrt,prod
from bisect import bisect_left,bisect_right
from collections import Counter
import sys,time

BASES={
 'first':(3,37,43,42307,116341),
 'second':(17,41,127,277,4549,20323,2830433),
 'six':(2,13,151,34649,64783,929765438293),
}

def prime_exact(p):
    if p<2:return False
    if p%2==0:return p==2
    for q in range(3,isqrt(p)+1,2):
        if p%q==0:return False
    return True

class Sieve:
    def __init__(self):self.limit=1;self.primes=[]
    def interval(self,l,h):
        if l>h:return []
        if h>self.limit:
            hnew=max(h,2*self.limit,10000)
            if h>100_000_000:raise RuntimeError(f'sieve capacity, incomplete: {l=} {h=}')
            hnew=min(hnew,100_000_000)
            flags=bytearray(b'\x01')*(hnew+1);flags[:2]=b'\x00\x00'
            for i in range(2,isqrt(hnew)+1):
                if flags[i]:flags[i*i:hnew+1:i]=b'\x00'*((hnew-i*i)//i+1)
            self.primes=[i for i in range(2,hnew+1) if flags[i]];self.limit=hnew
        return self.primes[bisect_left(self.primes,l):bisect_right(self.primes,h)]

def ceildiv(a,b):return -(-a//b)
def firstres(lo,res,mod):return lo+(res-lo)%mod

class Search:
    def __init__(self,base):
        self.base=base;self.n=prod(base);self.P=prod(2*p-1 for p in base)
        assert all(prime_exact(p) for p in base) and len(set(base))==len(base)
        assert (self.P+1)%self.n==0
        self.c=(self.P+1)//self.n;self.sieve=Sieve();self.stat=Counter();self.hits=[]
    def good(self,A,B,C,q):
        return A%q!=0 and B%q!=0 and gcd(A*C,2*q-1)==1
    def terminal(self,A,B,C,prefix):
        self.stat['terminal']+=1
        D=4*B-C*A
        if D<=0:return
        assert D%2==0 and B%2==1
        d=D//2;H=(B+1)//2
        l=max(prefix[-1]+1 if prefix else 3,3,2*B//D+1)
        h=(4*B-1)//D
        self.stat['max_x']=max(self.stat['max_x'],h)
        if l>h:return
        def ordered(x):return D*x*x+B+1<4*B*x
        if not ordered(l):return
        if not ordered(h):
            lo,hi=l,h
            while hi-lo>1:
                x=(lo+hi)//2
                if ordered(x):lo=x
                else:hi=x
            h=lo
        # All positive ordered solutions lie in this integer interval. Q and
        # S=x+y decrease on it (differentiate the exact rational expression).
        def den(x):return D*x-2*B
        def yn(x):return 2*B*x-B-1
        qlo=ceildiv(h*yn(h),den(h));qhi=l*yn(l)//den(l)
        tlo=ceildiv(h*den(h)+yn(h),2*den(h));thi=(l*den(l)+yn(l))//(2*den(l))
        if qlo>qhi or tlo>thi:return
        # Additional extension-specific obstruction: T_total = (C*A*Q-1)/P(n).
        # If its maximum is <=n, it cannot be 1 mod n.
        if (C*A*qhi-1)//self.P<=self.n:
            self.stat['nested_size_reject']+=1;return
        # Because all terminal primes are odd, Q odd and S even.
        if (H+d)%2:return
        assert gcd(B,d)==1 and gcd(C*A,B)==1
        sr=((H+d)//2*pow(B,-1,d))%d if d>1 else 0
        sf=firstres(tlo,sr,d);sc=max(0,(thi-sf)//d+1)
        qr=pow(C*A,-1,B);qr+=B*(qr%2==0);qm=2*B
        qf=firstres(qlo,qr,qm);qc=max(0,(qhi-qf)//qm+1)
        if not sc or not qc:
            self.stat['residue_reject']+=1;return
        def candidate(x,y):
            if not (l<=x<=h and x<y and y%2==1 and x%2==1):return
            if B*(2*x-1)*(2*y-1)+1!=C*A*x*y:raise AssertionError('bad candidate')
            self.stat['integer_pairs']+=1
            # Report even composite pairs as a safe superset. Exact prime tests
            # are needed only to certify a positive solution.
            self.hits.append((C,prefix+(x,y)))
        def fromsum(t,Q):
            if Q<=0 or Q>t*t:return
            dsc=t*t-Q;z=isqrt(dsc)
            if z*z==dsc and z:candidate(t-z,t+z)
        # Exact adaptive enumeration: choose the smallest guaranteed superset.
        if sc<=qc and sc<=h-l+1:
            for t in range(sf,thi+1,d):
                self.stat['sum_trials']+=1
                z=2*B*t-H
                assert z%d==0
                Q=z//d
                if qlo<=Q<=qhi and Q%2:fromsum(t,Q)
        elif qc<=h-l+1:
            for Q in range(qf,qhi+1,qm):
                self.stat['product_trials']+=1
                z=d*Q+H
                if z%(2*B)==0 and tlo<=z//(2*B)<=thi:fromsum(z//(2*B),Q)
        else:
            for x in self.sieve.interval(l,h):
                self.stat['prime_trials']+=1
                y,rem=divmod(yn(x),den(x))
                if not rem:candidate(x,y)
    def search(self,A,B,C,prefix,s,odd_only):
        self.stat['nodes']+=1
        D=(B<<s)-C*A
        if D<=0:return
        if gcd(C,B)!=1 or gcd(A,B)!=1:return
        if s==2:
            self.terminal(A,B,C,prefix);return
        assert s>=3
        l=max((prefix[-1]+1 if prefix else 2), (B<<(s-1))//D+1)
        if odd_only:l=max(l,3)
        h=(s*(B<<(s-1))-1)//D
        if l>h:return
        # The increasing full ratio at the repeated minimum is a strict lower
        # bound. Consecutive integers make it stronger without prime lookahead.
        def test(q):
            Q=prod(q+i for i in range(s));T=prod(2*(q+i)-1 for i in range(s))
            return B*T+1<=C*A*Q
        if not test(l):return
        lo,hi=l,h
        while lo<hi:
            q=(lo+hi+1)//2
            if test(q):lo=q
            else:hi=q-1
        h=lo;self.stat['max_prefix']=max(self.stat['max_prefix'],h)
        try: ps=self.sieve.interval(l,h)
        except RuntimeError as e: raise RuntimeError(f'{e}; {self.n=} {C=} {prefix=} {s=}') from e
        for q in ps:
            if not self.good(A,B,C,q):continue
            self.search(A*q,B*(2*q-1),C,prefix+(q,),s-1,odd_only)
    def run(self,r):
        assert r>=3
        self.stat=Counter();self.hits=[];t=time.monotonic()
        # m odd: C=2 mod8; m even: C even, and if n is odd the new least
        # prime must be 2. Split these alternatives explicitly.
        for C in range(2,(self.c<<r),2):
            if self.n%2:
                if C%8==2:
                    self.stat['quotients_odd']+=1
                    self.search(self.n,self.P,C,(),r,True)
                if self.good(self.n,self.P,C,2):
                    self.stat['quotients_even']+=1
                    self.search(self.n*2,self.P*3,C,(2,),r-1,True)
            else:
                self.stat['quotients_even']+=1
                self.search(self.n,self.P,C,(),r,True)
        print('COMPLETE',self.n,self.c,'r',r,'stats',dict(sorted(self.stat.items())),'hits',self.hits,'seconds',round(time.monotonic()-t,4),flush=True)
        return self.hits

if __name__=='__main__':
    names=sys.argv[1].split(',') if len(sys.argv)>1 else list(BASES)
    rs=list(map(int,sys.argv[2:])) or [3,4]
    for name in names:
        x=Search(BASES[name]);print('BASE',name,x.n,x.c,flush=True)
        for r in rs:
            try:x.run(r)
            except RuntimeError as e:print('INCOMPLETE',name,r,e,flush=True)
