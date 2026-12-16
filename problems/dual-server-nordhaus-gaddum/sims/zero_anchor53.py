#!/usr/bin/env python3
"""Necessary conditions after deleting an isolated vertex from G."""
from anchor_card53 import CNF as AnchorCNF
from itertools import combinations
import argparse
class CNF(AnchorCNF):
    def common(self,t):
        n=self.order
        for S in combinations(range(n),t):
            flags=[self.miss(1,v,S) for v in range(n) if v not in S]
            if 0 not in flags:self.add(*(v for v in flags if v is not None))
    def ordinary(self,t):
        # Every t-subset has a common neighbor; implies minimum degree at least t.
        self.common(t)

def main():
 p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('a',type=int);p.add_argument('t',type=int);p.add_argument('d',type=int);p.add_argument('out');p.add_argument('--small',type=int,default=3);p.add_argument('--extra',type=int,default=1);p.add_argument('--counter',type=int,default=40);args=p.parse_args()
 f=CNF(args.n,args.d,False);f.canonical();f.degrees(args.counter);f.ordinary(args.t);f.threshold(0,args.a,args.small,args.extra,args.counter,False);f.write(args.out);print('variables',f.n,'clauses',len(f.clauses))
if __name__=='__main__':main()
