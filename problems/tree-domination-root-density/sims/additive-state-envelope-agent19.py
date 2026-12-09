#!/usr/bin/env python3
"""Exact finite certificate for the all-order additive envelope and N>=105 cutoff."""
from fractions import Fraction as Q
from functools import lru_cache
import importlib.util
from pathlib import Path
spec=importlib.util.spec_from_file_location("state_replay",Path(__file__).with_name("effective-extremizers-agent19.py"))
state=importlib.util.module_from_spec(spec);spec.loader.exec_module(state)
f=lru_cache(None)(state.f)
trees,metrics=state.trees,state.metrics
poly,padd,pmul,rt=state.poly,state.padd,state.pmul,state.rt
P3,P4,P5,X5,X8,X10=state.P3,state.P4,state.P5,state.X5,state.X8,state.X10

def g(n):return {3:Q(2),4:Q(1),5:Q(2)}.get(n,5*f(n)/4)

def envelope(limit):
    S=[None]*(limit+1);B=S.copy();J=S.copy();L=S.copy()
    PP=[None]*(limit+1);QQ=PP.copy()
    L[1]=Q(1)
    PP[2]=[Q(1)]+[None]*limit;QQ[2]=[Q(0)]+[None]*limit
    for n in range(3,limit+1):
        if n<=14:
            ii=[(s,b) for t in trees(n) for typ,a,s,b in [metrics(t)] if typ==2]
            S[n]=max(s for s,b in ii);B[n]=max(b for s,b in ii);J[n]=max(s+b for s,b in ii)
            ls=[s for t in trees(n) for typ,a,s,b in [metrics(t)] if typ==3]
            L[n]=max(ls,default=None)
        else:
            # Largest II child a, with remaining child sizes <= a and total R.
            vals=[]
            for a in range(3,n):
                R=n-1-a;p=PP[a][R];q=QQ[a][R]
                if p is None:continue
                vals.append(min(S[a]*p+B[a],J[a]+S[a]*(p-1))+q)
            L[n]=min(max(vals),Q(9,4)*f(n-1))
            sm=Q(1);bm=g(n);jm=1+g(n)
            for m in range(1,n-1):
                if L[m] is None:continue
                F=f(m-1);lam=L[m]
                for b in range(n-m-1):
                    l=n-m-b-2
                    if b==1 or l==1:continue
                    if b==0:sb=1+F
                    elif b==2:sb=1+(lam+F)/2
                    else:sb=1+lam
                    bb=(1+lam)*f(l)
                    if l==2:sb=min(sb,Q(2))
                    sb=min(sb,f(n));bb=min(bb,g(n))
                    sm=max(sm,sb);bm=max(bm,bb);jm=max(jm,sb+bb)
            S[n]=min(sm,f(n));B[n]=min(bm,g(n));J[n]=min(jm,S[n]+B[n])
        # Exact unbounded knapsack: independent upper maxima of product and sum.
        pp=PP[n-1].copy();qq=QQ[n-1].copy()
        for t in range(n,limit+1):
            if pp[t-n] is not None:
                p=pp[t-n]*S[n];q=qq[t-n]+B[n]
                pp[t]=p if pp[t] is None else max(pp[t],p)
                qq[t]=q if qq[t] is None else max(qq[t],q)
        PP[n]=pp;QQ[n]=qq
    return S,B,J,L

def certify():
    S,B,J,L=envelope(193)
    assert all(L[n] is None or L[n]<=Q(5,4)*f(n-1)+7 for n in range(1,194))
    assert all(J[n]<=Q(5,4)*f(n)+7 for n in range(3,194))
    print("all rational state-envelope bounds through 193 passed")
    small=0
    for m in range(1,194):
        if L[m] is None or f(m-1)>=64:continue
        F,lam=f(m-1),L[m]
        for b in (0,2,3,4,5):
            sb=1+F if b==0 else (1+(lam+F)/2 if b==2 else 1+lam)
            assert sb+1+lam<=Q(5,4)*f(m+b+2)+7,(m,b)
            small+=1
    print("small II core inequalities:",small)
    e=Q(5,7*2**17);delta=Q(9,1000)
    assert 2+delta+407*e<Q(101,50)
    assert 693*e<Q(1,100)
    assert Q(101,50)*Q(101,100)*693+197<1612
    assert 1612*e<delta
    assert (Q(49,40)+256*e)*(1+delta)/Q(5,4)+1612*e<1
    assert (1+delta)*Q(4,5)*Q(32,15)<Q(7,4)
    cases=[(P5,),(P5,X10),(rt(P4,rt(())),),(rt(rt(X5)),),(rt(rt(X8)),),(P5,X5),(P5,X8)]
    for children in cases:
        p,q,t=(1,),(1,),(1,)
        for ch in children:
            a,b,c=poly(ch);d=padd(a,b);T=padd(d,c)
            v=next(i for i,x in enumerate(T) if x)
            p=pmul(p,d[v:]);q=pmul(q,b[v:]);t=pmul(t,T[v:])
        def ev(p):return sum(x*Q(1,16)**i for i,x in enumerate(p))
        lo=2*t[0]-ev(t)
        assert lo>0 and max(ev(p),ev(q))<2*lo
    print("seven core disk bounds passed")
    k=29;m=35
    assert 32*(k+1)*Q(1,2**k)<1
    assert 64*(k+1)*Q(1,2**k)+2**17*(k+1)**2*Q(1,2**(2*k))<1
    assert 2**19*(m+1)**2*Q(1,2**m)<m
    print("N>=105 exact threshold arithmetic passed")
if __name__=="__main__":certify()
