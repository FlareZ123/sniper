#!/usr/bin/env python3
"""Necessary dual-server threshold clauses using anchored deficit cardinalities."""
from itertools import combinations
from functools import lru_cache
from math import comb
import argparse
from split_ng53 import CNF as LexCNF

class CNF(LexCNF):
    def __init__(self,n,d,interval):
        self.order=n;self.d=d;self.interval=interval
        self.edges={e:i+1 for i,e in enumerate(combinations(range(n),2))};self.n=len(self.edges);self.clauses=[]
        self.edgeknown={self.edge(0,i):i>=n-d for i in range(1,n)}
        for v,x in self.edgeknown.items():self.add(v if x else -v)
    def edge(self,i,j):return self.edges[(i,j) if i<j else (j,i)]
    def literal(self,e):
        x=self.edgeknown.get(abs(e))
        if x is None:return e
        return 0 if x==(e>0) else None
    def canonical(self):
        # Among permutations fixing anchor, minimum adjacency word sorts the other rows.
        for i,j in combinations(range(1,self.order),2):
            if (i>=self.order-self.d)!=(j>=self.order-self.d):continue
            v=[k for k in range(1,self.order) if k not in (i,j)]
            self.lex([self.edge(i,k) for k in v],[self.edge(j,k) for k in v])
    @lru_cache(None)
    def miss(self,h,v,S):
        L=[]
        for u in S:
            l=self.literal(self.edge(u,v)*(1 if h else -1))
            if l is None:return None
            if l:L.append(l)
        if not L:return 0
        if len(L)==1:return L[0]
        key=tuple(sorted(L));return self.conjunction(key)
    @lru_cache(None)
    def conjunction(self,L):
        t=self.fresh()
        for l in L:self.add(-t,l)
        self.add(t,*(-l for l in L));return t
    def atleast(self,flags,q,cutoff):
        if q<=0:return
        if q>len(flags):self.add();return
        t=len(flags)-q+1
        if comb(len(flags),t)<=cutoff:
            for T in combinations(flags,t):self.add(*(v for pair in T for v in pair if v is not None))
        else:
            old={0:0}
            for j,fl in enumerate(flags,1):
                cur={0:0}
                for l in range(max(1,q-(len(flags)-j)),min(q,j)+1):
                    T=self.fresh();cur[l]=T
                    a,b=old.get(l),old.get(l-1)
                    if a!=0 and b!=0:self.add(-T,*[v for v in (a,b) if v is not None])
                    if a!=0:self.add(-T,*([a] if a is not None else []),*(v for v in fl if v is not None))
                old=cur
            self.add(old[q])
    def degrees(self,cutoff):
        for v in range(1,self.order):
            for h in range(1+self.interval):
                q=self.d;flags=[]
                for u in range(self.order):
                    if u==v:continue
                    l=self.literal(self.edge(u,v)*(-1 if h else 1))
                    if l==0:q-=1
                    elif l is not None:flags.append((l,))
                self.atleast(flags,q,cutoff)
    def threshold(self,h,a,small,extra,cutoff,anchoronly):
        n=self.order
        for z in range(max(2,a-1-extra),a):
            print('side',h,'z',z,'start',self.n,len(self.clauses),flush=True)
            for S in combinations(range(n),z):
                if anchoronly and z<a-1 and z>3 and 0 not in S:continue
                W=tuple(v for v in range(n) if v not in S)
                for k in range(1,min(z//2,small)+1):
                    for R in combinations(S,k):
                        if 2*k==z and S[0] not in R:continue
                        B=tuple(v for v in S if v not in R)
                        q=a-z;flags=[]
                        for v in W:
                            x=self.miss(h,v,R);y=self.miss(h,v,B)
                            if x==0 or y==0:q-=1
                            elif x is not None or y is not None:flags.append((x,y))
                        self.atleast(flags,q,cutoff)

def main():
 p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('a',type=int);p.add_argument('b',type=int);p.add_argument('d',type=int);p.add_argument('out');p.add_argument('--small',type=int,default=2);p.add_argument('--extra',type=int,default=1);p.add_argument('--counter',type=int,default=24);p.add_argument('--no-interval',action='store_true');p.add_argument('--all-extra',action='store_true');args=p.parse_args()
 assert 0<=args.d<args.n and 2<=min(args.a,args.b)<=max(args.a,args.b)<=args.n
 f=CNF(args.n,args.d,not args.no_interval);f.canonical();f.degrees(args.counter);f.threshold(0,args.a,args.small,args.extra,args.counter,not args.all_extra);f.threshold(1,args.b,args.small,args.extra,args.counter,not args.all_extra);f.write(args.out);print('variables',f.n,'clauses',len(f.clauses))
if __name__=='__main__':main()
