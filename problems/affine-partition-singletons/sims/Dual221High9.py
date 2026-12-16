#!/usr/bin/env python3
"""Exact line-composition certificates for mass221 plane-blocking C-functions.
Generate (SciPy+NumPy): python Dual221High9.py generate 26 cert26.jsonl
Replay (NumPy only):   python Dual221High9.py verify 26 cert26.jsonl
Repeat for e=27,28,29,30. A solver failure is NOT an exclusion.
"""
import os
os.environ['OPENBLAS_NUM_THREADS']='1'
os.environ['OMP_NUM_THREADS']='1'
from math import comb
from itertools import combinations_with_replacement
from collections import Counter
import json, sys
import numpy as np

P,K,L=17,13,307
def energy0(e,rmin):
    return 17*K*(K-1)-rmin*18*K-17*(17-K+rmin)*e

def histograms(e,rmin=1,jmax=12):
    a=K-rmin; W=18*K+17*e
    E0=energy0(e,rmin); Emax=E0+17*jmax
    H=[0]*(a+1)
    def rec(i,w,E):
        if i==a:
            if w%a or (E-E0)%34:return
            H[a]=w//a
            if sum(H)<=L:yield tuple(H[1:]),E
            return
        cost=i*(a-i)
        for h in range(min(w//i,(Emax-E)//cost)+1):
            H[i]=h
            yield from rec(i+1,w-i*h,E+cost*h)
    yield from rec(1,W,0)

def feasible_j(H,E,e,rmin=1,jmax=12):
    d=(E-energy0(e,rmin))//17
    for J in range(0,jmax+1,2):
        S=J-d
        if S<0:continue
        if sum(H)+S//2<K+e+(34 if J else 17):continue
        yield J,S

def mincost(n,caps,costs):
    s=0
    for i in sorted(range(len(caps)),key=lambda i:costs[i]):
        k=min(caps[i],n);s+=k*costs[i];n-=k
    return s if n==0 else None

def star(H,E,e,rmin=1):
    a=K-rmin; I=sum(H[:-1]);F=H[-1]
    inv=pow(a,-1,17)
    n=[(K-i)*inv%17 for i in range(a)]
    ts=[(i+a*n[i]-K)//17 for i in range(a)]
    assert 2<=n[0]<=16 and all(1<=x<=16 for x in n[1:])
    V=e*(e-1)-(E-energy0(e,rmin))//17
    T=K+18*e
    if V<0:return False
    # Retain all histograms potentially containing a full intermediate line.
    if I>=18 and sum(h for i,h in enumerate(H[:-1],1)
                     if max(0,35-I)*n[i]<=F)>=18:return True
    Cmin=max(1,34-I) if I<27 else 0
    Cmax=min(L,comb(F,2)//comb(n[0],2),
             T//ts[0] if ts[0]>0 else L,
             V//(ts[0]*(ts[0]-1)) if ts[0]>1 else L)
    caps=[h*min(18,F//n[i]) for i,h in enumerate(H[:-1],1)]
    costs=[[t*(t-1) for t in ts[1:]],ts[1:],
           [comb(x,2) for x in n[1:]],n[1:]]
    budgets=[V,T,comb(F,2),18*F]
    clean=[ts[0]*(ts[0]-1),ts[0],comb(n[0],2),n[0]]
    Cmin=max(Cmin,L-18*I)
    for C in range(Cmin,Cmax+1):
        R=max(0,2*(L-C)-18*I)
        if R>sum(caps):continue
        if all((v:=mincost(R,caps,c)) is not None and v+C*d<=b
               for c,b,d in zip(costs,budgets,clean)):return True
    return False

def candidates(e,rmin=1):
    a=b=0;out=[]
    for H,E in histograms(e,rmin):
        a+=1
        if not list(feasible_j(H,E,e,rmin)):continue
        b+=1
        if star(H,E,e,rmin):out.append((H,E))
    print('histograms / point / star',e,a,b,len(out),flush=True)
    if rmin==1 and e in (26,27,28,29,30):
        assert (a,b,len(out))=={26:(144268,7817,6211),
          27:(23274,332,267),28:(2584,3,2),29:(154,0,0),30:(3,0,0)}[e]
    return out

def instance(H):
    weights=[i for i in range(1,len(H)+1) if H[i-1]]
    h=[H[i-1] for i in weights];cols=[]
    def rec(j,left,res,row):
        if j==len(h)-1:
            v=(K-res)*pow(weights[j],-1,17)%17
            for n in range(v,min(left,h[j])+1,17):cols.append(row+[n])
            return
        for n in range(min(left,h[j])+1):
            rec(j+1,left-n,res+weights[j]*n,row+[n])
    rec(0,18,0,[])
    A=np.array(cols,dtype=np.int64).reshape(-1,len(h))
    h=np.array(h,dtype=np.int64)
    pairs=list(combinations_with_replacement(range(len(h)),2))
    C=np.column_stack([np.ones(len(A),dtype=np.int64),A]+[
      A[:,i]*(A[:,i]-1)//2 if i==j else A[:,i]*A[:,j] for i,j in pairs])
    b=np.array([307,*list(18*h),*[int(h[i]*(h[i]-1)//2 if i==j else h[i]*h[j])
                                 for i,j in pairs]],np.int64)
    return C,b

def solve(C,b):
    from scipy.optimize import linprog
    if not len(C):return [-1]+[0]*(len(b)-1)
    scale=np.maximum(1,np.maximum(np.max(C,axis=0),b/307))
    r=linprog(b/scale,A_ub=-C/scale,b_ub=np.zeros(len(C)),
              bounds=[(-1,1)]*len(b),method='highs')
    if not r.success or r.fun>=-1e-8:raise RuntimeError('No certificate')
    for s in (1000,10000,100000,1000000,10000000):
        v=np.rint(s*r.x/scale).astype(np.int64)
        v[0]+=max(0,-int(np.min(C@v)))
        if int(b@v)<0:return v.tolist()
    raise RuntimeError('Integer rounding failed')

def check(C,b,y):
    assert len(y)==len(b) and all(type(v) is int for v in y)
    assert sum(abs(v) for v in y)*307**2<2**62
    v=np.array(y,np.int64)
    assert not len(C) or np.min(C@v)>=0
    score=int(b@v);assert score<0
    return score

def main():
    assert __debug__,'do not disable assertions'
    mode,e,path,*more=sys.argv[1:];e=int(e);rmin=int(more[0]) if more else 1
    data=candidates(e,rmin);cols=0;lo=None;hi=None;mx=0
    if mode=='generate':
        with open(path,'w') as f:
            for i,(H,E) in enumerate(data,1):
                C,b=instance(H);y=solve(C,b);s=check(C,b,y)
                f.write(json.dumps([H,E,y,len(C),s])+'\n')
                if i%100==0:print('certified',i,flush=True)
                cols+=len(C);lo=s if lo is None else min(lo,s)
                hi=s if hi is None else max(hi,s);mx=max(mx,max(map(abs,y)))
    elif mode=='verify':
        with open(path) as f:
            for (H,E),line in zip(data,f,strict=True):
                HH,EE,y,n,s=json.loads(line);assert HH==list(H) and EE==E
                C,b=instance(H);assert n==len(C) and check(C,b,y)==s
                cols+=n;lo=s if lo is None else min(lo,s)
                hi=s if hi is None else max(hi,s);mx=max(mx,max(map(abs,y)))
    else:raise ValueError(mode)
    print('exact PASS',e,len(data),'columns',cols,'score range',lo,hi,'max coefficient',mx)

if __name__=='__main__':main()
