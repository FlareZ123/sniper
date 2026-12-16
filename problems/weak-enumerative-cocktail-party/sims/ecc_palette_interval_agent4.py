#!/usr/bin/env python3
"""Exact bounded-palette ECC certificate using sorted-deficit interval boxes."""
from functools import lru_cache
from math import comb, factorial as f
from fractions import Fraction as Q
import argparse, time

@lru_cache(None)
def P(m,k):
    if k<m:return 0
    return sum(comb(m,j)*f(k)//f(k-m-j) for j in range(min(m,k-m)+1))

# P expression above divides after multiplication; exact because factorial ratio integral.
Dsmall=(1,1,2,7,82,1640,49184,2083831)

def D(r):return Dsmall[r] if r<8 else r**r

def first(m,k,d,h):
    X,Y=P(m-1,k-1),P(m-1,k-2)
    return (k-d)*X*Q(k,k-1)**h+(k*k-k+d)*Y*Q(k,k-2)**(h-1)>=P(m,k)

def ratio(m,k):
    X,Y=P(m-1,k-1),P(m-1,k-2)
    return (k-2)*X<=(k-2+2*(m-1)*k)*Y

def lower(m,k,lo,hi):
    """Integer lower bound common to all nondecreasing profiles in the box."""
    a=k-m; target=P(m,k); total=0
    for j in range(min(m,a+hi[-1])+1):
        p=min(j,a); r=j-p
        # H=all residual split deficits >=r; L=some below r.
        H=[0]*(j+1); L=[0]*(j+1);H[0]=1
        for i in range(1,m+1):
            HH=[0]*(j+1); LL=[0]*(j+1)
            for s in range(max(0,i-1-(m-j)),min(i-1,j)+1):
                x,y=H[s],L[s]
                if not(x or y):continue
                if i-1-s<m-j:
                    w=max(0,a+j+i-s-hi[i-1]);HH[s]+=w*x;LL[s]+=w*y
                if s<j:
                    d=lo[i-1]
                    if s<p:
                        u=a+j-2*s; w=u*(u-1)+d
                        HH[s+1]+=w*x;LL[s+1]+=w*y
                    elif d>=s-p+1:
                        w=max(r,d)
                        if d>=r: HH[s+1]+=w*x;LL[s+1]+=w*y
                        else: LL[s+1]+=w*(x+y)
            H,L=HH,LL
        if r:
            den=r**r; total+=(D(r)*H[j]+f(r)*L[j]+den-1)//den
        else:total+=H[j]+L[j]
        if total>=target:return total
    return total

def cover(m,k,d,s):
    target=P(m,k); nodes=0;covered=0;leaves=0; minratio=Q(1000)
    def visit(groups):
        nonlocal nodes,covered,leaves,minratio
        nodes+=1
        lo=[];hi=[];count=1
        for n,b,c in groups:
            lo.extend([b]*n);hi.extend([c]*n);count*=comb(n+c-b,n)
        z=lower(m,k,lo,hi)
        if z>=target:
            covered+=count;leaves+=1;minratio=min(minratio,Q(z,target));return True
        choices=[(n*(c-b),i) for i,(n,b,c) in enumerate(groups) if n and b<c]
        if not choices:
            print('FAILED PROFILE',m,k,lo,'ratio',float(Q(z,target)),flush=True);return False
        _,i=max(choices);n,b,c=groups[i];mid=(b+c)//2
        for t in range(n+1):
            gg=groups[:i]+([(t,b,mid)] if t else [])+([(n-t,mid+1,c)] if n-t else [])+groups[i+1:]
            if not visit(gg):return False
        return True
    ok=visit([(m,d,s)])
    if ok:assert covered==comb(m+s-d,m)
    return ok,nodes,covered,leaves,minratio

def run(q, start=1):
    starttime=time.monotonic()
    for s in range(start,q+1):
        total=bad=nodes=profiles=leaves=0;worst=Q(1000);maxm=0;maxn=0
        for k in range(3,2*s*(s-1)+1):
            h=(k+s-1)//s
            for m in range(2,k):
                if h>2*m*s//(k+s):continue
                if ratio(m,k):continue
                total+=1
                ds=[d for d in range(1,min(k,s)+1) if not first(m,k,d,h)]
                if not ds:continue
                assert ds==list(range(ds[0],min(k,s)+1))
                bad+=1
                ok,n,pr,l,mr=cover(m,k,ds[0],min(k,s));nodes+=n;profiles+=pr;leaves+=l;worst=min(worst,mr);maxm=max(maxm,m);maxn=max(maxn,n)
                if not ok: print('FAILED PARAM',s,m,k,h,ds,n,pr,flush=True);return False
        print('s',s,'ratio_fail_params',total,'profile_params',bad,'nodes',nodes,'profiles',profiles,'boxes',leaves,'min_ratio',str(worst),'max_m',maxm,'max_nodes',maxn,'seconds',round(time.monotonic()-starttime,2),flush=True)
    return True

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('q',type=int);ap.add_argument('--start',type=int,default=1);args=ap.parse_args();assert run(args.q,args.start)
