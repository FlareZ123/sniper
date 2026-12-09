"""Marginal DP for unmarked domination-two permutation enumeration.
No external dependencies. Run as script [N] [exhaustive_bound].
"""
from collections import defaultdict
from itertools import permutations
from math import factorial
import sys

# live tables indexed by (mode,L,R,one outer rank).
# dead table indexed by (mode,b,t), where b*t=0 except BT always b>0.
# mode 0=BT, 1=TT; t is earliest T universal or same-T cover end.

def shifted(x,k):
    return x + (x >= k) if x else 0

def slots(j,*ranks):
    cuts=sorted({1,2,3,j+1,j+2}|{x+1 for x in ranks if x})
    return [(x,y-x) for x,y in zip(cuts,cuts[1:])]

def b_step(mode,b,j,k):
    if mode==0:
        return int(k==1),shifted(b,k)
    if k==j+1:return None
    u=shifted(b,k) if b>=k else 0
    if k<=2:u=u or k
    return int(k!=1),u

def t_step(mode,t,j,k):
    if mode==0:
        if k==1:return 1,shifted(t,k)
        if k==j+1:return 0,shifted(t,k) or k
        return 0,shifted(t,k) if 0<t<k else 0
    if k==j+1:return None
    if k==1:return 0,0
    return 1,shifted(t,k)

def step(j,B,T,D,grouped=True):
    B1=defaultdict(int);T1=defaultdict(int);D1=defaultdict(int)
    sg=slots if grouped else lambda j,*r:[(k,1) for k in range(1,j+2)]
    for (mode,L,R,b),c in B.items():
        assert 1<=L<R<=j and 0<=b<=L and (mode or b)
        for k,m in sg(j,L,R,b):
            v=b_step(mode,b,j,k)
            if v is None:continue
            md,b1=v;z=c*m
            if L<k<=R:
                # In TT, b dies. The T marginal handles these deaths.
                if mode==0:D1[md,b1,0]+=z
            else:
                B1[md,shifted(L,k),shifted(R,k),b1]+=z
    for (mode,L,R,t),c in T.items():
        assert 1<=L<R<=j and (t==0 or R<=t<=j)
        for k,m in sg(j,L,R,t):
            v=t_step(mode,t,j,k)
            if v is None:continue
            md,t1=v;z=c*m
            if L<k<=R:
                # In BT, t dies. The B marginal handles these deaths.
                if mode==1:D1[md,0,t1]+=z
            else:
                T1[md,shifted(L,k),shifted(R,k),t1]+=z
    for (mode,b,t),c in D.items():
        assert (mode and not(b and t)) or (mode==0 and b and not t)
        for k,m in sg(j,b,t):
            bv=b_step(mode,b,j,k);tv=t_step(mode,t,j,k)
            if bv is None:assert tv is None;continue
            md,b1=bv;md2,t1=tv;assert md==md2;z=c*m
            if mode==0 and k==j+1:
                assert b
                L,R=b1,k
            elif mode==1 and k==2 and t:
                assert not b
                L,R=k,t1
            else:
                D1[md,b1,t1]+=z;continue
            B1[md,L,R,b1]+=z
            T1[md,L,R,t1]+=z
    return B1,T1,D1

def tables(N,grouped=True):
    B={(0,1,2,1):1};T={(0,1,2,2):1};D={}
    fact=[factorial(n) for n in range(N+1)];A=[1,0];out=[None,None]
    for n in range(2,N+1):
        A.append(fact[n]-sum(A[w-1]*fact[n-w] for w in range(1,n+1)))
        H=sum(B.values())+sum(D.values())
        assert sum(B.values())==sum(T.values())
        P=sum(c for (mode,b,t),c in D.items() if not t)
        out.append((H,P,A[n]-P))
        print(n,*out[-1],len(B),len(T),len(D),flush=True)
        if n<N:B,T,D=step(n,B,T,D,grouped)
    return out

def direct(N):
    out=[None,None]
    for n in range(2,N+1):
        H=P=G=0
        for pi in permutations(range(n)):
            # bitmask of closed neighborhoods, independent of all history logic
            pos=[0]*n
            for i,v in enumerate(pi):pos[v]=i
            masks=[1<<i for i in range(n)]
            for i in range(n):
                for j in range(i+1,n):
                    if pos[i]>pos[j]:masks[i]|=1<<j;masks[j]|=1<<i
            full=(1<<n)-1
            edge=pair=False
            for i in range(n):
                for j in range(i+1,n):
                    if masks[i]|masks[j]==full:
                        pair=True
                        if pos[i]>pos[j]:edge=True
            H+=not edge;P+=not pair;G+=pair and full not in masks
        out.append((H,P,G))
    return out

def projection_check(N):
    # Independent reference states via literal graph/poset geometry, not A1 transitions.
    B={(0,1,2,1):1};T={(0,1,2,2):1};D={}
    for n in range(2,N+1):
        b0=defaultdict(int);t0=defaultdict(int);d0=defaultdict(int)
        for pi in permutations(range(n)):
            pos=[0]*n
            for i,v in enumerate(pi):pos[v]=i+1
            lo,hi=0,n-1
            if pos[hi]<pos[lo]:continue
            while lo+1<hi:
                bp=[pos[v] for v in range(lo+1)];tp=[pos[v] for v in range(hi,n)]
                if min(bp)<min(tp):hi-=1
                elif max(bp)<max(tp):lo+=1
                else:break
            bp=[pos[v] for v in range(lo+1)];tp=[pos[v] for v in range(hi,n)]
            if min(tp)<min(bp) and max(tp)<max(bp):continue
            assert lo+1==hi
            mode=int(min(tp)<min(bp))
            def univ(v,W):
                return all(v==u or (v<u)!=(pos[v]<pos[u]) for u in W)
            bot=range(lo+1);top=range(hi,n)
            b=max((pos[v] for v in bot if univ(v,bot)),default=0)
            minima=[v for v in range(n) if all(pos[u]>pos[v] for u in range(v))]
            maxima=[v for v in range(n) if all(pos[u]<pos[v] for u in range(v+1,n))]
            covers=[(v,w) for v in minima for w in maxima if v<w and pos[v]<pos[w] and not any(pos[v]<pos[u]<pos[w] for u in range(v+1,w))]
            cross=[(pos[v],pos[w]) for v,w in covers if v<=lo<w]
            t=min((pos[w] for v,w in covers if hi<=v),default=0) if mode else min((pos[v] for v in top if univ(v,top)),default=0)
            if cross:
                L=max(x for x,y in cross);R=min(y for x,y in cross)
                assert (L,R) in cross
                b0[mode,L,R,b]+=1;t0[mode,L,R,t]+=1
            else:d0[mode,b,t]+=1
        assert (B,T,D)==(b0,t0,d0),n
        if n<N:B,T,D=step(n,B,T,D)
    print('literal marginal PASS',N)

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 40
    E=int(sys.argv[2]) if len(sys.argv)>2 else 8
    a=tables(N);b=tables(min(N,22),False)
    assert a[:len(b)]==b
    assert a[:E+1]==direct(E)
    projection_check(E)
    print('PASS')
