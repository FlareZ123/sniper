#!/usr/bin/env python3
"""Finite pattern diagnostics for the sparse random nonbacktracking proof.

Enumerates canonical equality patterns of pairs of directed nonbacktracking
walks, with distinguished start and end vertices. Not a proof by enumeration.
Optional numerical diagnostics compare the electrical upper norm V and triangle
approximation; the manuscript proves the probability limit analytically.
"""
import argparse
from itertools import product


def walks(prefix, end, length, next_label):
    """Restricted-growth canonical new labels, fixed existing endpoints."""
    if len(prefix)==length:
        if end!=prefix[-1] and (len(prefix)<2 or end!=prefix[-2]):
            yield prefix+(end,),next_label
        return
    for w in range(next_label+1):
        if w==prefix[-1] or (len(prefix)>=2 and w==prefix[-2]):continue
        yield from walks(prefix+(w,),end,length,next_label+(w==next_label))


def edges(path):
    return {tuple(sorted(e)) for e in zip(path,path[1:])}


def audit(j):
    simple=nonsimple=closed=0
    for a,nxt in walks((0,),1,j,2):
        ea=edges(a); sa=len(set(a))==j+1
        for b,_ in walks((0,),1,j,nxt):
            sb=len(set(b))==j+1; eb=edges(b)
            if sa and sb and a!=b and ea&eb:
                r=len(ea&eb); s=len((set(a)&set(b))-{0,1})
                assert s>=r,(a,b,s,r)
                simple+=1
            if not sa and not sb:
                e=len(ea|eb|{(0,1)}); v=len(set(a)|set(b)); rank=e-v+1
                assert rank>=1
                if rank==1:assert e<=j,(a,b,e,v)
                if rank==2:assert e<=2*j,(a,b,e,v)
                nonsimple+=1
    for a,nxt in walks((0,),0,j,1):
        ea=edges(a)
        for b,_ in walks((0,),0,j,nxt):
            e=len(ea|edges(b)); v=len(set(a)|set(b)); rank=e-v+1
            assert rank>=1
            if rank==1:assert e<=j,(a,b,e,v)
            closed+=1
    print('length',j,'simple overlap',simple,'nonsimple pairs',nonsimple,'closed pairs',closed,'PASS',flush=True)


def covariance_audit():
    # Two terms of the squared triangle fluctuation: each uses two paths
    # of length two and optionally the closing centered edge. Enumerate
    # canonical equality patterns with endpoints distinct in each term.
    def patterns(prefix,next_label,total):
        if len(prefix)==total:
            yield prefix
            return
        for w in range(next_label+1):
            yield from patterns(prefix+(w,),next_label+(w==next_label),total)
    def monomial(a,b,c,d,closing):
        if a==b or c in (a,b) or d in (a,b):return None
        ee=[tuple(sorted(x)) for x in [(a,c),(c,b),(a,d),(d,b)]]
        if closing:ee.append(tuple(sorted((a,b))))
        return ee
    from collections import Counter
    counts=[0,0,0]
    for pat in patterns((0,),1,8):
        for ca,cb in product((False,True),repeat=2):
            x=monomial(*pat[:4],ca);y=monomial(*pat[4:],cb)
            if x is None or y is None or not set(x)&set(y):continue
            mult=Counter(x+y)
            if min(mult.values())<2:continue
            e=len(mult);v=len(set(pat));typ=ca+cb
            if typ==0:assert e<=4 and v<=e+1
            elif typ==1:assert e<=4 and v<=e
            else:assert e<=5 and v<=e
            counts[typ]+=1
    print('triangle covariance patterns (4+4,4+5,5+5):',*counts,'PASS')


def random_diagnostic():
    import numpy as np
    rng=np.random.default_rng(20261210)
    for n in (128,256,512,1024,2048):
        p=n**(-.45);d0=n*p;vals=[];tri=[];centered=[]
        for _ in range(4):
            A=np.triu((rng.random((n,n))<p).astype(float),1);A+=A.T
            d=A.sum(1);N=d.sum();h=np.sqrt(d);P0=np.outer(h,h)/N
            assert d.min()>=3
            c=A/(1-1/d[:,None]-1/d[None,:]);K=(np.diag(c.sum(1))-c)/np.sqrt(d[:,None]*d[None,:]);X=np.linalg.inv(K+P0)-P0;F=X/np.sqrt(d[:,None]*d[None,:]);curr=c*(np.diag(F)[:,None]-F);curr-=A*curr.sum(1)[:,None]/d[:,None]
            q=c*(A@np.diag(1/(d-1))@A)/(d[:,None]*d[None,:]);q-=A*q.sum(1)[:,None]/d[:,None]
            W=A-p*(np.ones((n,n))-np.eye(n));Q=A*(W@W);Q-=A*Q.sum(1)[:,None]/d[:,None]
            vals.append(d0**3*np.sum(curr**2)/(1-p)**2);tri.append(d0**3*np.sum(q**2)/(1-p)**2);centered.append(np.sum(Q**2)/(d0**3*(1-p)**2))
        print('n',n,'p',round(p,6),'scaled V, weighted triangle, centered quadratic:',*(round(np.mean(x),6) for x in (vals,tri,centered)),flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-length',type=int,default=5);ap.add_argument('--random',action='store_true');args=ap.parse_args()
    for j in range(2,args.max_length+1):audit(j)
    covariance_audit()
    if args.random:random_diagnostic()
