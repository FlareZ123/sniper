#!/usr/bin/env python3
"""Exact rational necessary pure-A coatom feasibility for large-gap residuals."""
from first_digit_compat14 import PROFILES, options, cube_witness
from itertools import product
from math import gcd
from functools import reduce

# Inequality row c[0] x0 + ... <= c[-1]. Integer Fourier-Motzkin.
def normalize(row):
    g=reduce(gcd,(abs(x) for x in row),0)
    return tuple(x//g for x in row) if g else tuple(row)

def feasible(rows, n):
    rows=set(normalize(r) for r in rows)
    for _ in range(n):
        if any(not any(r[:-1]) and r[-1]<0 for r in rows): return False
        rows={r for r in rows if any(r[:-1])}
        if not rows: return True
        nvar=len(next(iter(rows)))-1
        j=min(range(nvar),key=lambda j:sum(r[j]>0 for r in rows)*sum(r[j]<0 for r in rows))
        pos=[r for r in rows if r[j]>0]; neg=[r for r in rows if r[j]<0]
        new={r[:j]+r[j+1:] for r in rows if r[j]==0}
        for p in pos:
            for m in neg:
                c=tuple((-m[j])*a+p[j]*b for a,b in zip(p,m))
                assert c[j]==0
                new.add(normalize(c[:j]+c[j+1:]))
        rows=new
    return not any(r[-1]<0 for r in rows)

def pure_possible(p,Delta,Gamma,states,digits):
    S=len(states); n=S+1; rows=[]
    def interval(c,lo,hi):
        rows.append(tuple(c)+(hi,)); rows.append(tuple(-x for x in c)+(-lo,))
    def val_range(z):
        if z==(1,1): return None
        if 1 in z: return Delta,Delta
        if z==(2,2): return Gamma,Gamma
        if z==(0,2): return min(0,Gamma),max(0,Gamma)
        if z==(0,0): return 0,0
        raise AssertionError(z)
    for i,a in enumerate((*digits,0)):
        c=[0]*n;c[i]=1
        interval(c,max(-16,a-16),min(16,a+16))
    c=[0]*n
    for i,z in enumerate(states,1):
        c[i-1]+=p**i;c[i]-=p**i
        r=val_range(z)
        if r is None: return False
        interval(c,*r)
    # Tail after S has the same unordered pair, and if A occurs on only one
    # sheet then its owner entry remains A. Weighted radial tail identity.
    c[-1]+=p**(S+1)
    interval(c,*val_range(states[-1]))
    return feasible(rows,n)

if __name__=='__main__':
    for r,X,T,mu,q in PROFILES:
        a=options(3,r,X,T); b=options(r,3,X,T)
        m=3*r*mu; aq=[m]+([2*m] if 2*m<=32 else [])
        out=[]
        for d3,dr,dq in product(sorted(a),sorted(b),aq):
            if cube_witness((d3,dr,dq)) is None: continue
            for sa,da in a[d3]:
                for sb,db in b[dr]:
                    # at least one Z is not private on both sheets; test
                    # whether either can have A on only one sheet
                    pa=pure_possible(3,3*r*X,3*r*T,sa,da)
                    pb=pure_possible(r,3*r*X,3*r*T,sb,db)
                    if pa or pb: out.append((d3,dr,dq,pa,pb,sa,sb))
        print((r,X,T),'surviving combinations',len(out))
        for x in out:print(' ',x)
