#!/usr/bin/env python3
"""Exact O*(3^m) compressed spider cooling, m arms.
Uses integer arithmetic only. See ../im-results/compressed-single-exponential-agent28.md.
Run without arguments for independent small-instance and pure-tail replay.
"""
from bisect import bisect_left
from collections import defaultdict
from itertools import product
from random import Random
import sys

def g(R,z):
    return max(z,(R+z)//2)

def pure_half_first(Rs,x,y):
    out=[(x,y)]
    for R in Rs:
        out=[(g(R,a),b) for a,b in out]+[(a,g(R,b)) for a,b in out]
    return list(set(out))

def pure_half_second(Rs,x,y,bonus):
    out=[(0,0,0,0)]
    for R in Rs:
        nxt=[]
        for k,l,C,D in out:
            nxt.append((k+1,l,C+(R<<k),D) if R>=x else (k,l,C,D))
            nxt.append((k,l+1,C,D+(R<<l)) if R>=y else (k,l,C,D))
        out=nxt
    groups=defaultdict(set)
    for k,l,C,D in out:
        if bonus is not None:
            D+=bonus<<l
            l+=1
        groups[k,l].add((C,D))
    return groups

def best_group(A,BC,k,l):
    """Exact max floor sum via weighted 2D orthant sweep."""
    K,L=1<<k,1<<l
    P=[]
    for a,b in A:
        u,s=divmod(a,K);v,t=divmod(b,L)
        P.append((s,t,u+v))
    Q=[]
    for C,D in BC:
        u,s=divmod(C,K);v,t=divmod(D,L)
        w=u+v
        Q.extend(((0,0,w),(K-s,0,w+1),(0,L-t,w+1),(K-s,L-t,w+2)))
    ys=sorted({t for s,t,w in P})
    P.sort(reverse=True)
    Q.sort(reverse=True)
    tree=[None]*(len(ys)+1)
    pos=0;ans=None
    for s,t,w in Q:
        while pos<len(P) and P[pos][0]>=s:
            _,py,pw=P[pos];pos+=1
            i=len(ys)-bisect_left(ys,py)
            while i<len(tree):
                if tree[i] is None or pw>tree[i]:tree[i]=pw
                i+=i&-i
        i=len(ys)-bisect_left(ys,t)
        z=None
        while i:
            if tree[i] is not None and (z is None or tree[i]>z):z=tree[i]
            i-=i&-i
        if z is not None and (ans is None or z+w>ans):ans=z+w
    assert ans is not None
    return ans

def pure_tail(Rs,x,y,bonus=None):
    """Rs sorted ordinary lengths L+c. bonus, if given, is L_special+c+1.
    For bonus case returns best affine candidate; it is attainable or dominated
    by an ordinary candidate, even if the terminal affine update is inactive.
    """
    k=len(Rs)//2
    A=pure_half_first(Rs[:k],x,y)
    groups=pure_half_second(Rs[k:],x,y,bonus)
    return max(best_group(A,BC,k,l) for (k,l),BC in groups.items())

def mixed_max(L,c,x,y,t,fixed,terminal):
    """Maximum other output for a prescribed fixed output t; None if infeasible."""
    if fixed==0:
        if t<=x:return None
        lo=max(y+1,1+c) if terminal else y+1
    else:
        if t<=y or (terminal and t<1+c):return None
        lo=x+1
    W=L+x+y+2*c;e=int(terminal)
    if fixed==0:
        a=min(t,(W-2*t+2*e)//3)
        b=(W-3*t+e)//2
        if b>=max(lo,t+1):return b
        if a>=lo:return a
    else:
        a=min(t-1,(W-2*t+e)//3)
        b=(W-3*t+2*e)//2
        if b>=max(lo,t):return b
        if a>=lo:return a
    return None

def compressed(lengths,stats=None):
    """Exact (M,CL), arbitrary positive binary lengths."""
    L=tuple(sorted(lengths));m=len(L)
    assert all(t>=1 for t in L)
    if m==0:return 1,1
    if m==1:return L[0]//2+1,(L[0]+1)//2+1
    H=max(L);full=(1<<m)-1
    T=[min(H+1,(4<<((m-s)//2))+1) for s in range(m+1)]
    bestM=bestCL=0
    count=0
    for c in (0,1):
        table=defaultdict(dict)
        def put(mask,X,Y):
            t=T[mask.bit_count()]
            dest=table[mask]
            if X<=t and Y>dest.get((0,X),-1):dest[0,X]=Y
            if Y<=t and X>dest.get((1,Y),-1):dest[1,Y]=X
        put(0,0,0)
        for mask in range(full+1):
            if mask not in table:continue
            s=mask.bit_count()
            rem=[i for i in range(m) if not (mask>>i)&1]
            Rs=tuple(L[i]+c for i in rem)
            pairs={(t,z) if fixed==0 else (z,t) for (fixed,t),z in table.pop(mask).items()}
            count+=len(pairs)
            for x,y in pairs:
                ordinary=pure_tail(Rs,x,y)+1-c
                bestM=max(bestM,ordinary);bestCL=max(bestCL,ordinary)
                for j,i in enumerate(rem):
                    arm=L[i];nmask=mask|(1<<i);nt=T[s+1]
                    rest=Rs[:j]+Rs[j+1:]
                    bestCL=max(bestCL,pure_tail(rest,x,y,arm+c+1)+1-c)
                    U=(arm+c+x)//2
                    if U>x:
                        if y<=nt:put(nmask,U,y)
                        for X in range(x+1,min(U,nt)+1):put(nmask,X,y)
                    V=(arm+c+y)//2
                    if V>y:
                        if x<=nt:put(nmask,x,V)
                        for Y in range(y+1,min(V,nt)+1):put(nmask,x,Y)
                    for fixed,start in ((0,x),(1,y)):
                        for t in range(start+1,nt+1):
                            z=mixed_max(arm,c,x,y,t,fixed,False)
                            if z is not None:
                                X,Y=(t,z) if fixed==0 else (z,t)
                                put(nmask,X,Y)
                            z=mixed_max(arm,c,x,y,t,fixed,True)
                            if z is not None:
                                X,Y=(t,z) if fixed==0 else (z,t)
                                for R in rest:X=g(R,X)
                                bestCL=max(bestCL,X+Y+1-c)
    if stats is not None:stats['states']=count
    return bestM,bestCL

def brute_tail(Rs,x,y,bonus=None):
    v=-1
    for bits in product((0,1),repeat=len(Rs)):
        a,b=x,y
        for R,bit in zip(Rs,bits):
            if bit:a=g(R,a)
            else:b=g(R,b)
        if bonus is not None:b=(bonus+b)//2
        v=max(v,a+b)
    return v

def capacity_oracle(lengths):
    """Unrestricted capacity enumeration, no dominance or near-optimal bound."""
    L=tuple(lengths);m=len(L);H=max(L,default=0)
    bestM=bestCL=0
    for c in (0,1):
        states=[set() for _ in range(1<<m)];states[0].add((0,0))
        for mask,layer in enumerate(states):
            rem=[i for i in range(m) if not(mask>>i)&1]
            for x,y in layer:
                bestM=max(bestM,x+y+1-c);bestCL=max(bestCL,x+y+1-c)
                for i in rem:
                    arm=L[i];nm=mask|(1<<i)
                    for X in range(x+1,H+2):
                        if 2*X-x-c<=arm:states[nm].add((X,y))
                    for Y in range(y+1,H+2):
                        if 2*Y-y-c<=arm:states[nm].add((x,Y))
                    def left_finish(X,Y):
                        for a in sorted(L[j]+c for j in rem if j!=i):X=g(a,X)
                        return X+Y+1-c
                    for Y in range(max(y+1,1+c),H+2):
                        if 2*Y-y-c-1<=arm:bestCL=max(bestCL,left_finish(x,Y))
                    for X in range(x+1,H+2):
                        for Y in range(y+1,H+2):
                            cost=2*X+2*Y+min(X,Y)-x-y-2*c
                            if cost<=arm:states[nm].add((X,Y))
                            if Y>=1+c and cost-1-int(Y<=X)<=arm:
                                bestCL=max(bestCL,left_finish(X,Y))
    return bestM,bestCL

def main():
    from spider_boundary_agent28 import graph_oracle,partitions,boundary_data,boundary_decision
    from fractions import Fraction
    rng=Random(283001)
    for _ in range(3000):
        n=rng.randrange(0,13);Rs=tuple(sorted(rng.randrange(1,10**rng.randrange(1,8)) for _ in range(n)))
        x,y=(rng.randrange(0,10**rng.randrange(1,8)) for _ in range(2))
        bonus=None if rng.randrange(2) else rng.randrange(1,10**rng.randrange(1,8))
        a=pure_tail(Rs,x,y,bonus);b=brute_tail(Rs,x,y,bonus)
        assert a==b,(Rs,x,y,bonus,a,b)
    print('PASS 3000 independent pure-tail MITM comparisons',flush=True)
    graphs=gstates=dstates=0
    for n in range(0,13):
        for L in partitions(n):
            st={};a=compressed(L,st);b,ns=graph_oracle(L)
            assert a==b,(L,a,b)
            graphs+=1;gstates+=ns;dstates+=st.get('states',0)
    print(f'PASS {graphs} graph oracle instances, {gstates} graph states, {dstates} compressed DP states',flush=True)
    rng=Random(283001)
    for _ in range(180):
        L=tuple(rng.randrange(1,15) for _ in range(rng.randrange(2,7)))
        a=compressed(L);b=capacity_oracle(L)
        assert a==b,(L,a,b)
    print('PASS 180 unrestricted capacity-oracle comparisons',flush=True)
    rng=Random(283001)
    for _ in range(50000):
        c=rng.randrange(2);L=rng.randrange(1,151);x,y,t=(rng.randrange(0,160) for _ in range(3))
        fixed=rng.randrange(2);terminal=bool(rng.randrange(2));ok=[]
        for z in range(L+c+2):
            X,Y=(t,z) if fixed==0 else (z,t)
            if X>x and Y>y and (not terminal or Y>=1+c) and 2*X+2*Y+min(X,Y)-x-y-2*c-int(terminal)*(1+int(Y<=X))<=L:ok.append(z)
        a=mixed_max(L,c,x,y,t,fixed,terminal);b=max(ok,default=None)
        assert a==b,(L,c,x,y,t,fixed,terminal,a,b)
    print('PASS 50000 closed-form mixed transition comparisons',flush=True)
    rng=Random(283001)
    for _ in range(100):
        L=tuple(rng.randrange(10**60,10**61) for _ in range(rng.randrange(2,8)))
        M,CL=compressed(L);S=boundary_data(L)[-1]
        fs=int(S);assert fs-1<=M<=fs and fs<=CL<=int(S+Fraction(1,2)) and M<=CL<=M+1,(L,M,CL,S)
        for term,ans in ((False,M),(True,CL)):
            test=boundary_decision(L,term)
            if test is not None and len(L)>=3:assert (ans==test[0])==test[1]
    print('PASS 100 200-bit-length instances (analytic consistency, not independent exact oracle)',flush=True)

if __name__=='__main__':
    if len(sys.argv)>1:print(compressed(tuple(map(int,sys.argv[1:]))))
    else:main()
