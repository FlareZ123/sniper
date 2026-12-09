#!/usr/bin/env python3
"""Independent exact replay for generalized Kneser finite thresholds.
Strengthens support lower bounds by charging active splits using the largest
symmetry class; all numerical operations are exact. No external packages.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, lcm, ceil
import argparse, json, time

def choose(n,k):
    return comb(n,k) if 0 <= k <= n else 0

@lru_cache(None)
def eig(n,k,s,j):
    return sum((-1)**(j-i)*choose(j,i)*choose(k-i,s-i)*choose(n-k-j+i,k-j-s+i) for i in range(j+1))

@lru_cache(None)
def support(n,k,d,improved=True):
    k=min(k,n-k)
    if d==0: return choose(n,k)
    if d>=k: return 1
    sub=support(n-2,k-1,d-1,improved)
    best=choose(n,k)
    for c in range(1,n):
        r=n-c
        q,h=divmod(n,c)
        num=(n*n-q*c*c-h*h)//2*sub
        lo,hi=max(0,k-c),min(k,r)
        cap=k*(n-k)
        if improved:
            cap-=min((k-u)*(c-k+u) for u in (lo,hi))
        act=(num+cap-1)//cap
        if r<d:
            w=min(choose(c,k-u) for u in range(lo,hi+1))
        elif c>=d:
            w=sum(choose(r-d,u)*min(choose(c,k-u),choose(c,k-u-d)) for u in range(r-d+1))
        else: w=0
        best=min(best,max(sub,act,w))
    return best

@lru_cache(None)
def abs_kernel(n,k,D):
    N=choose(n,k)
    return sorted(((abs(F(sum((choose(n,j)-choose(n,j-1))*eig(n,k,s,j) for j in range(D+1)),N*choose(k,s)*choose(n-k,k-s))), choose(k,s)*choose(n-k,k-s)) for s in range(k+1)),reverse=True)

def kernel_mass(n,k,D,size):
    val=F(0)
    for entry,multiplicity in abs_kernel(n,k,D):
        take=min(size,multiplicity)
        val+=entry*take
        size-=take
        if not size: break
    return val

SCALE=10**6

def up(x): return F(ceil(x*SCALE),SCALE)

def integer_variance_factor(v):
    if v>=F(1,4): return F(2)
    lo,hi=0,SCALE//2
    while lo<hi:
        a=(lo+hi)//2
        if F(a*(SCALE-a),SCALE*SCALE)>=v: hi=a
        else: lo=a+1
    return F(SCALE,SCALE-lo)

def rounding(n,k,D,Z,improved):
    N=choose(n,k)
    if D==0: return up(integer_variance_factor(Z/N))
    c=rounding(n-2,k-1,D-1,2*Z,improved)
    if c is None: return None
    if 18*(c-1)*Z>=min(support(n-3,k-1,D-1,improved),support(n-3,k-2,D-1,improved)):
        return None
    A=1+F(k*(n-k+1),n)*(c-1)
    K=up(A*integer_variance_factor(A*Z/N))
    for _ in range(50):
        B=kernel_mass(n,k,D,int(K*Z))
        if B>=1: break
        K2=up(1/(1-B))
        if K2>=K: break
        K=K2
    return K

def verify(t,m,n,improved=True,rank=True):
    k=t+m-1; N=choose(n,k); alpha=choose(n-t,m-1); M=N-alpha
    d=sum(choose(k,s)*choose(n-k,k-s) for s in range(t))
    if 2*d>N: return 'majority'
    mat=[[eig(n,k,s,j) for j in range(k+1)] for s in range(t)]
    lap=d-max(sum(mat[s][j] for s in range(t)) for j in range(1,k+1))
    assert sum(a[0] for a in mat)==d and lap>0
    if 2*d-2>=M and 3*lap*(N-3)>=N*M: return 'edge'
    lo,hi=2,N//2
    if lap*hi*(N-hi)<N*M: return 'no-cut'
    while lo<hi:
        mid=(lo+hi)//2
        if lap*mid*(N-mid)>=N*M: hi=mid
        else: lo=mid+1
    L=lo-1
    a=[F(0)]*t
    for u in reversed(range(t)):
        coeff=[choose(k-u,s-u)*choose(n-k-t+u,m-1-s+u) for s in range(u,t)]
        a[u]=(F(1)-sum(a[s]*coeff[s-u] for s in range(u+1,t)))/coeff[0]
    eps=max(a); assert eps>0
    we=[1+sum(a[s]*mat[s][j] for s in range(t)) for j in range(k+1)]
    assert we[0]==F(N,alpha) and min(we)>=0
    beta=choose(2*m,m)//2
    E=beta*L*(L-1)*eps
    if rank and t==2 and n<=4*k-7 and L>=6*k and a[0]<0:
        E=min(E,F(beta*L*L,3)*eps)
    if E<1: return 'deficit'
    for D in (t,t+1,t+2):
        if D>=k: continue
        gap=min(we[D+1:])
        if gap<=0: continue
        Z=E/gap
        K=rounding(n,k,D,Z,improved)
        if K is None: continue
        R=K*Z
        if R>=support(n,k,2*D,improved): continue
        Q=lcm(*(F(choose(k,j),choose(n,j)).denominator for j in range(1,D+1)))
        if (E+R)*Q>=N: continue
        T=[]
        for s in range(t):
            if a[s]<0: continue
            v=support(n-k,k-s,D,improved)
            if s: v=min(choose(k,s)*v,support(n-k,k-s,D-1,improved))
            T.append(v)
        assert T
        if L+R>=min(T) or (L+R)*eps>=1: continue
        return 'round-'+str(D)
    return 'unclosed'

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--t',type=int,required=True)
    p.add_argument('--m-start',type=int,required=True)
    p.add_argument('--m-end',type=int,required=True)
    p.add_argument('--no-rank',action='store_true')
    p.add_argument('--old-support',action='store_true')
    p.add_argument('--tie-only',action='store_true')
    args=p.parse_args()
    total={}; failures=[]; start=time.monotonic()
    for m in range(args.m_start,args.m_end+1):
        n=max((args.t+1)*m,2*(m+args.t-1)+1); counts={}
        while True:
            result=verify(args.t,m,n,not args.old_support,not args.no_rank)
            counts[result]=counts.get(result,0)+1;total[result]=total.get(result,0)+1
            if result in ('unclosed','no-cut'): failures.append((m,n,result))
            if result=='majority' or args.tie_only: break
            n+=1
        print(json.dumps({'t':args.t,'m':m,'last_n':n,'counts':counts,'elapsed_s':round(time.monotonic()-start,3)}),flush=True)
        eig.cache_clear(); support.cache_clear(); abs_kernel.cache_clear()
    print(json.dumps({'total':total,'failures':failures,'elapsed_s':round(time.monotonic()-start,3)}),flush=True)
    if failures: raise SystemExit(1)

if __name__=='__main__': main()
