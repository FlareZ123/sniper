#!/usr/bin/env python3
"""Beyond A125: enumerate only the terminal residual for m>L.

The analytic virtual-strip theorem covers every head with w<=m or Q>L.
For m<=L, use the literal short-head Boolean cut. Any UNKNOWN is retained
and causes a nonzero exit; no solver result is promoted into an analytic theorem.
"""
from collections import Counter
import argparse, time
from bayonet_window125 import tilings, slot_options
from bayonet_cut125 import window, short
from bayonet_virtual139 import first_radix

def residual_long(L,ms,minm=None,maxm=None):
    stats=Counter();unresolved=[]
    for m in range(max(L+1,minm or L+1),min(2*L-1,maxm or 2*L-1)+1):
        for A,B in tilings(m):
            W,w,_,_,_=first_radix(A,B,m,L)
            if w<=m or (m//W)*W>L:
                stats['analytic']+=1
                continue
            stats['terminal']+=1
            base=[(a,b) for a in A for b in B if a+b<m]
            T={a+b:(a,b) for a in A for b in B}
            assert len(T)==len(A)*len(B) and len(base)==m
            ans=slot_options(A,B,m,L,T,range(m,m+L+1),base)
            if ans is None:
                stats['jump_lt3']+=1
                continue
            g,o,_=ans
            if sum(bool(d) for s,d in o.values())<3:
                stats['double_lt3']+=1
                continue
            for t in range(3):
                result=window(g,o,m,L,t,L+4,ms)
                stats[result]+=1
                if result!='unsat':
                    unresolved.append((m,A,B,t,result))
                    print('UNRESOLVED',L,unresolved[-1],flush=True)
        print('TERMINAL PROGRESS',L,m,dict(stats),flush=True)
    return stats,unresolved

def short_new(L,ms,minm=None,maxm=None):
    stats=Counter();unresolved=[]
    for m in range(max(1,25-L,minm or 1),min(L,maxm or L)+1):
        for A,B in tilings(m):
            for t in range(3):
                result=short(m,L,A,B,t,ms)
                stats[result]+=1
                if result!='unsat':
                    unresolved.append((m,A,B,t,result))
                    print('UNRESOLVED SHORT',L,unresolved[-1],flush=True)
        print('SHORT PROGRESS',L,m,dict(stats),flush=True)
    return stats,unresolved

def main():
    p=argparse.ArgumentParser()
    p.add_argument('gaps',type=int,nargs='+')
    p.add_argument('--mode',choices=('short','terminal'),required=True)
    p.add_argument('--timeout',type=int,default=30000)
    p.add_argument('--minm',type=int);p.add_argument('--maxm',type=int)
    a=p.parse_args()
    failures=[]
    for L in a.gaps:
        tic=time.monotonic()
        stats,unresolved=(short_new if a.mode=='short' else residual_long)(
            L,a.timeout,a.minm,a.maxm)
        print('RESULT',L,a.mode,dict(stats),'unresolved',len(unresolved),'seconds',round(time.monotonic()-tic,2),flush=True)
        failures.extend(unresolved)
    if failures:raise SystemExit(1)
if __name__=='__main__':main()
