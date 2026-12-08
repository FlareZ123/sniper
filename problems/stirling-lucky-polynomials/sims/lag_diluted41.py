#!/usr/bin/env python3
"""Exact diagnostics of the clipped-lag transport, building on literal A41 moves."""
from fractions import Fraction as Q
from itertools import product
from reserve_lower_tail41 import bound,place,moves,states,count

def clip(D,R,m,r,x):
    return min(m,bound(D+R,m-D,r,x))

def check_local():
    shift=transport=0
    for m in range(1,28):
        for D in range(m):
            for R in range(7):
                for r in range(R+1):
                    for x in range(m+1):
                        b=clip(D,R,m,r,x)
                        assert x<=b<=m
                        if x>=m-D:assert b==m
                        assert b+1<=clip(D,R,m+1,r,x+1)
                        shift+=1
                        if r and (m+D+R+r+x)%31==0:
                            # Worst source row count after growth, exact interval transport.
                            rows=place(D+R,m+1-D,r,x+1,b+1)
                            for y,row in enumerate(rows,1):
                                for j,w in row:assert j<=y<=clip(D,R,m+1,r-1,j)
                            transport+=1
    return shift,transport

def cap(m,sig,D,R):
    c=Q(1)
    for s,A in enumerate(sig,m+1):
        if A:c*=Q(s+R,s-D)
    return c

def check_suffixes():
    checks=flips=0
    for m in range(1,6):
        for x in states(m):
            for z in states(m):
                if any(a>b for a,b in zip(x,z)):continue
                for D in range(m):
                    for sig in product((False,True),repeat=4):
                        r=sum(sig)
                        for R in (r,r+2):
                            if not all(b<=clip(D,R,m,r,a) for a,b in zip(x,z)):continue
                            assert count(z,sig)<=cap(m,sig,D,R)*count(x,sig)
                            checks+=1
            t=m+1
            for sig in product((False,True),repeat=3):
                R=sum(sig)
                for q0 in range(1,x[0]+2):
                    D=t-q0
                    for y in range(q0,x[0]+2):
                        a=moves(x,True)[y-1]
                        for b in moves(x,False):
                            assert all(v<=w<=clip(D,R,t,R,v) for v,w in zip(a,b))
                            assert count(b,sig)<=cap(t,sig,D,R)*count(a,sig)
                            flips+=1
    return checks,flips

def check_word_flip():
    checks=0
    for n in range(2,10):
        for rest in product((False,True),repeat=n-1):
            w=(True,)+rest; H=count((),w);j=0
            for t,A in enumerate(w,1):
                j=0 if A else j+1
                if A:continue
                q0=(j+1)//2;D=t-q0;R=sum(w[t:]);C=j+2-q0
                rhs=Q(C,2*(t-1))*H/cap(t,w[t:],D,R)
                u=w[:t-1]+(True,)+w[t:]
                assert count((),u)>=rhs
                checks+=1
    return checks

if __name__=='__main__':
    print('Clipped-lag shifts and literal interval transports:',check_local(),flush=True)
    print('Clipped-lag suffix and initial flip comparisons:',check_suffixes(),flush=True)
    print('Exact sign-word flip ratios:',check_word_flip(),flush=True)
