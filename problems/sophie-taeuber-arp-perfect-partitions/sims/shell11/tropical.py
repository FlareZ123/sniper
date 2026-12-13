#!/usr/bin/env python3
"""Ternary recession CSP for axis-polygon length cones.
Positive log exponents represented by B_i; nonnegative by A_i. Area
bounds impose nonparallel sums <=0 and at least one sum >=0 for each pent.
Closure imposes equality of maxima of positive/negative direction terms.
Exact finite SAT solver (no numerical tolerances).
"""
import json,sys,time
from itertools import combinations
from collections import Counter
from topology import DIRECTIONS

def cnf(case):
    n=len(case['keys']); C=[]
    def add(*ls):
        p=q=0
        for l in ls:
            if l>0:p|=1<<(l-1)
            else:q|=1<<(-l-1)
        if p&q:return
        C.append((p,q))
    def A(i):return i+1
    def B(i):return i+1+n
    for i in range(n):add(-B(i),A(i))
    def equiv_or(P,N):
        for p in P:add(-p,*N)
        for q in N:add(-q,*P)
    for t,til in enumerate(case['tiles']):
        for coord in (0,1,2):
            v=lambda d: DIRECTIONS[d][coord] if coord<2 else sum(DIRECTIONS[d])
            pos=[i for i,d in til if v(d)>0]; neg=[i for i,d in til if v(d)<0]
            for f in (A,B):equiv_or([f(i) for i in pos],[f(i) for i in neg])
        if t==0:continue
        for (i,d),(j,e) in combinations(til,2):
            if d%3!=e%3:
                add(-B(i),-A(j));add(-B(j),-A(i))
        all_b=[B(i) for i,d in til]
        for axis in range(3):add(*all_b,*(A(i) for i,d in til if d%3!=axis))
    return list(set(C))

class Solver:
    def __init__(self,C,n):self.C=C;self.all=(1<<n)-1;self.nodes=0
    def solve(self,T=0,F=0):
        self.nodes+=1
        C=self.C
        while True:
            changed=False;short=None;score=1000
            for p,q in C:
                if p&T or q&F:continue
                pp=p&~F;qq=q&~T;avail=pp|qq
                if not avail:return None
                size=avail.bit_count()
                if size==1:
                    if pp:T|=avail
                    else:F|=avail
                    changed=True
                elif size<score:score=size;short=(pp,qq)
            if not changed:break
        if short is None:return (T,F)
        p,q=short
        v=(p or q)&-(p or q)
        if p:
            r=self.solve(T|v,F)
            if r is not None:return r
            return self.solve(T,F|v)
        r=self.solve(T,F|v)
        if r is not None:return r
        return self.solve(T|v,F)

def check(case, first=True):
    n=len(case['keys']);C=cnf(case);sol=Solver(C,2*n);hits=[]
    H=case['tiles'][0]
    for i,d in H:
        for j,e in H:
            if d%3==e%3:continue
            r=sol.solve((1<<(n+i))|(1<<j))
            if r:
                T,F=r; z=[1 if T>>(n+i)&1 else 0 if T>>i&1 else -1 for i in range(n)]
                assert all(p&T or q&F for p,q in C)
                hits.append({'pair':[i,j],'z':z})
                if first:return hits,sol.nodes
    return hits,sol.nodes

if __name__=='__main__':
    cases=json.load(open('cases.json'));start=time.time();r=[];cnt=Counter();nodes=0
    for c in cases:
        h,n=check(c);nodes+=n;cnt[(c['q'],bool(h))]+=1
        if h:r.append({'id':c['id'],**h[0]})
    print(dict(cnt),nodes,time.time()-start)
    json.dump(r,open('hits.json','w'))
