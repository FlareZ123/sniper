#!/usr/bin/env python3
"""Exact homogeneous signed-corner matching for the one-notch rep-4 theorem.
No external solver. Echelon arithmetic uses arbitrary precision integers.
"""
from itertools import product, combinations
from functools import lru_cache
from math import gcd
import sys,time

# Vectors are homogeneous linear forms. Translation variables first, then a,b,c,d.
def plus(x,y):return tuple(a+b for a,b in zip(x,y))
def minus(x,y):return tuple(a-b for a,b in zip(x,y))
def mul(n,x):return tuple(n*a for a in x)
def norm(v):
    g=0
    for a in v:g=gcd(g,a)
    if not g:return v
    if next(a for a in v if a)!=abs(next(a for a in v if a)):g=-g
    return tuple(a//g for a in v)
def pivot(v):return next(i for i,a in enumerate(v) if a)
def reduce(v,E):
    for r in E:
        i=pivot(r)
        if v[i]:v=norm(minus(mul(r[i],v),mul(v[i],r)))
    return norm(v)
def add(E,v):
    v=reduce(v,E)
    if not any(v):return E
    i=pivot(v)
    rows=[norm(minus(mul(v[i],r),mul(r[i],v))) if r[i] else r for r in E]
    rows.append(v);rows.sort(key=pivot)
    return tuple(rows)

def equals(E,u,v):return not any(reduce(minus(u,v),E))

# Positive feasibility of four dimensions in a rational kernel.
# Intersect with simplex sum=1. Extreme rays have a support whose restricted
# kernel is one-dimensional; enumerate those supports and union their positive coordinates.
@lru_cache(maxsize=250000)
def positive_dim(E):
    if not E:return True
    for r in E:
        if all(x>=0 for x in r) or all(x<=0 for x in r):return False
    covered=0
    for k in range(1,5):
        for ix in combinations(range(4),k):
            mask=sum(1<<j for j in ix)
            if covered&mask==mask:continue
            B=()
            for r in E:B=add(B,tuple(r[j] for j in ix))
            if len(B)!=k-1:continue
            pp={pivot(r) for r in B};free=next(j for j in range(k) if j not in pp)
            # In reduced echelon form all other pivot coordinates are zero in each row.
            if all(r[free]<0 for r in B):
                covered|=mask
                if covered==15:return True
    return False

@lru_cache(maxsize=500000)
def dimrows(E):return tuple(r[-4:] for r in E if not any(r[:-4]))

def basis(n,i):return tuple(int(i==j) for j in range(n))

def setup(n):
    z=(0,)*n; a,b,c,d=(basis(n,n-4+i) for i in range(4))
    w=plus(a,c);h=plus(b,d)
    families=[(minus(a,c),minus(b,d))]
    for j in range(4):
        other=[basis(n,n-4+i) for i in range(4) if i!=j]
        families.append((minus(other[0],other[1]),minus(other[1],other[2]),minus(basis(n,n-4+j),mul(2,other[0]))))
    return z,a,b,c,d,w,h,tuple(families)

def family(E,F):return any(all(not any(reduce(r,E)) for r in f) for f in F)

def local(n,k):
    z,a,b,c,d,w,h,F=setup(n)
    # Signed mixed derivative of indicator. Original notch is NE.
    raw=[(z,z,1),(w,z,-1),(w,b,1),(a,b,-1),(a,h,1),(z,h,-1)]
    ans=[]
    for x,y,s in raw:
        if k&1:x=minus(w,x);s=-s
        if k&2:y=minus(h,y);s=-s
        if k&4:x,y=y,x
        ans.append((x,y,s))
    if k&4:w,h=h,w
    return ans,w,h

def box_corner_exists(n,k,right,top):
    C,w,h=local(n,k);z=(0,)*n
    return any(x==(w if right else z) and y==(h if top else z) for x,y,s in C)

def translate(C,x,y,sgn=1,scale=1):return [(plus(mul(scale,u),x),plus(mul(scale,v),y),sgn*s) for u,v,s in C]

stats={'nodes':0,'fam':0,'infeasible':0,'leaves':0,'no_options':0,'greedy_cancel':0}

def solve(P,N,E,F):
    stats['nodes']+=1
    if family(E,F):stats['fam']+=1;return True
    if not positive_dim(dimrows(E)):stats['infeasible']+=1;return True
    # Cancel pairs whose equality is already forced. Reducing a coordinate difference
    # must preserve the sign/scale; use equality tests rather than reducing coordinates separately.
    P=list(P);N=list(N)
    i=0
    while i<len(P):
        u,v=P[i]
        j=next((j for j,(x,y) in enumerate(N) if equals(E,u,x) and equals(E,v,y)),None)
        if j is not None:
            P.pop(i);N.pop(j);stats['greedy_cancel']+=1
        else:i+=1
    if not P:
        stats['leaves']+=1
        print('UNEXPECTED MATCHING OUTSIDE EXPECTED FAMILIES',E,flush=True)
        return False
    # Choose the corner with the fewest compatible partners (both signs may be used).
    best=None
    for sign in (0,1):
        A,B=(P,N) if sign==0 else (N,P)
        for i,(u,v) in enumerate(A):
            options=[]
            for j,(x,y) in enumerate(B):
                C=add(add(E,minus(u,x)),minus(v,y))
                if family(C,F):stats['fam']+=1;continue
                if not positive_dim(dimrows(C)):stats['infeasible']+=1;continue
                options.append((j,C))
            if not options:stats['no_options']+=1;return True
            if best is None or len(options)<len(best[2]):best=(sign,i,options)
            if len(options)==1:break
        if len(best[2])==1:break
    sign,i,options=best
    for j,C in options:
        if sign==0:PP=P[:i]+P[i+1:];NN=N[:j]+N[j+1:]
        else:PP=P[:j]+P[j+1:];NN=N[:i]+N[i+1:]
        if not solve(PP,NN,C,F):return False
    return True

def run_case(ks,same):
    n=8 if same else 6
    z,a,b,c,d,w,h,F=setup(n)
    target=translate(local(n,0)[0],z,z,-1,2)
    E=()
    if same:
        # T0 spans target left side: rotated height w=2h, and contains both LL and UL.
        E=add(E,minus(w,mul(2,h)))
        offsets=[(z,z),(minus(mul(2,w),local(n,ks[1])[1]),z),(basis(n,0),basis(n,1)),(basis(n,2),basis(n,3))]
    else:
        offsets=[(z,z),(minus(mul(2,w),local(n,ks[1])[1]),z),(z,minus(mul(2,h),local(n,ks[2])[2])),(basis(n,0),basis(n,1))]
    C=target[:]
    for k,(x,y) in zip(ks,offsets):C+=translate(local(n,k)[0],x,y)
    P=[(x,y) for x,y,s in C if s==1];N=[(x,y) for x,y,s in C if s==-1]
    assert len(P)==len(N)==15
    return solve(P,N,E,F)

def main():
    start=time.monotonic();cases=[]
    for same in (False,True):
        n=8 if same else 6
        for k0 in range(8):
            if not box_corner_exists(n,k0,0,0):continue
            if same and (not k0&4 or not box_corner_exists(n,k0,0,1)):continue
            for k1 in range(8):
                if not box_corner_exists(n,k1,1,0):continue
                for k2 in range(8):
                    if not same and not box_corner_exists(n,k2,0,1):continue
                    for k3 in range(8):
                        if same and k2>k3:continue
                        cases.append(((k0,k1,k2,k3),same))
    # Allow split execution, or default to all cases.
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 0;hi=int(sys.argv[2]) if len(sys.argv)>2 else len(cases)
    for j,(ks,same) in enumerate(cases):
        if not lo<=j<hi:continue
        if not run_case(ks,same):raise SystemExit(f'FAIL at case {j} {ks} {same}')
        if j%20==0:print(j,ks,same,stats,'time',round(time.monotonic()-start,2),flush=True)
    print('PASS',lo,hi,'of',len(cases),stats,'time',round(time.monotonic()-start,2),flush=True)
if __name__=='__main__':main()
