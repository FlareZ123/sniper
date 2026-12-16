#!/usr/bin/env python3
"""Necessary dual-server threshold clauses for a fixed two-block template.

Block I has a prescribed graph, C another; cross incidences unknown. A seed
partition in either block serves all eligible vertices, and every deficient
vertex is colored red. Nonempty seed classes are retained. The template is
specified by internal edges of I and missing internal edges of C.
"""
from itertools import combinations
from functools import lru_cache
from math import comb
import argparse
from split_ng53 import CNF as SplitCNF

class CNF(SplitCNF):
    def __init__(self,m,k,iedges,cmissing):
        super().__init__(m,k)
        self.bad=(frozenset(cmissing),frozenset(iedges))
    def canonical(self):
        # Only transpose true twin positions in each prescribed internal graph.
        for h,n,d in [(0,self.m,self.bad[1]),(1,self.k,self.bad[0])]:
            for i,j in combinations(range(n),2):
                if any(((min(i,v),max(i,v)) in d)!=((min(j,v),max(j,v)) in d) for v in range(n) if v!=i and v!=j):continue
                if h:self.lex([self.edge(v,i) for v in range(self.m)],[self.edge(v,j) for v in range(self.m)])
                else:self.lex([self.edge(i,v) for v in range(self.k)],[self.edge(j,v) for v in range(self.k)])
    def atleast(self,flags,q):
        # T_j,l -> at least l of first j rows miss one of their two seeds.
        # None denotes false; 0 denotes true. Only generate live states.
        if q<=0:return
        if q>len(flags):self.add();return
        old={0:0}
        for j,(x,y) in enumerate(flags,1):
            cur={0:0}
            for l in range(max(1,q-(len(flags)-j)),min(q,j)+1):
                t=self.fresh();cur[l]=t
                a,b=old.get(l),old.get(l-1)
                if a!=0 and b!=0:self.add(-t,*[v for v in (a,b) if v is not None])
                if a!=0:self.add(-t,*([a] if a is not None else []),x,y)
            old=cur
        self.add(old[q])
    def threshold(self,h,a,maxsmall=None,maxsize=None,counter=None):
        m,k=(self.k,self.m) if h else (self.m,self.k)
        bad=self.bad[h]
        def adjacent(u,v):return (min(u,v),max(u,v)) not in bad and u!=v
        for z in range(2,min(k,a-1)+1):
            if maxsize is not None and z>maxsize:continue
            for i in range(1,z//2+1):
                if maxsmall is not None and i>maxsmall:continue
                for S in combinations(range(k),z):
                    for R in combinations(S,i):
                        if 2*i==z and S[0] not in R:continue
                        B=tuple(x for x in S if x not in R)
                        d=sum(not any(adjacent(v,r) for r in R) or not any(adjacent(v,b) for b in B) for v in range(k) if v not in S)
                        q=a-z-d
                        if q<=0:continue
                        if q>m:self.add();return
                        flags=[(self.miss(h,v,R),self.miss(h,v,B)) for v in range(m)]
                        t=m-q+1
                        if counter is not None and comb(m,t)>counter:self.atleast(flags,q)
                        else:
                            for T in combinations(range(m),t):self.add(*(l for v in T for l in flags[v]))

def pairs(s):
    return [tuple(map(int,p.split('-'))) for p in s.split(',') if p]

def main():
 p=argparse.ArgumentParser();p.add_argument('m',type=int);p.add_argument('k',type=int);p.add_argument('a',type=int);p.add_argument('b',type=int);p.add_argument('out');p.add_argument('--iedges',default='0-1');p.add_argument('--cmissing',default='');p.add_argument('--small',type=int);p.add_argument('--maxsize',type=int);p.add_argument('--counter',type=int);args=p.parse_args()
 assert min(args.m,args.k)>=2 and min(args.a,args.b)>=2
 ie,ce=pairs(args.iedges),pairs(args.cmissing)
 assert all(0<=i<j<args.m for i,j in ie) and all(0<=i<j<args.k for i,j in ce)
 f=CNF(args.m,args.k,ie,ce);f.canonical();f.threshold(0,args.a,args.small,args.maxsize,args.counter);f.threshold(1,args.b,args.small,args.maxsize,args.counter);f.write(args.out)
 print('variables',f.n,'clauses',len(f.clauses))
if __name__=='__main__':main()
