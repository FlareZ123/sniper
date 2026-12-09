#!/usr/bin/env python3
"""Exact threshold CNF for bitonic burning on arbitrary binary words of mass H^2."""
import argparse
from functools import lru_cache

class CNF:
    def __init__(self,H,S=None):
        self.H=H; self.S=H*H if S is None else S; self.nvar=1; self.clauses=[[1]]; self.T=1; self.F=-1
        self.missing={i:self.var() for i in range(1,self.S)}
        for i in range(1,self.S-1): self.add(-self.missing[i],-self.missing[i+1])
    def var(self):
        self.nvar+=1; return self.nvar
    def add(self,*lits):
        L=set(lits)
        if self.T in L or any(-v in L for v in L):return
        L.discard(self.F);self.clauses.append(sorted(L,key=abs))
    def boundF(self,r,a):
        if a>=self.S:return self.S,self.S
        # All first uncovered cells covered, even if a is a missing cut.
        return min(self.S,max(a+1,a+2*r-1)),min(self.S,a+2*r+3)
    def boundK(self,i,a):
        if a>=self.S or i==self.H:return min(a,self.S),min(a,self.S)
        D=self.H*self.H-i*i; k=self.H-i
        return min(self.S,a+max(k,D-2*k)),min(self.S,a+D+2*k)
    @lru_cache(None)
    def f(self,r,a,b):
        lo,hi=self.boundF(r,a)
        if b<=lo:return self.T
        if b>hi:return self.F
        return self.fvars(r,a)[b]
    @lru_cache(None)
    def fvars(self,r,a):
        lo,hi=self.boundF(r,a)
        v={b:self.var() for b in range(lo+1,hi+1)}
        # Enumerate adaptive decision tree, querying only the bits actually needed.
        def go(known):
            def d(k):
                if k not in self.missing:return 0
                if k in known:return known[k]
                # Adjacent missing coordinates are impossible; use this for fewer branches.
                if known.get(k-1,0) or known.get(k+1,0):return 0
                raise KeyError(k)
            try:
                p=a-d(a)
                A=p+1+d(p+1)+r
                B=A-d(A)
                C=B-d(B-1)+r
                z=min(self.S,C+d(C))
            except KeyError as e:
                k=e.args[0]
                for bit in (0,1):go({**known,k:bit})
                return
            if not lo<=z<=hi:raise AssertionError((r,a,z,lo,hi,known))
            neg=[-self.missing[k] if bit else self.missing[k] for k,bit in known.items()]
            for b,x in v.items():self.add(*neg, x if z>=b else -x)
        go({})
        return v
    @lru_cache(None)
    def x(self,i,a,b):
        lo,hi=self.boundK(i,a)
        if b<=lo:return self.T
        if b>hi:return self.F
        assert i<self.H and a<self.S
        x=self.var()
        # Smallest slot at left: K_i(a) >= K_(i+1)(F_i(a)).
        l,u=self.boundF(i,a)
        for z in range(l,u+1):
            self.add(-self.f(i,a,z),-self.x(i+1,z,b),x)
        # Smallest slot at right: K_i(a) >= F_i(K_(i+1)(a)).
        l,u=self.boundK(i+1,a)
        # A threshold z cannot help below b-maximum advance. Above the first
        # guaranteed-reaching z, that first threshold suffices by monotonicity.
        for z in range(max(l,b-2*i-3),min(u,max(l,b-2*i+1))+1):
            self.add(-self.x(i+1,a,z),-self.f(i,z,b),x)
        # r=0 has tighter min-advance than generic; unnecessary extra thresholds harmless.
        return x
    def build(self): self.add(-self.x(0,0,self.S))
    def save(self,path):
        with open(path,'w') as f:
            print('p cnf',self.nvar,len(self.clauses),file=f)
            for c in self.clauses:print(*c,0,file=f)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('H',type=int);p.add_argument('path');p.add_argument('--mass',type=int);a=p.parse_args()
    c=CNF(a.H,a.mass);c.build();c.save(a.path);print(f'H={a.H} variables={c.nvar} clauses={len(c.clauses)} threshold_states={c.x.cache_info()} greedy_states={c.fvars.cache_info()}')
