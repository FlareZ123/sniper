#!/usr/bin/env python3
"""Complete finite certificate from finite_frontier.cpp survivors (stdin)."""
import sys
from collections import Counter

def upper(k):
    return 5*k*k-k-1 if k%2==0 else 5*k*k-2*k-2

def bits(n):
    while n:
        q=n&-n; n^=q; yield q.bit_length()-1

class System:
    def __init__(self,D,a,b):
        self.mask=(1<<(D+1))-1
        self.imp=[0]*(D+1); self.forbid=0; self.seeds={}
        for r in range(D//a+1):
            for s in range((D-a*r)//b+1):
                x=D-a*r-b*s; y=D-a*s-b*r
                if r==s or y<0:self.forbid|=1<<x
                else:self.imp[x]|=1<<y
                if r<s and y>=0:self.seeds[r,s]=(1<<x)|(1<<y)
    def close(self,seed):
        M=seed|1; todo=M
        while todo:
            if M&self.forbid:return None
            q=todo&-todo;todo^=q;x=q.bit_length()-1
            new=((M<<x)|self.imp[x])&self.mask&~M
            M|=new;todo|=new
        return None if M&self.forbid else M
    def clique(self,k):
        seed=0
        for i in range(k):
            for j in range(i+1,k):
                if (i,j) not in self.seeds:return False
                seed|=self.seeds[i,j]
        return self.close(seed) is not None
    def core(self,r,t):
        adj=[0]*(r+1)
        for (i,j),seed in self.seeds.items():
            if j<=r and self.close(seed) is not None:
                adj[i]|=1<<j;adj[j]|=1<<i
        active=(1<<(r+1))-1
        while active:
            drop=0
            for i in bits(active):
                if (active&adj[i]).bit_count()<t:drop|=1<<i
            if not drop:return active
            active^=drop
        return 0

def main():
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 5
    hi=int(sys.argv[2]) if len(sys.argv)>2 else 20
    counts=Counter();winners=[]
    for line in sys.stdin:
        k,D,a,b,*rs=map(int,line.split());assert lo<=k<=hi
        s=System(D,a,b);counts['systems']+=1
        for r in rs:
            if r==k-1:
                counts['clique_cases']+=1
                if s.clique(k):winners.append((k,D,a,b,r))
                else:counts['excluded']+=1
            else:
                counts['general_cases']+=1
                # The only nonclique survivor has no (k-1)-core even
                # in the union of individually feasible edges.
                assert not s.core(r,k-1),(k,D,a,b,r)
                counts['excluded']+=1
    assert sorted(winners)==[(k,upper(k),2*k,2*(k+1),k-1) for k in range(lo,hi+1)],winners
    print('PASS',dict(counts),'unique canonical winners',len(winners))
if __name__=='__main__':main()
