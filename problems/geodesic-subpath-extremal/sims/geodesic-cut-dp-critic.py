#!/usr/bin/env python3
"""Exact integer certificate for the geodesic P15 finite interval.

No floating-point arithmetic, third-party packages, graph enumeration, or
spectral rounding. See ../im-results/cut-dp-critic.md for the graph bridge.
"""
import argparse
from math import prod

def choose2(x):
    return x * (x - 1) // 2

def prefix(w):
    f = 1
    for a in reversed(w):
        f = 1 + a * f
    return f

def layered(w):
    score = 0
    for i in range(len(w)):
        p = 1
        for a in w[i:]:
            p *= a
            score += p
    return score + sum(a*b*(a+b-2)//2 for a,b in zip(w,w[1:]))

def canonical(n):
    r = n % 3
    k = (n - (6,10,8)[r]) // 3
    return (1,2) + (2,)*(r==1) + (3,)*k + (2,) + (2,)*(r!=0) + (1,)

def tables(N):
    # Largest and second-largest DISTINCT prefix sums, unique maximizing
    # composition where needed. F[0]=1, second=0 is a harmless empty-case bound.
    F, G, W, count = [1], [0], [()], [1]
    for m in range(1,N+1):
        cand = sorted({1+a*v for a in range(1,m+1)
                       for v in (F[m-a],G[m-a]) if v}, reverse=True)
        F.append(cand[0])
        G.append(cand[1] if len(cand)>1 else 0)
        first = [a for a in range(1,m+1) if 1+a*F[m-a]==F[m]]
        count.append(sum(count[m-a] for a in first))
        a = first[0]
        W.append((a,)+W[m-a])
        assert prefix(W[m]) == F[m]
        assert F[m]>F[m-1]
    # All needed maximizing side lists are unique and have small widths.
    for m in range(5,N+1):
        w=W[m]
        assert count[m]==1 and max(w)<=3 and w[-1]==1
        for i,a in enumerate(w):
            if a>=2:
                assert (w[i-1] if i else 0)+(w[i+1] if i+1<len(w) else 0)>=2
    P=[max(F[s]*F[t-s] for s in range(t+1)) for t in range(N+1)]
    U=[0]
    for t in range(1,N+1):
        U.append(U[-1]+max(1+d*F[t-1-d]+choose2(d)*P[t-1-d]
                           for d in range(t)))
    A=[tuple([0]+[a*F[m-a] for a in range(1,m+1)]) for m in range(N+1)]
    B=[() for _ in range(N+1)]
    H=[layered(w) for w in W]
    for m in range(5,N+1):
        w=W[m]
        lost=min(prod(w[:i])*prefix(w[i+2:]) for i in range(len(w)-1))
        B[m]=tuple([0]+[A[m][a] if a!=w[0] else
                       max(a*G[m-a],A[m][a]-lost)
                       for a in range(1,m+1)])
        assert all(0<=B[m][a]<=A[m][a] for a in range(1,m+1))
    return F,W,P,U,A,B,H

def cut_mask(n,L,T):
    F,W,P,U,A,B,H=T
    masks=[[0]*(s+1) for s in range(n+1)]
    c=canonical(n)
    # Both sides ideal: compare exact layered scores for every budget split.
    for s in range(5,n-4):
        w=W[s][::-1]+W[n-s]
        val=layered(w)
        assert val<L or (val==L and w in (c,c[::-1])), (n,s,w,val,L)
    # A bit b is set iff any complete cut with these widths forces a
    # maximizing graph to have both sides ideal.
    for s in range(5,n-4):
        t=n-s
        for a in range(1,s+1):
            aa,ba=A[s][a],B[s][a]
            for b in range(1,t+1):
                ab,bb=A[t][b],B[t][b]
                e1=U[s]+b*choose2(a)*P[s-a]
                e2=U[t]+a*choose2(b)*P[t-b]
                if ba*bb+e1+e2>=L:
                    continue
                if a==W[s][0] and aa*bb+H[s]+b*choose2(a)+e2>=L:
                    continue
                if b==W[t][0] and ba*ab+e1+H[t]+a*choose2(b)>=L:
                    continue
                masks[s][a]|=1<<b
    return masks

def prune(pairs):
    # On 0<=u<=s, (C,D) dominated at BOTH endpoints u=0,s
    # is dominated everywhere. Keep a safe (not necessarily minimal) envelope.
    best=-1
    out=[]
    for c,d in sorted(set(pairs),key=lambda x:(-x[0],-sum(x))):
        if c+d>best:
            out.append((c,d))
            best=c+d
    return out

def root_bound(n,masks,side=None,p=0,k=0):
    # Each stored affine pair means C*S+D*U, where S is the total
    # path count on the current layer and U=S-minimum coordinate.
    D=[[None]*(s+1) for s in range(n+1)]
    full=[[0]*(s+1) for s in range(n+1)]
    sums=[[0]*(s+1) for s in range(n+1)]
    for s in range(n,0,-1):
        for a in range(1,s+1):
            if s==n:
                fs=[(1,0)]
            else:
                cand=[]
                for b in range(1,n-s+1):
                    nxt=D[s+b][b]
                    if not nxt:
                        continue
                    forbid_good=(side=="L" and s-a>=p and s<=k) or \
                                (side=="R" and n-s-b>=p and n-s<=k)
                    if forbid_good:
                        if a==1: continue  # singleton input implies completeness
                        # Two disjoint row neighborhoods, or two disjoint columns.
                        cand.append((1,full[s+b][b]))
                        if b>=2:
                            cand.append((1+(b-1)*sums[s+b][b],0))
                    elif (masks[s][a]>>b)&1:
                        if a==1: continue
                        # Incomplete: S' <= (b-1)S+U, U' <= (b-1)S.
                        cand.extend((1+(b-1)*(c+d),c) for c,d in nxt)
                    else:
                        # Unrestricted: S' <= bS, U' <= (b-1)S.
                        cand.append((1+full[s+b][b],0))
                fs=prune(cand)
            D[s][a]=fs
            if fs:
                full[s][a]=max(a*c+(a-1)*d for c,d in fs)
                sums[s][a]=max(c+d for c,d in fs)
    # The root layer is (1), hence S=1 and U=0.
    return max((c for c,d in D[1][1]),default=0)

def certify(n,T):
    F=T[0]
    L=layered(canonical(n))
    target=2*L-n
    masks=cut_mask(n,L,T)
    d=root_bound(n,masks)
    if n*d<target:
        return ("direct",n*d,target)
    # At most 2k roots lie outside the middle of the two common-neighbor
    # cuts; their rooted path bound is d. For middle roots use both induced
    # graphs with at least p deleted vertices.
    opts=[]
    for p in range(6,n//2):
        c=min(d,2*F[n-p-1])
        for k in range(p+1,n//2+1):
            # Require strict disjointness of exterior end regions.
            if 2*k>=n: continue
            bound=2*k*d+(n-2*k)*c
            if bound<target:
                opts.append((k-p,p,k,bound))
    if not opts:
        return None
    # Largest window first; try all candidate windows until one certifies.
    for _,p,k,bound in sorted(opts,reverse=True):
        dl=root_bound(n,masks,"L",p,k)
        if n*dl>=target: continue
        dr=root_bound(n,masks,"R",p,k)
        if n*dr>=target: continue
        return ("two-cuts",p,k,n*dl,n*dr,bound,target)
    return None

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--first",type=int,default=115)
    parser.add_argument("--last",type=int,default=148)
    args=parser.parse_args()
    assert 15<=args.first<=args.last<=239
    T=tables(args.last)
    for n in range(args.first,args.last+1):
        result=certify(n,T)
        if result is None:
            raise SystemExit(f"NOT CERTIFIED n={n}")
        print(n,*result,flush=True)
    print(f"PASS {args.last-args.first+1} orders {args.first}..{args.last}")

if __name__=="__main__":
    main()
