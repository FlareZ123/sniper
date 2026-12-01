#!/usr/bin/env python3
"""Exact all-exponent inverse on the TSV emitted by residue join."""
from psi_allprime_ratio_agent20 import allschemas
from psi_canonical_ratio_agent20 import materialize,psi,valuation
from collections import Counter
from math import gcd
import sys,time

def egcd(a,b):
    if b==0:return abs(a),1 if a>=0 else -1,0
    g,x,y=egcd(b,a%b);return g,y,x-(a//b)*y

def nonnegative_linear(ws,t):
    """Return exact nonnegative solution of sum ws_i*x_i=t, or None."""
    if t==0:return [0]*len(ws)
    pos=[i for i,w in enumerate(ws) if w>0];neg=[i for i,w in enumerate(ws) if w<0]
    if not pos and not neg:return None
    if pos and neg:
        g=0;z=[]
        for w in ws:
            G,u,v=egcd(g,w);z=[u*x for x in z]+[v];g=G
        if t%g:return None
        z=[x*(t//g) for x in z]
        for i,x in enumerate(z):
            if x>=0:continue
            j=(neg if ws[i]>0 else pos)[0];gij=gcd(ws[i],ws[j]);di=abs(ws[j])//gij;dj=abs(ws[i])//gij
            n=(-x+di-1)//di;z[i]+=n*di;z[j]+=n*dj
        assert min(z)>=0 and sum(w*x for w,x in zip(ws,z))==t
        return z
    if neg:ws=[-w for w in ws];t=-t
    if t<0:return None
    # Unbounded nonnegative coin equation. Reachability in [0,t] is exact.
    pred={0:None}
    for x in range(t+1):
        if x not in pred:continue
        for i,w in enumerate(ws):
            if w>0 and x+w<=t and x+w not in pred:pred[x+w]=(x,i)
        if t in pred:break
    if t not in pred:return None
    z=[0]*len(ws);x=t
    while x:x,i=pred[x];z[i]+=1
    assert sum(w*v for w,v in zip(ws,z))==t
    return z

def solve_ratio(q,a,b):
    ranks,term,stats=allschemas(q,a,b);found=[];ncyc=0
    for o,(w,blocks,h) in term:
        ws=[cw for _,_,per,cw in blocks if per];ncyc+=bool(ws)
        ts=nonnegative_linear(ws,-w)
        if ts is None:continue
        z=iter(ts);params=[next(z) if per else 0 for _,_,per,_ in blocks]
        found.append(materialize(q,a,b,o,blocks,h,params))
    return found, len(term),ncyc,sum(st[1] for _,_,_,_,st in stats)

def audit(path,lo=0,hi=None):
    c=Counter();seen=set();t0=time.monotonic()
    for i,line in enumerate(open(path)):
        if i<lo:continue
        if hi is not None and i>=hi:break
        p,e,q,a,b,dp,dq,ha,hb=line.strip().split('\t');p,e,q,a,b,dp,dq=map(int,(p,e,q,a,b,dp,dq));ha,hb=tuple(map(int,ha.split(','))),tuple(map(int,hb.split(',')))
        A,B=psi(ha,p),psi(hb,p);g=gcd(A,B)
        assert sum(ha)==sum(hb)==e and (A//g,B//g)==(a,b)
        assert p<q and (a-b)%(q*q*(q-1)*(q-1))==0
        c['lines']+=1
        if (q,a,b) in seen:continue
        seen.add((q,a,b));c['ratios']+=1
        found,term,cyc,calls=solve_ratio(q,a,b);c['terminal']+=term;c['terminal_cycles']+=cyc;c['calls']+=calls
        if found:
            print('COLLISION',p,e,q,a,b,ha,hb,found,flush=True);c['collisions']+=1
        else:c['rejected']+=1
    print('PASS_INVERSE',path,lo,hi,dict(c),'seconds',round(time.monotonic()-t0,2),flush=True)
    return c

if __name__=='__main__':audit(sys.argv[1],int(sys.argv[2]) if len(sys.argv)>2 else 0,int(sys.argv[3]) if len(sys.argv)>3 else None)
