#!/usr/bin/env python3
"""Constructive check of the all-order K_{k+2}-e proof (no solver)."""
from itertools import combinations
from math import comb
import sys

def holes(S,q):
    pending=[]; zeros=[]
    for i in range(q):
        if i in S:pending.append(i)
        elif pending:pending.pop()
        else:zeros.append(i)
    assert len(zeros)==len(pending)+2
    a,b=zeros[-2:]
    assert (a-b)%2
    return (a,b) if a%2!=sum(S)%2 else (b,a)

def chain_signature(S,R):
    pending=[];Z=[];P=[]
    for i in R:
        if i in S:pending.append(i)
        elif pending:P.append((pending.pop(),i))
        else:Z.append(i)
    return frozenset(i for i,j in P),tuple(Z+pending)

def on_chain(base,free,a):
    assert 0<=a<=len(free)
    return base|frozenset(free[len(free)-a:])

def arc(x,y,q):
    return tuple((x+i)%q for i in range(1,(y-x)%q))

def covered(S,x,y,q):
    a,b=holes(S,q)
    return a==x or b==y

def predecessor(S,x,y,q):
    if covered(S,x,y,q):return None
    if x==y:
        R=tuple((x+i)%q for i in range(1,q))
        base,F=chain_signature(S,R)
        a=len(S)-len(base)
        assert a>0
        return on_chain(base,F,a-1)
    A=arc(x,y,q); B=arc(y,x,q)
    if (x-y)%2==0:
        A0,FA=chain_signature(S,A);B0,FB=chain_signature(S,B)
        t,l=len(FA),len(FB)
        a=len(S&A0.union(FA))-len(A0)
        b=len(S&B0.union(FB))-len(B0)
        def make(a,b):return on_chain(A0,FA,a)|on_chain(B0,FB,b)
        if t>l:return make(a-1,b)
        if l>t:return make(a,b-1)
        assert a+b==t and t%2
        j=0 if covered(make(0,t),x,y,q) else t
        assert covered(make(j,t-j),x,y,q)
        if a<j:return make(a,b-1)
        assert a>j
        return make(a-1,b)
    # Opposite parities. Reverse endpoint names if second arc empty.
    # Coverage always uses original x,y.
    if not B:A,B=B,A
    z,*B=B
    A0,FA=chain_signature(S,A);B0,FB=chain_signature(S,B)
    t,l=len(FA),len(FB)
    a=len(S&A0.union(FA))-len(A0)
    b=len(S&B0.union(FB))-len(B0)
    e=int(z in S)
    def make(a,b,e):
        return on_chain(A0,FA,a)|on_chain(B0,FB,b)|(frozenset([z]) if e else frozenset())
    if t>=l+3:return make(a-1,b,e)
    if l>=t+3:return make(a,b-1,e)
    if t==l+1:
        d=t
        C=make; i,j=a,b
    else:
        assert l==t+1
        d=l
        C=lambda i,j,e:make(j,i,e);i,j=b,a
    omitted=(d,0,0) if covered(C(d,0,0),x,y,q) else (d-1,0,1)
    assert covered(C(*omitted),x,y,q)
    P=[(h,d-h,0) for h in range(d,0,-1)]+[(h,d-1-h,1) for h in range(d)]
    pos=P.index((i,j,e));cut=P.index(omitted);assert pos!=cut
    nei=P[pos+1 if pos<cut else pos-1]
    lo=tuple(min(s,t) for s,t in zip((i,j,e),nei))
    return C(*lo)

def run(k):
    q=2*k+2; total=0; cases=0;minslack=10**100
    for x in range(1 if k%2 else 2):
        for y in range(q):
            R=[i for i in range(q) if i not in (x,y)]; seen=set()
            for T in combinations(R,k):
                S=frozenset(T);P=predecessor(S,x,y,q)
                if P is None:assert covered(S,x,y,q);continue
                assert len(P)==k-1 and P<S and P not in seen,(k,x,y,S,P)
                seen.add(P)
            cases+=1;total+=len(seen);minslack=min(minslack,comb(len(R),k-1)-len(seen))
    print('PASS k',k,'cases',cases,'distinct matched subsets',total,'minslack',minslack,flush=True)

if __name__=='__main__':
    for k in range(1,int(sys.argv[1])+1):run(k)
