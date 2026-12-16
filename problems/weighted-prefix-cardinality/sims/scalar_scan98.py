#!/usr/bin/env python3
from joint_opt98 import *
from fractions import Fraction
from math import ceil
from functools import lru_cache
import sys,time

def scan(K):
    nmin={}
    for k in range(1,K+1):
        cap=tuple(comb(k,j) for j in range(k))+(0,)
        nmin[k]={w:sum(x) for w in range(mass(cap)+1) if (x:=min_select(cap,w)) is not None}
    cnt=0;bad=[];abort=0;nodes=0
    start=time.monotonic()
    def visit(k,R,pureb,weights,n,ordinary,occupied):
        nonlocal cnt,abort,nodes
        if k>K:
            if occupied<3:return
            cnt+=1
            ans=solve(weights,budget=n+1,node_limit=300000)
            nodes+=ans.nodes
            if not ans.exhausted:
                abort+=1
            elif ans.cost is None:
                ans=solve(weights,node_limit=300000)
                if ans.exhausted:
                    bad.append((weights,n,ans.cost))
                else:
                    abort+=1
            if cnt%20000==0:print('at',cnt,'bad',len(bad),'aborted',abort,'secs',time.monotonic()-start,file=sys.stderr,flush=True)
            return
        lower=(2**(2*k+1)+3**(k+1)-1)//3**(k+1)
        for w,m in nmin[k].items():
            if pureb and w%2:continue
            R2=3*R-w
            if R2<lower:continue
            o=ordinary+m*2**(K-k)
            if o>=2**K:continue # actual UD + long marker: strict ordinary Kraft
            visit(k+1,R2,pureb or bool(w%2),weights+(w,),n+m,o,occupied+(w>0))
    visit(1,1,False,(),0,0,0)
    print('K',K,'profiles',cnt,'bad',len(bad),'abort',abort,'nodes',nodes,'secs',time.monotonic()-start,file=sys.stderr)
    for W,n,opt in bad:print(*W,n,-1 if opt is None else opt)
if __name__=='__main__':scan(int(sys.argv[1]))
