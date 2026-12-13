#!/usr/bin/env python3
"""Exact threshold encoding for one-edge-defect split templates (n>=4).

G consists of I with exactly one edge 0--1, clique C, and unknown cross edges.
H=complement exchanges blocks; its clique lacks exactly one edge 0--1.
The pure and mixed seed cases are proved exhaustive in the companion note.
"""
from itertools import combinations
from template_ng53 import CNF as TemplateCNF
import argparse
class CNF(TemplateCNF):
    def failure(self,h,a,R,B,cutoff):
        n=self.m+self.k;R=tuple(sorted(R));B=tuple(sorted(B));S=set(R+B)
        q=a-len(S)
        if q<=0:return
        flags=[]
        for v in range(n):
            if v in S:continue
            x=self.generic_miss(h,v,R);y=self.generic_miss(h,v,B)
            if x==0 or y==0:q-=1
            elif x is not None or y is not None:flags.append((x,y))
        self.atleast_generic(flags,q,cutoff)
    def exact(self,h,a,cutoff):
        n=self.m+self.k
        C=tuple(range(self.m,n)) if h==0 else tuple(range(self.m))
        I=tuple(range(self.m)) if h==0 else tuple(range(self.m,n))
        for z in range(2,min(len(C),a-1)+1):
            for S in combinations(C,z):
                for k in range(1,z//2+1):
                    for R in combinations(S,k):
                        if 2*k==z and S[0] not in R:continue
                        B=tuple(v for v in S if v not in R)
                        self.failure(h,a,R,B,cutoff)
                        if z+1>=a:continue
                        if h==0:
                            # Only the endpoints of the extra edge can help an I-white.
                            for v in (0,1):
                                self.failure(h,a,R+(v,),B,cutoff)
                                self.failure(h,a,R,B+(v,),cutoff)
                        else:
                            # Only the missing clique edge can leave a clique white
                            # deficient. One I seed of that color is sufficient.
                            if len(R)==1 and R[0] in (0,1) and 1-R[0] not in S:
                                for v in I:self.failure(h,a,R+(v,),B,cutoff)
                            if len(B)==1 and B[0] in (0,1) and 1-B[0] not in S:
                                for v in I:self.failure(h,a,R,B+(v,),cutoff)
        # If a color has no clique seed, all I whites must have a neighbor of
        # that color within I. Thus I-whites are absent, or one edge endpoint.
        for W in ([(),(0,),(1,)] if h==0 else [()]):
            J=tuple(v for v in I if v not in W)
            for z in range(0,min(len(C),a-1-len(J))+1):
                for T in combinations(C,z):
                    S=J+T
                    for p in range(1,len(J)+1):
                        for R in combinations(J,p):
                            B=tuple(v for v in S if v not in R)
                            if not B:continue
                            if not T and J[0] not in R:continue
                            self.failure(h,a,R,B,cutoff)

def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('m',type=int);p.add_argument('k',type=int);p.add_argument('a',type=int);p.add_argument('b',type=int);p.add_argument('out');p.add_argument('--counter',type=int,default=80);args=p.parse_args()
 assert min(args.m,args.k)>=2 and 2<=args.a<=args.m+2 and 2<=args.b<=args.k+2
 f=CNF(args.m,args.k,[(0,1)],[]);f.canonical();f.exact(0,args.a,args.counter);f.exact(1,args.b,args.counter);f.write(args.out);print('variables',f.n,'clauses',len(f.clauses))
if __name__=='__main__':main()
