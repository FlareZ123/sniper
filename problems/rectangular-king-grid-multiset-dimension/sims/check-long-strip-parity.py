#!/usr/bin/env python3
"""Finite regression test for the analytic long-strip constructions."""

def construct(h,n):
    L=h-1; g=L if L%2 else L-1; B=n-1
    assert h>=5 and B>=3*g
    k,t=divmod(B,g)
    zero=t==0
    if zero: k-=1; t=g
    S=[(i*g,0 if i%2==0 else L) for i in range(k+1)]
    def add(x,y):
        S.append((k*g+x,y if k%2==0 else L-y))
    if not zero and t%2: add(t,t)
    elif L%2==0: add(t,L);add(t,L-1)
    elif zero: add(t-2,L-1);add(t,L)
    else: add(t-1,L-1);add(t,L)
    return S

def verify(h,n,S):
    L=h-1; g=L if L%2 else L-1
    k,t=divmod(n-1,g)
    expect=k+2+int(t>0 and t%2==0)
    assert len(set(S))==len(S)==expect
    assert all(0<=a<n and 0<=b<h for a,b in S)
    seen={}
    for x in range(n):
        for y in range(h):
            p=tuple(sorted(max(abs(x-a),abs(y-b)) for a,b in S))
            assert p not in seen,(h,n,S,seen.get(p),(x,y),p)
            seen[p]=(x,y)

if __name__=='__main__':
    count=0
    for h in range(5,41):
        g=h-1 if h%2==0 else h-2
        for B in range(3*g,6*g+1):
            verify(h,B+1,construct(h,B+1)); count+=1
    print('Verified',count,'explicit constructions (not a proof of the lower bound).')
