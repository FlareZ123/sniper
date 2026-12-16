#!/usr/bin/env python3
"""Exact scalar verifier for two signed block-cycle logs; no floating-point decisions."""
from fractions import Fraction as F
import sys

def parse(path,sgn,t,lam,threshold=24):
    ds=[dict(q.split('=') for q in l.split()) for l in open(path) if l.strip()]
    h=0;P=1;cycles=[];bounds={};sigscale=10**9;anchor=None;last=None
    for i,r in enumerate(ds):
        assert int(r['h'])==h and int(r['m'])==t+h and int(r['scale'])==P
        assert int(r['min'])<=int(r['max']) and sgn*int(r['min'])>0 and sgn*int(r['max'])>0
        b=int(r['b']);d=int(r['div']);assert b>=1 and d>=1
        if h%t==0:
            if last:
                h0,P0=last;assert h-h0==t
                rr=F(P,int(P0))*F(int(r['ratio_num']),int(r['ratio_den']))
                if rr>=lam**t if sgn>0 else rr<=lam**t:anchor=h0;cycles.append((h0,h,rr))
            last=(h,P)
        else:assert int(r['cert'])==0
        for key,j in [('dot0',0),('dot1',1),*((f'part{r}',r) for r in range(1,b))]:
            if r.get(key,'NA')!='NA':
                z=F(sgn*int(r[key])*P,sigscale);assert z>0
                m=t+h+j
                bounds.setdefault(m,[]).append((h,z))
        if i+1<len(ds):P*=d;h+=b
    assert cycles and anchor is not None
    a,ha,rat=cycles[-1];assert ha<=h
    # Finite direct bounds; every residue at the anchor cycle has an explicit
    # signed dot propagated from the anchor via nonnegative robust operations.
    f=max if sgn>0 else min
    direct={m:f(z for _,z in zz) for m,zz in bounds.items()}
    reps={}
    for m,zz in bounds.items():
        for h,z in zz:
            if a<=h<a+t and t+a<=m<t+a+t:
                key=m%t
                if key not in reps:reps[key]=(m,z)
                else:
                    assert reps[key][0]==m
                    reps[key]=(m,f(z,reps[key][1]))
    assert len(reps)==t, (path,sorted(reps),a)
    def bound(m):
        candidates=[]
        if m in direct:candidates.append(direct[m])
        k,z=reps[m%t]
        if m>=k:candidates.append(z*lam**(m-k))
        assert candidates,(path,m,k)
        return f(candidates)
    return bound, max(direct)+1, (a,ha,rat), reps

def main():
    n,num,den,t,s=map(int,sys.argv[1:6]);lam=F(num,den);threshold=2*s+2 # A34 covers m<=2s+1 for adjacent t=s-1; actual first missing m=2s+2
    assert s==t+1
    lo,L,c1,r1=parse(sys.argv[6],1,t,lam,threshold)
    hi,U,c2,r2=parse(sys.argv[7],-1,s,lam,threshold)
    from math import lcm
    end=max(L,U)+lcm(t,s)-1
    ratios=[(lo(m)/hi(m),m) for m in range(threshold,end+1)]
    z,m=min(ratios);assert z>1,(m,z,float(z));print(f'n={n} lambda={lam} cycles={c1[:2]}/{c2[:2]} exact factors={c1[2]}/{c2[2]}')
    print(f'all {end-threshold+1} comparisons m={threshold}..{end} strict; minimum ratio at m={m}: {z}; approximate {float(z):.10f}')
    print('PASS: all lengths by signed cycle and residue coverage')
if __name__=='__main__':main()
