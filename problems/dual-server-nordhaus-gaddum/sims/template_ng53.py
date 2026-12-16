#!/usr/bin/env python3
"""Necessary dual-server clauses from a prescribed two-block template."""
from itertools import combinations
from functools import lru_cache
from math import comb
import argparse
from near_split53 import CNF as NearCNF, pairs

# Boolean literal representation: integer +/-v, 0 true, None false.
class CNF(NearCNF):
    @lru_cache(None)
    def generic_miss(self,h,v,S):
        """Return literal for no neighbor in S on side h."""
        L=[]
        for u in S:
            if (v<self.m)==(u<self.m):
                if v<self.m:adj=(min(v,u),max(v,u)) in self.bad[1]
                else:adj=(min(v,u)-self.m,max(v,u)-self.m) not in self.bad[0]
                if adj!=bool(h):return None
            else:
                i,j=(v,u-self.m) if v<self.m else (u,v-self.m)
                e=self.edge(i,j);L.append(e if h else -e)
        if not L:return 0
        if len(L)==1:return L[0]
        key=tuple(sorted(L));return self.conjunction(key)
    @lru_cache(None)
    def conjunction(self,L):
        t=self.fresh()
        for l in L:self.add(-t,l)
        self.add(t,*(-l for l in L));return t
    def atleast_generic(self,flags,q,cutoff):
        if q<=0:return
        if q>len(flags):self.add();return
        t=len(flags)-q+1
        if comb(len(flags),t)<=cutoff:
            for T in combinations(flags,t):self.add(*(v for pair in T for v in pair if v is not None))
        else:
            # Implications for a bounded sequential counter; same recurrence as near_split53.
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
    def full(self,h,a,maxsmall,maxsize,maxextra,cutoff):
        n=self.m+self.k
        clique=tuple(range(self.m,n)) if h==0 else tuple(range(self.m))
        I=tuple(range(self.m)) if h==0 else tuple(range(self.m,n))
        cs=set(clique)
        for z in range(2,min(n,a-1,maxsize or n)+1):
            for j in range(0,min(z,len(I),maxextra if maxextra is not None else len(I))+1):
                if z-j>len(clique):continue
                for U in combinations(I,j):
                    for V in combinations(clique,z-j):
                        S=tuple(sorted(U+V));W=tuple(v for v in range(n) if v not in S)
                        for k in range(1,min(z//2,maxsmall or n)+1):
                            for R in combinations(S,k):
                                if 2*k==z and S[0] not in R:continue
                                B=tuple(v for v in S if v not in R)
                                q=a-z;flags=[]
                                for v in W:
                                    x=self.generic_miss(h,v,R);y=self.generic_miss(h,v,B)
                                    if x==0 or y==0:q-=1
                                    elif x is not None or y is not None:flags.append((x,y))
                                self.atleast_generic(flags,q,cutoff)

def main():
 p=argparse.ArgumentParser();p.add_argument('m',type=int);p.add_argument('k',type=int);p.add_argument('a',type=int);p.add_argument('b',type=int);p.add_argument('out');p.add_argument('--iedges',default='0-1');p.add_argument('--cmissing',default='');p.add_argument('--small',type=int);p.add_argument('--maxsize',type=int);p.add_argument('--maxextra',type=int,default=1);p.add_argument('--counter',type=int,default=80);args=p.parse_args()
 ie,ce=pairs(args.iedges),pairs(args.cmissing)
 f=CNF(args.m,args.k,ie,ce);f.canonical();f.full(0,args.a,args.small,args.maxsize,args.maxextra,args.counter);f.full(1,args.b,args.small,args.maxsize,args.maxextra,args.counter);f.write(args.out);print('variables',f.n,'clauses',len(f.clauses))
if __name__=='__main__':main()
