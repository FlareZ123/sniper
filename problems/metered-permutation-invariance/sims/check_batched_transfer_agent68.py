#!/usr/bin/env python3
"""Independent literal-queue replay of every correlated-batch statistic."""
import itertools as it
import math
import os
import re
import subprocess
import sys
from functools import lru_cache

MASK64 = (1 << 64) - 1

def mix(x):
    x = (x + 0x9e3779b97f4a7c15) & MASK64
    x = ((x ^ (x >> 30)) * 0xbf58476d1ce4e5b9) & MASK64
    x = ((x ^ (x >> 27)) * 0x94d049bb133111eb) & MASK64
    return x ^ (x >> 31)

def subsets(X, k):
    return sorted(it.combinations(X,k),key=lambda s:sum(1<<x for x in s))

def partitions(X,b):
    if not b:
        yield ()
    else:
        for S in subsets(X,b[0]):
            for P in partitions(tuple(x for x in X if x not in S),b[1:]):
                yield (S,)+P

def all_states(n,b):
    return [p for O in subsets(tuple(range(n)),sum(b)) for p in partitions(O,b)]

def literal_prefix(n,Q):
    occ=set(); w=1
    for y in Q:
        assert y not in occ
        w *= next((z for z in range(y+1,n) if z not in occ),n)-y
        occ.add(y)
    return w

def raw_transfer(n,b,P,g,l,f):
    # Fix every age of the other groups to any arbitrary order. Their ages
    # cannot depart during this block, so they cannot affect continuation counts.
    qlist=[]
    for q in it.permutations(P[g]):
        Q=tuple(x for j,S in enumerate(P) for x in (q if j==g else S))
        first=sum(b[:g])+b[g]-l
        @lru_cache(None)
        def calc(A,h):
            if not h:
                Q2=[]; p=0
                for k in b:
                    Q2.append(tuple(sorted(A[p:p+k])));p+=k
                return f[tuple(Q2)]
            i=first+l-h
            occupied=set(A); total=0
            for preference in range(n):
                y=next((x for x in range(preference,-1,-1) if x not in occupied),None)
                if y is not None:
                    total+=calc(A[:i]+(y,)+A[i+1:],h-1)
            return total
        score=calc(Q,l)
        # Independent literal prefix weight, explicitly enumerate all hidden
        # chronological orders; do not use the implementation's adjacency table.
        opts=[list(it.permutations(P[(g+j)%len(b)])) for j in range(1,len(b))]
        weight=0
        for other in it.product(*opts):
            order=q[b[g]-l:]+sum(other,())+q[:b[g]-l]
            weight+=literal_prefix(n,order)
        qlist.append((score,weight))
    return qlist

def replay(n,b,sign,a,c,H,cap,exe):
    states=all_states(n,b);t=sum(b);d=n-t
    if sign:
        f={P:sign*(a-c*next(x for x in range(n) if x not in sum(P,()))) for P in states}
        lo=min(sign*a,sign*(a-c*t));hi=max(sign*a,sign*(a-c*t))
    else:
        f={P:mix(i+a)%201-100 for i,P in enumerate(states)};lo,hi=-100,100
    env=dict(os.environ,OMP_NUM_THREADS='2')
    out=subprocess.check_output([exe,str(n),str(sign),str(a),str(c),str(H),'1',*map(str,b)],env=env,text=True,stderr=subprocess.DEVNULL)
    rows=out.strip().splitlines();i=0;h=0;g=len(b)-1;positive=False
    while h<H and not positive:
        k=b[g]
        L=(n if lo<0 else d)**k*lo;U=(n if hi>0 else d)**k*hi;D=max(1,U-L);off=cap*L//D
        for l in range(1,k+1):
            raw=[raw_transfer(n,b,P,g,l,f) for P in states]
            mn=min(z for a0 in raw for z,w in a0);mx=max(z for a0 in raw for z,w in a0)
            dot=sum(z*w for a0 in raw for z,w in a0);mass=sum(w for a0 in raw for z,w in a0)
            assert mass==(n+1-t)*(n+1)**(t-1)
            expected=f'h={h+l} g={g} l={l} min={mn} max={mx} dot={dot} mass={mass}'
            assert rows[i]==expected,(rows[i],expected,n,b,sign)
            i+=1
            if mn>0 and sign:positive=True
        f={P:cap*min(z for z,w in row)//D for P,row in zip(states,raw)}
        lo=min(f.values());hi=max(f.values());h+=k
        expected=f'block H={h} qmin={lo} qmax={hi} off={off} D={D} visited={len(states)}'
        assert rows[i].startswith(expected+' seconds='),(rows[i],expected)
        i+=1;g=(g-1)%len(b)
    assert rows[i]==f'{"POSITIVE" if positive else "NO_CERTIFICATE"} H={h}'
    return len(states),h

def main():
    exe=sys.argv[1];cap=int(sys.argv[2])
    cases=[(3,(1,),0,7,0,4),(4,(2,),0,9,0,4),(5,(3,),0,23,0,6),
           (5,(2,1),-1,2,3,7),(5,(1,2),1,3,2,7),(5,(2,2),0,17,0,6),
           (6,(3,1),0,35,0,5),(6,(1,3),-1,3,3,6),(6,(2,2),-1,3,2,8),
           (6,(1,1,2),0,1,0,8),(6,(2,1,2),0,109,0,6),
           (6,(4,),0,5,0,5),(7,(3,2),1,5,2,5),(7,(2,3),0,47,0,5)]
    rows=steps=0
    for n,b,s,a,c,H in cases:
        N,h=replay(n,b,s,a,c,H,cap,exe);rows+=N*h;steps+=h
        print('PASS',n,b,s,a,c,H,'states',N,'steps',h,flush=True)
    print('ALL PASS',len(cases),'cases',steps,'steps',rows,'projected-state steps')
if __name__=='__main__':main()
