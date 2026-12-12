#!/usr/bin/env python3
"""Relax A104 exact five-run rectification to doubling <=2|D|+5."""
from odd_farkas104 import Cert
import sys
class Relaxed(Cert):
    def __init__(self,case,K=100,R=20):
        super().__init__(case,K,R)
        self.target=2*self.k+4
    def merge(self,rs,i,acc,cur):
        partial=acc+cur[1]-cur[0]+1
        def next_():
            if i==len(rs):
                self.merge_leaves+=1
                self.rect(1,0,0)
                return
            z=rs[i]
            self.branch(z[0]-cur[1]-1,
                lambda:self.branch(z[1]-cur[1],
                    lambda:self.merge(rs,i+1,acc,cur),
                    lambda:self.merge(rs,i+1,acc,(cur[0],z[1]))),
                lambda:self.merge(rs,i+1,partial,z))
        self.o.enter([partial-self.target],next_)
if __name__=='__main__':
    cases=sys.argv[1:] or ['zero','anti','one','oneanti','two']
    for case in cases:Relaxed(case,100,20).run()
