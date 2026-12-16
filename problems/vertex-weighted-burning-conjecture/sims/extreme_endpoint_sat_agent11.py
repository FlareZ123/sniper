#!/usr/bin/env python3
import argparse
from bitonic_sat_agent11 import CNF as Base
from functools import lru_cache

class CNF(Base):
    @lru_cache(None)
    def bnd(self,l,h,a):
        if a>=self.S or l>h:return min(a,self.S),min(a,self.S)
        D=(h+1)**2-l*l;k=h-l+1
        return min(self.S,a+max(k,D-2*k)),min(self.S,a+D+2*k)
    @lru_cache(None)
    def x2(self,l,h,a,b):
        lo,hi=self.bnd(l,h,a)
        if b<=lo:return self.T
        if b>hi:return self.F
        assert l<=h and a<self.S
        x=self.var()
        for r,l2,h2 in [(l,l+1,h),(h,l,h-1)] if l<h else [(l,l+1,h)]:
            lo,hi=self.boundF(r,a)
            for z in range(lo,hi+1):
                self.add(-self.f(r,a,z),-self.x2(l2,h2,z,b),x)
            lo,hi=self.bnd(l2,h2,a)
            for z in range(max(lo,b-2*r-3),min(hi,max(lo,b-2*r+1))+1):
                self.add(-self.x2(l2,h2,a,z),-self.f(r,z,b),x)
        return x
    def build(self,l=0):self.add(-self.x2(l,self.H-1,0,self.S))
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('H',type=int);p.add_argument('path');p.add_argument('--mass',type=int);p.add_argument('--min-radius',type=int,default=0);a=p.parse_args();c=CNF(a.H,a.mass or a.H*a.H-a.min_radius*a.min_radius);c.build(a.min_radius);c.save(a.path);print(f'H={a.H} variables={c.nvar} clauses={len(c.clauses)} threshold_states={c.x2.cache_info()} greedy_states={c.fvars.cache_info()}')
