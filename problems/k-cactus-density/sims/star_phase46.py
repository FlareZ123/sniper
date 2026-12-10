#!/usr/bin/env python3
"""Exact small checks for the star/clique phase theorem (stdlib only).
Run with pendant_cap46.py in the same directory.
"""
from itertools import combinations
from fractions import Fraction as F
from math import comb, log1p, floor
from pendant_cap46 import literal, u_sequence, pendant_signed, disjoint_count


def B(N):
    p=0
    for i in range(1,N+1): p=i*(p+1)
    return p


def star_outside(N,r,a):
    M=N-1; s=N+1-r; b=B(M)
    T=(M-2)*b+M
    ans=b+int(a==2)+F(a*(s-a)*b,M)+F((s-a)*(s-a-1)*T,M*(M-1))
    assert ans.denominator==1
    return ans.numerator


def star_counts():
    count=0
    for n in range(5,11):
        N=n-2
        for r in range(1,N+1):
            deleted=[(0,v) for v in range(1,r+1)]
            for x,y in combinations(range(n),2):
                if (x,y) in deleted: continue
                if x==0: expected=(N-r)*(B(N-1)+1)
                else: expected=star_outside(N,r,int(x>r)+int(y>r))
                assert literal(n,deleted,x,y)==expected,(n,r,x,y,expected)
                count+=1
    print('literal star anchor formulas:',count,'PASS')


def union_bound():
    count=0
    # Complete anchored path through x=0,y=N+1. A is the allowed
    # internal first-label set. Add one residual edge f, including at y.
    for N in range(2,8):
        n=N+2
        for a in range(1,N+1):
            hub=[(0,i) for i in range(a+1,N+1)]
            base=a*(B(N-1)+1)
            for f in combinations(range(1,N+2),2):
                loss=base-literal(n,hub+[f],0,N+1)
                assert 0<=loss and loss*N*(N-1)<=2*a*B(N),(N,a,f,loss)
                count+=1
    print('exact one-residual-edge union bound:',count,'PASS')


def stronger_moments():
    count=0
    for n in range(2,7):
        es=list(combinations(range(n),2))
        for mask in range(1<<len(es)):
            E={e for j,e in enumerate(es) if mask>>j&1}
            deg=[sum(i in e for e in E) for i in range(n)]
            if max(deg)>=n-1: continue
            S=max(deg[u]+deg[v] for u,v in es if (u,v) not in E)
            Q={v for v in range(n) if 2*deg[v]>S}
            if not Q: continue
            q=len(Q); g=q-1; r=len(E)
            assert all((u,v) in E for u,v in combinations(sorted(Q),2))
            assert 2*sum(d*d for d in deg)<=2*S*r+4*q*r-(S+2)*q*g
            count+=1
    print('stronger degree-moment inequality:',count,'PASS')


def forced(n, anchor, extra):
    """Complete-graph anchored cycle count with <=3 forced other edges."""
    if not extra: return B(n-2)
    E=[anchor]+list(extra)
    adj={}
    for u,v in E:
        adj.setdefault(u,[]).append(v)
        adj.setdefault(v,[]).append(u)
    if any(len(w)>2 for w in adj.values()): return 0
    left=set(adj); components=[]
    while left:
        stack=[left.pop()]; part=[]
        while stack:
            u=stack.pop(); part.append(u)
            for v in adj[u]:
                if v in left: left.remove(v); stack.append(v)
        components.append(part)
    cycles=[p for p in components if all(len(adj[u])==2 for u in p)]
    if cycles: return int(len(components)==1)
    j=len(extra); a=len(components)-1
    return 2**a*sum((-1)**i*comb(a,i)*(1+B(n-j-2-i)) for i in range(a+1))


def parallel_hub(n, anchor, deleted, yz=(1,2)):
    """Hub 0 has exactly neighbors y,z, and yz survives outside.
    Count an outside anchor disjoint from yz by its literal base cycles
    plus those with yz replaced by y-0-z. Base uses n-1 labels.
    """
    assert yz not in deleted and not (set(anchor)&set(yz))
    ans=0
    for j in range(len(deleted)+1):
        for S in combinations(deleted,j):
            ans+=(-1)**j*(forced(n-1,anchor,S)+forced(n-1,anchor,S+(yz,)))
    return ans


def endpoints():
    c0=c1=literal_checks=0
    # First check the small-j formula against literal paths even when
    # a small n does not obey the eventual strict comparison.
    for n in range(6,10):
        hub=[(0,v) for v in range(3,n)]
        outside=[e for e in combinations(range(1,n),2) if e!=(1,2)]
        e=(3,4)
        F=[f for f in outside if f!=e]
        for j in (1,2):
            for S in combinations(F,j):
                assert literal(n,hub+list(S),*e)==parallel_hub(n,e,S)
                literal_checks+=1
    # The manuscript gives sufficient local bounds M=n-3>=8 and >=12.
    for n in range(15,21):
        N=n-2; y,z=1,2
        outside=list(combinations(range(1,n),2)); target=B(N-1)
        for f in outside:
            if f==(y,z): continue # subdivision gives exact equality
            u=next(v for v in f if v not in (y,z))
            w=next(v for v in range(3,n) if v not in f)
            e=tuple(sorted((u,w)))
            assert parallel_hub(n,e,(f,))>target,(n,f,e)
            c0+=1
        one=target-target//(N-1)
        for f1,f2 in combinations([e for e in outside if e!=(y,z)],2):
            e=next(e for e in combinations(range(3,n),2)
                   if e not in (f1,f2) and set(e)&set(f1) and set(e)&set(f2))
            assert parallel_hub(n,e,(f1,f2))>one,(n,f1,f2,e)
            c1+=1
    print('parallel-hub literal checks:',literal_checks,'PASS')
    print('endpoint local comparisons r=n-2, n-1:',c0,c1,'PASS')


def base_count(h,A,a):
    gmax=A+1-a
    if gmax<0: return 0
    U=u_sequence(h,gmax)
    ans=0; falling=1
    for l in range(A+1):
        g=l+1-a
        if g>=0: ans+=falling*U[g]
        if l<A: falling*=A-l
    return ans


def clique_branch(h,m,n):
    A=n-h-2
    if m==0: return base_count(h,A,1)-1
    if m==1:
        return base_count(h,A,1)-min(base_count(h,A-1,0),base_count(h-1,A,2))-1
    return min(pendant_signed(h,A,m),disjoint_count(h,A,m))


def threshold_center(h,m):
    lo,hi=.5,.8
    for _ in range(60):
        a=(lo+hi)/2
        if 2*a+log1p(-a)>0: lo=a
        else: hi=a
    a=(lo+hi)/2; r=h*(h+1)//2+m; u=1-a
    f=0 if m==0 else 1 if m==1 else min(2,1+4*a*m/h)
    return r/a-u*h/a+2+u*(2*a-2*a*a/3+f)/(a*(2*a-1))


def phase_thresholds():
    tested=0; maxerr=0
    for h in range(10,31,2):
        for m in sorted(set((0,1,h//4,h//2,h))):
            r=h*(h+1)//2+m
            center=threshold_center(h,m)
            b=floor(center)
            pairs=[]
            for n in range(b-2,b+4):
                N=n-2
                star=(N-r)*(B(N-1)+1)
                clique=clique_branch(h,m,n)
                pairs.append((star,clique))
            assert all(s1*c0>s0*c1 for (s0,c0),(s1,c1) in zip(pairs,pairs[1:])),(h,m,center)
            assert pairs[0][0]<pairs[0][1] and pairs[-1][0]>pairs[-1][1],(h,m,center)
            nfirst=b-2+next(i for i,(s,c) in enumerate(pairs) if s>=c)
            maxerr=max(maxerr,abs(nfirst-center))
            tested+=1
    print('exact star/clique crossing windows:',tested,'PASS; max integer vs center distance',round(maxerr,6))


if __name__=='__main__':
    star_counts()
    union_bound()
    stronger_moments()
    endpoints()
    phase_thresholds()
