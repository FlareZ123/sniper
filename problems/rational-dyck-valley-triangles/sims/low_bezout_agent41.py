#!/usr/bin/env python3
"""Exact low-row Bezout certificates; no universal discriminant expansion."""
from dyck_length_agent41 import values,diff_axis,fac
from math import comb,lcm,gcd,prod
from fractions import Fraction as F
from functools import lru_cache,reduce
from itertools import product
import argparse,subprocess,time,os,json
from pathlib import Path

@lru_cache(None)
def bpoly(j):
    p=[F(1)]
    for k in range(j):
        q=[F(0)]*(len(p)+1)
        for i,v in enumerate(p):q[i]-=k*v;q[i+1]+=v
        p=q
    return [v/fac(j) for v in p]

def coeff_polys(m,af,nf,A0,N0,C0):
    V,dims=values(m,af,nf,A0,N0,C0)
    Ps=[]
    for h,v in enumerate(V):
        for axis,L in enumerate(dims):v=diff_axis(v,axis,L)
        P={}
        for (i,j,k),val in v.items():
            if not val:continue
            assert i+j<=h and k<=h
            for u,x in enumerate(bpoly(i)):
                for w,y in enumerate(bpoly(j)):
                    for t,z in enumerate(bpoly(k)):
                        if x*y*z:P[u,w,t]=P.get((u,w,t),F(0))+val*x*y*z
        Ps.append({k:v for k,v in P.items() if v})
    L=lcm(*(x.denominator for P in Ps for x in P.values()))
    Ps=[{k:int(v*L) for k,v in P.items()} for P in Ps]
    G=reduce(gcd,(v for P in Ps for v in P.values()))
    Ps=[{k:v//G for k,v in P.items()} for P in Ps]
    return Ps

def certify(m,af,nf,A0,N0,C0):
    P=coeff_polys(m,af,nf,A0,N0,C0);d=m-2
    assert len(P)==d+1
    assert P[0].get((0,0,0),0)>0 and all(v>=0 for v in P[0].values())
    if not P[-1].get((0,0,0),0)>0 or not all(v>=0 for v in P[-1].values()):
        print('LEADING FAIL',m,af,nf,C0,flush=True);return False,{}
    # Each Bezout entry i,j has coefficient weighted degree i+j+2,
    # where c_h has weight h. A leading s-minor has weight s(s+1).
    # Individual variable degrees <=h, so cap d(d+1) for each active axis.
    axes=[i for i in range(3) if any(k[i] for p in P for k in p)]
    caps=[d*(d+1)]*len(axes);st=[];s=1
    for cap in caps:st.append(s);s*=cap+1
    # l1 coefficient norm upper bound on every entry, then determinant.
    norms=[sum(abs(v) for v in p.values()) for p in P]
    B=[[0]*d for _ in range(d)]
    for k in range(1,d+1):
        for l in range(k):
            w=(l+1)*norms[k]*norms[l+1]+((k+1)*norms[l]*norms[k+1] if k<d else 0)
            for j in range(k-l):B[k-1-j][l+j]+=w
    M=max(fac(s)*prod(max(B[i][:s]) for i in range(s)) for s in range(1,d+1))
    bits=(M.bit_length()+9)//8*8
    assert (1<<(bits-1))>M
    lines=[f'{d} {len(axes)} {bits}', ' '.join(map(str,caps))]
    for p in P:
        lines.append(str(len(p)))
        for k,v in p.items():lines.append(f'{sum(k[i]*r for i,r in zip(axes,st))} {v}')
    exe=Path(__file__).with_name('bezout_gmp')
    start=time.monotonic()
    r=subprocess.run([str(exe)],input='\n'.join(lines)+'\n',text=True,capture_output=True,check=True)
    print(r.stdout,end='',flush=True)
    return r.stdout.rstrip().endswith('PASS'),dict(axes=axes,bits=bits,degree=d,sec=round(time.monotonic()-start,3))

def main():
    p=argparse.ArgumentParser();p.add_argument('m',type=int);p.add_argument('--a',type=int);p.add_argument('--n',type=int);p.add_argument('--all',action='store_true');p.add_argument('--A0',type=int);p.add_argument('--N0',type=int);p.add_argument('--C0',type=int,default=1);p.add_argument('--only',type=int);args=p.parse_args();m=args.m
    A0=args.A0 or m;N0=args.N0 or m
    aa=[args.a or None] if not args.all else [None]+list(range(2,A0))
    nn=[args.n or None] if not args.all else [None]+list(range(2,N0))
    cnt=0;passed=0
    for a,n in product(aa,nn):
        if a and n and a*n<=m:continue
        C0=args.C0
        if a and n:C0=max(C0,(m-2*(a*n-m)+n-1)//n)
        cnt+=1
        if args.only and cnt!=args.only:continue
        print('CASE',m,a,n,A0,N0,C0,flush=True)
        ok,stats=certify(m,a,n,A0,N0,C0);print('RESULT',ok,dict(m=m,a=a,n=n,A0=A0,N0=N0,C0=C0,**stats),flush=True)
        if ok:passed+=1
    print('PASS',passed,'of',cnt,flush=True)
if __name__=='__main__':main()
