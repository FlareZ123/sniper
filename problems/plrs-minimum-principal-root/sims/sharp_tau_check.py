#!/usr/bin/env python3
"""Exact small-L verification of sharp early-failure threshold.
The relaxed cost uses a rational lower bracket for the candidate root.
"""
from functools import lru_cache
from math import comb
import sys
Q=10**12

def params(L):
    A=L*(L-1)//2
    t=1 if A%2 else 2
    a=(A+2-t)//2
    lo,hi=Q,3*Q
    def f(p):
        return (p-Q)*p**(L-1)-(a*p+t*Q)*Q**(L-1)
    while hi-lo>1:
        m=(lo+hi)//2
        if f(m)<=0:lo=m
        else:hi=m
    assert f(lo)<=0<f(hi)
    # rho <= tau => weight using lo <= tau, with c1=1 and
    # (tau-1)tau^(L-1)=a*tau+t <= a*hi/Q+t.
    cap=a*hi+t*Q
    w={i:Q*lo**(L-i)//Q**(L-i) for i in range(2,L+1)}
    return a,t,cap,w,lo,hi

def first(c, stop):
    L=len(c); h=[]; b=[]; total=0; seen=set();S=sum(c)
    for n in range(stop):
        v=int(n<L)+sum(a*h[n-j] for j,a in enumerate(c,1) if j<=n)
        bn=1+total-v
        if bn<0:return n,bn
        h.append(v);b.append(bn);total+=v
        if n>=L-1:
            st=tuple(b[-L:])
            if S<=L+1 or min(st)>0 or st in seen:return None,0
            seen.add(st)
    return -1,0

def check(L):
    a,t,C,w,lo,hi=params(L)
    canon=[1]+[0]*(L-3)+[a,t]
    count=0;earlies=[];late=[];unresolved=[];classification=[]
    def rec(c,rem):
        nonlocal count
        i=len(c)+1
        if i>L:
            count+=1
            n,b=first(c,1000)
            if n==-1:unresolved.append(c)
            elif n is not None and n<=L:
                earlies.append((c,n,b))
            elif n is not None and n!=L+1:late.append((c,n,b))
            # formula for b_(L+1) if only late support; see manuscript.
            f=1+L*(L+1)//2-2*(c[-1]+c[-2])+sum(c[i-1]*(L+1-i-3)*(L+1-i+1)*(L+1-i+2)//6 for i in range(2,L-1))
            if (n is not None and n!= -1 and c!=canon) != (f<0):classification.append((c,n,f))
            return
        for x in range(int(i==L),rem//w[i]+1):
            if i<L and rem-x*w[i]<w[L]:break
            rec(c+[x],rem-x*w[i])
    rec([1],C)
    print(L,'a,t',a,t,'vectors',count,'earlies',len(earlies),earlies[:12],'late',len(late),late[:5],'unresolved',len(unresolved),'classification_mismatch',len(classification),classification[:5],flush=True)
    assert not unresolved
    if L==4:
        assert earlies==[([1,0,j,8-2*j],4,-1) for j in range(4)]
        assert late==[([1,1,0,4],6,-1)]
        assert classification==[([1,1,0,4],6,3)]
    else:
        assert earlies==[(canon,L,-1)]
        assert not late and not classification
    expected={4:26,5:68,6:206,7:629,8:1996,9:6288,10:19484,11:62702,12:208360,13:682950}
    if L in expected: assert count==expected[L]
    return earlies,late,unresolved,classification
if __name__=='__main__':
    for L in range(int(sys.argv[1]) if len(sys.argv)>1 else 4,int(sys.argv[2]) if len(sys.argv)>2 else 14):check(L)
