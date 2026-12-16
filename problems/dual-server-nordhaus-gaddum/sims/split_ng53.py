#!/usr/bin/env python3
"""Necessary split-graph dual-server threshold clauses. Python 3.10+; deterministic."""
from itertools import combinations
from functools import lru_cache
import argparse
class CNF:
    def __init__(self,m,k):
        self.m,self.k=m,k;self.n=m*k;self.clauses=[]
    def fresh(self):
        self.n+=1;return self.n
    def add(self,*lits):self.clauses.append(tuple(lits))
    def edge(self,i,j):return 1+i*self.k+j
    def lex(self,a,b):
        # prefix equality is initial true; compare only when previous prefix true.
        prefix=None
        for x,y in zip(a,b):
            self.add(*(() if prefix is None else (-prefix,)),-x,y)
            z=self.fresh()
            if prefix is not None:self.add(-z,prefix)
            self.add(-z,-x,y);self.add(-z,x,-y)
            self.add(*(() if prefix is None else (-prefix,)),x,y,z)
            self.add(*(() if prefix is None else (-prefix,)),-x,-y,z)
            prefix=z
    def canonical(self):
        for i in range(self.m-1):self.lex([self.edge(i,j) for j in range(self.k)],[self.edge(i+1,j) for j in range(self.k)])
        for j in range(self.k-1):self.lex([self.edge(i,j) for i in range(self.m)],[self.edge(i,j+1) for i in range(self.m)])
    @lru_cache(None)
    def miss(self,h,i,S):
        # S nonempty tuple of clique columns in the relevant graph.
        L=[self.edge(j,i) if h else -self.edge(i,j) for j in S]
        if len(L)==1:return L[0]
        v=self.fresh()
        for l in L:self.add(-v,l)
        self.add(v,*(-l for l in L))
        return v
    def threshold(self,h,a,maxsmall=None,maxsize=None):
        m,k=(self.k,self.m) if h else (self.m,self.k)
        for z in range(2,min(k,a-1)+1):
            if maxsize is not None and z>maxsize:continue
            # If selecting z clique vertices and leaving t independent vertices white,
            # total cost is z+m-t. A valid coloring of cost <a needs t>=m+z-a+1.
            t=m+z-a+1
            if t<=0:self.add();return
            if t>m:continue
            for i in range(1,z//2+1):
                j=z-i
                if maxsmall is not None and i>maxsmall:continue
                for S in combinations(range(k),z):
                    for R in combinations(S,i):
                        if i==j and S[0] not in R:continue
                        B=tuple(x for x in S if x not in R)
                        flags=[(self.miss(h,v,R),self.miss(h,v,B)) for v in range(m)]
                        for T in combinations(range(m),t):
                            self.add(*(l for v in T for l in flags[v]))
    def write(self,path):
        with open(path,'w') as f:
            print('p cnf',self.n,len(self.clauses),file=f)
            for c in self.clauses:print(*c,0,file=f)

def main():
 p=argparse.ArgumentParser();p.add_argument('m',type=int);p.add_argument('k',type=int);p.add_argument('a',type=int);p.add_argument('b',type=int);p.add_argument('out');p.add_argument('--small',type=int);p.add_argument('--maxsize',type=int);p.add_argument('--no-lex',action='store_true');args=p.parse_args()
 assert min(args.m,args.k)>=2 and min(args.a,args.b)>=2
 f=CNF(args.m,args.k)
 if not args.no_lex:f.canonical()
 f.threshold(0,args.a,args.small,args.maxsize);f.threshold(1,args.b,args.small,args.maxsize);f.write(args.out)
 print('variables',f.n,'clauses',len(f.clauses))
if __name__=='__main__':main()
