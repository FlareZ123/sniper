#!/usr/bin/env python3
"""Deterministic diagnostics for the analytic uniform-block weak theorem.
No claim of exhaustive unbounded verification. Python standard library only.
"""
from collections import Counter, deque
from itertools import combinations
import random


def visibility(b,t,s): return b*t+(b-1)*(s-1)
def cap(b,M): return sum(x//b for x in M)
def safe(b,M): return sum(x//b for x in M if x>b)
def labels(M,x): return [i for i,a in enumerate(M) if a==x]


def partitions(n,s,lo=1):
    if s==0:
        if n==0: yield ()
        return
    for x in range(lo,n//s+1):
        for rest in partitions(n-x,s-1,x): yield (x,)+rest


def checked_edge(b,t,M,A,B):
    assert sum(A)==sum(B)==t
    C=[m-b*a-d for m,a,d in zip(M,A,B)]
    assert min(C)>=0
    out=tuple(a+b*d+c for a,d,c in zip(A,B,C))
    assert sum(out)==sum(M) and min(out)>0
    oldQ={i for i,x in enumerate(M) if x==1 and B[i]}
    newQ={i for i,x in enumerate(out) if x==1 and A[i]}
    oldW={i for i,x in enumerate(M) if x==1 and C[i]}
    newW={i for i,x in enumerate(out) if x==1 and C[i]}
    assert oldW==newW
    assert len(newQ)==sum(1 for i,x in enumerate(M) if x==b and A[i])
    assert len(labels(out,1))==len(labels(M,1))-len(oldQ)+len(newQ)
    return out, len(newQ), C


def choose_marks(b,t,M,safe_only=False):
    A=[0]*len(M); remaining=t
    for i in sorted(range(len(M)), key=lambda i:M[i]==b):
        if safe_only and M[i]<=b: continue
        A[i]=min(remaining,M[i]//b); remaining-=A[i]
    assert remaining==0
    return A


def fill_B(b,t,M,A,j,receiver=None):
    """Place j old singleton labels in Q; if receiver specified place exactly one copy there."""
    B=[0]*len(M)
    for i in labels(M,1)[:j]: B[i]=1
    if receiver is not None: B[receiver]=1
    rem=t-sum(B)
    for i,x in enumerate(M):
        if x==1 or i==receiver: continue
        u=min(rem,x-b*A[i]-B[i]); assert u>=0
        B[i]+=u; rem-=u
    assert rem==0
    return B


def check_profile(b,t,M,stats):
    s=len(M); n=sum(M); w=n-(b+1)*t
    if n<visibility(b,t,s) or w<1: return
    stats['profiles']+=1
    l=len(labels(M,1)); h=len(labels(M,b)); S=safe(b,M)
    assert cap(b,M)>=t
    if S<t: assert h>=b*(t-S-1)+1+(b-2)*l
    if l<=t:
        A=choose_marks(b,t,M)
        T=[x-(b-1)*a for x,a in zip(M,A)]
        u=T.count(1)
        assert u==l+max(0,t-S)
        if u==2*t:
            assert l==t and S==0 and h>=t+1
            stats['low_l_odd_window']+=1
        else:
            assert u<=2*t-1
            stats['low_l_exchange']+=1
        return
    for j in range(min(l,t)+1):
        L=l-j
        if L>w: continue
        stats['placements']+=1
        if S<t and j==t:
            assert h>=t+1
            stats['unsafe_full_Q']+=1
        elif S==0:
            assert j<t
            if t==1:
                assert j==0 and h>=3
                a,d,e=labels(M,b)[:3]
                X=list(M)
                for donor,receiver in [(a,d),(e,a),(d,e)]:
                    A=[int(i==donor) for i in range(s)]
                    B=[int(i==receiver) for i in range(s)]
                    X,jnew,_=checked_edge(b,t,X,A,B)
                assert tuple(X)==M and jnew==0
                stats['base_odd_triangle']+=1
            else:
                A=[int(i in labels(M,b)[:t]) for i in range(s)]
                B=fill_B(b,t,M,A,j)
                out,jnew,_=checked_edge(b,t,M,A,B)
                assert jnew==t and len(labels(out,b))>=t+1
                stats['no_safe_transfer']+=1
        elif S<t:
            assert j<t and t>=2 and h>=t+2
            exact=labels(M,b); heavy=next(i for i,x in enumerate(M) if x>b)
            receiver=exact[t-1]
            A=[int(i==heavy or i in exact[:t-1]) for i in range(s)]
            B=fill_B(b,t,M,A,j,receiver)
            out,jnew,C=checked_edge(b,t,M,A,B)
            assert jnew==t-1 and out[receiver]==2*b-1 and C[receiver]==b-1
            assert w-L>=b-1
            rem=out[:receiver]+out[receiver+1:]
            assert sum(rem)>=visibility(b,t-1,s-1)
            assert sum(rem)-(b+1)*(t-1)>0
            assert cap(b,rem)>=t-1
            stats['medium_reductions']+=1
        else:
            A=choose_marks(b,t,M,True)
            if j==0:
                T=[x-(b-1)*a for x,a in zip(M,A)]
                assert T.count(1)==l and w-l>=1
                stats['safe_spare']+=1
            else:
                B=fill_B(b,t,M,A,j)
                out,jnew,_=checked_edge(b,t,M,A,B)
                assert jnew==0 and len(labels(out,1))==l-j
                stats['safe_transfer']+=1


def graph_checks():
    tests=vertices=0
    # Even-walk connectivity, literal disjointness graph on distinguishable tokens.
    for t in range(1,6):
        for N in range(2*t+1,2*t+5):
            all_sets=[sum(1<<i for i in X) for X in combinations(range(N),t)]
            for u in range(2*t):
                mask=(1<<u)-1; low=max(0,u-t)
                V=[X for X in all_sets if (X&mask).bit_count()>=low]
                # Build adjacency through exact complement subset enumeration.
                VS=set(V); adj={X:[] for X in V}
                for X in V:
                    comp=[i for i in range(N) if not (X>>i)&1]
                    for Y in combinations(comp,t):
                        Y=sum(1<<i for i in Y)
                        if Y in VS: adj[X].append(Y)
                    assert adj[X]
                start=V[0]; seen={(start,0)}; q=deque(seen)
                while q:
                    X,p=q.popleft()
                    for Y in adj[X]:
                        if (Y,1-p) not in seen:
                            seen.add((Y,1-p));q.append((Y,1-p))
                assert len(seen)==2*len(V),(t,N,u,len(seen),len(V))
                tests+=1; vertices+=len(V)
        # Odd cyclic windows of t labels among 2t+1, with exact return.
        windows=[{(i*t+j)%(2*t+1) for j in range(t)} for i in range(2*t+1)]
        assert len({tuple(sorted(x)) for x in windows})==2*t+1
        assert all(not x&windows[(i+1)%len(windows)] for i,x in enumerate(windows))
    return tests,vertices


def main():
    stats=Counter()
    for b in range(3,6):
        for t in range(1,5):
            for s in range(1,13):
                lo=max(visibility(b,t,s),(b+1)*t+1)
                for n in range(lo,min(lo+3,36)):
                    for M in partitions(n,s): check_profile(b,t,M,stats)
    rng=random.Random(20261207)
    for _ in range(25000):
        b=rng.randrange(3,13);t=rng.randrange(1,15);s=rng.randrange(2,65)
        # Deliberately favor exact-b, singleton, and low-safe profiles, then
        # fill the visibility deficit with independently sampled increments.
        M=[rng.choices([1,b-1,b,b+1,2*b-1,2*b],[4,2,6,1,1,1])[0] for i in range(s)]
        need=max(visibility(b,t,s),(b+1)*t+1)+rng.randrange(4)-sum(M)
        for i in range(max(0,need)): M[rng.randrange(s)]+=1
        check_profile(b,t,tuple(sorted(M)),stats)
    g,v=graph_checks()
    print('PASS graph instances',g,'vertices',v)
    print('PASS profile diagnostics',dict(sorted(stats.items())))
    assert stats['medium_reductions'] and stats['no_safe_transfer'] and stats['base_odd_triangle']

if __name__=='__main__': main()
