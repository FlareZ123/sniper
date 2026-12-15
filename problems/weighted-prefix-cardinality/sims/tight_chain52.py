#!/usr/bin/env python3
"""Finite diagnostics for the analytic tight-chain reservoir theorem."""
from itertools import product
from math import comb

def compatible(v,w,S):
    if v==w:return False
    a,b=abs(v[0]-w[0]),abs(v[1]-w[1])
    return (a!=0 and a not in S) or b in S

def max_clique(V,S):
    n=len(V)
    adj=[sum(1<<j for j,w in enumerate(V) if compatible(v,w,S)) for v in V]
    best=0
    def visit(P,count):
        nonlocal best
        best=max(best,count)
        while P and count+P.bit_count()>best:
            bit=P&-P;P^=bit
            visit(P&adj[bit.bit_length()-1],count+1)
    visit((1<<n)-1,0)
    return best

def check_cuts():
    cases=0
    for d in range(2,8):
        for mode in range(3):
            if mode and d<3:continue
            if mode==0:H=[(0,1)]+[(i,0) for i in range(1,d)]
            else:
                H=[(0,0),(1,1)]+[(i,0) for i in range(2,d)]
                if mode==2:H.append((0,d))
            start=d+(mode==2)
            for upper in range(start,2*d):
                free=range(d+(mode==2),upper+1)
                for bits in product((False,True),repeat=len(free)):
                    S=({d} if mode==2 else set())|{s for s,b in zip(free,bits) if b}
                    assert all(compatible(v,w,S) for i,v in enumerate(H) for w in H[:i])
                    V=[(i,s-i) for s in range(start+1,upper+1) for i in range(s+1)
                       if all(compatible((i,s-i),w,S) for w in H)]
                    assert max_clique(V,S)<=upper-start+1,(d,mode,upper,S,V)
                    cases+=1
    return cases

def check_stock():
    states={(0,1,0)}
    visits=0
    for j in range(1,11):
        nxt=set()
        for x,y,C in states:
            for c in range((0 if j==1 else j-C)+1):
                A,B=x+1,y+x
                singles=max(0,c-B//2)
                assert singles<=A
                a,b=A-singles,B-2*(c-singles)
                D=C+c
                assert min(a,b)>=0 and a>=max(1,j-2)
                assert a<=j and D<=j
                if j>=4:assert a+b+2*D>=7+(j-2)*(j-1)//2
                nxt.add((a,b,D));visits+=1
        states=nxt
    for t in range(21,10001):
        assert 2*(7+comb(t-1,2))>=18*t+11
        assert 2*(7+comb(t-1,2))>=18*t+4
        assert 2*(t-2)>=11
    for k in range(22,10001):
        assert 2*(7+comb(k-1,2))>=18*k+18
    return visits,len(states)

if __name__=='__main__':
    assert check_cuts()==1216
    assert check_stock()==(796,50)
    print('PASS: 1216 exact cut-clique cases; 796 stock transitions, 50 final states; freeze arithmetic')
