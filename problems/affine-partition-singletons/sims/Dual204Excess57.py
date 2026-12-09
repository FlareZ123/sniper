#!/usr/bin/env python3
"""Mass 204, PG(2,17) weighted dual excess exclusion. Exact certificate checks.
Generator needs NumPy and SciPy; replay of JSONL certificates needs only NumPy.
Run: python Dual204Excess57.py generate 11 12 certificates.jsonl
     python Dual204Excess57.py verify 11 12 certificates.jsonl
"""
import os
os.environ['OPENBLAS_NUM_THREADS']='1'
os.environ['OMP_NUM_THREADS']='1'
from math import comb
from itertools import combinations_with_replacement
from collections import Counter
import json, sys
import numpy as np

def histograms(e,jmax):
    W=216+17*e; B=1596-136*e
    def rec(i,w,E,h):
        if i==9:
            if w%9==0 and (E-B)%34==0: yield h,w//9,E
            return
        c=i*(9-i)
        for n in range(min(w//i,(B+17*jmax-E)//c)+1):
            yield from rec(i+1,w-i*n,E+c*n,h+(n,))
    yield from rec(1,W,0,())

def point_ok(h,F,E,e,jmax):
    d=(E-(1596-136*e))//17
    return any(J-d>=0 and (J==0 or sum(h)+F+(J-d)//2>=46+e)
               for J in range(0,jmax+1,2))
NS=tuple(2*(12-i)%17 for i in range(1,9))
TS=tuple((i+9*n-12)//17 for i,n in enumerate(NS,1))
def star_ok(h,F,E,e):
    I=sum(h)
    if I>=18 and sum(a for a,n in zip(h,NS) if (35-I)*n<=F)>=18:return True
    V=e*(e-1)+(1596-136*e-E)//17; T=12+18*e
    Cmin=0 if I>=27 else max(1,34-I)
    cap=[a*(F//n) for a,n in zip(h,NS)]
    for C in range(Cmin,min(comb(F,2)//21,T//3,V//6)+1):
        L=max(0,2*(307-C)-18*I)
        if L>sum(cap): continue
        def lb(cost):
            todo,s=L,0
            for i in sorted(range(8),key=lambda j:cost[j]):
                z=min(todo,cap[i]);s+=z*cost[i];todo-=z
            assert todo==0
            return s
        if lb([t*(t-1) for t in TS])+6*C>V:continue
        if lb(TS)+3*C>T:continue
        if lb([comb(n,2) for n in NS])+21*C>comb(F,2):continue
        return True
    return False

def candidates(e,jmax):
    total=point=0; out=[]
    for h,F,E in histograms(e,jmax):
        total+=1
        if not point_ok(h,F,E,e,jmax):continue
        point+=1
        if star_ok(h,F,E,e):out.append((list(h),F,E))
    print('histograms / point / star',total,point,len(out),flush=True)
    return out

def all_columns():
    out=[]
    def rec(i,left,w,h):
        if i==9:
            for a in range((2*(12-w))%17,left+1,17):out.append(h+[a])
            return
        for a in range(left+1):rec(i+1,left-a,w+i*a,h+[a])
    rec(1,18,0,[])
    X=np.array(out,np.int16)
    assert len(X)==275695
    return X

def features(A):
    A=A.astype(np.int64,copy=False)
    return np.column_stack([np.ones(len(A),dtype=np.int64),A]+[
        A[:,i]*(A[:,i]-1)//2 if i==j else A[:,i]*A[:,j]
        for i,j in combinations_with_replacement(range(A.shape[1]),2)])

CACHE = {}
def instance(X,z):
    h,F,E=z;H=np.array(h+[F],np.int16)
    active=H>0; key=tuple(active)
    if key not in CACHE:CACHE[key]=X[(X[:,~active]==0).all(axis=1)][:,active]
    Z=CACHE[key]; A=Z[(Z<=H[active]).all(axis=1)]; C=features(A)
    H=H[active].astype(np.int64)
    b=np.array([307,*list(18*H),*[H[i]*(H[i]-1)//2 if i==j else H[i]*H[j]
          for i,j in combinations_with_replacement(range(len(H)),2)]],np.int64)
    return C,b

def check(C,b,y):
    assert len(y)==len(b) and all(type(v) is int for v in y)
    # Conservative exact int64 overflow bound, including b (global pair counts).
    assert sum(abs(v) for v in y)*307**2<2**62
    v=np.array(y,np.int64)
    assert not len(C) or np.min(C@v)>=0
    score=int(b@v); assert score<0
    return score

def solve(C,b):
    from scipy.optimize import linprog
    if not len(C):return [-1]+[0]*(len(b)-1)
    scale=np.maximum(1,np.maximum(np.max(C,axis=0),b/307))
    r=linprog(b/scale,A_ub=-C/scale,b_ub=np.zeros(len(C)),bounds=[(-1,1)]*len(b),method='highs')
    if not r.success or r.fun>=-1e-7: raise RuntimeError('No certificate found: '+str(r.message))
    for s in (1000,10000,100000,1000000,10000000):
        v=np.rint(s*r.x/scale).astype(np.int64)
        v[0]+=max(0,-int(np.min(C@v)))
        if int(b@v)<0:return v.tolist()
    raise RuntimeError('Integer rounding failed')

def main():
    mode,e,jmax,path=sys.argv[1:];e=int(e);jmax=int(jmax)
    data=candidates(e,jmax); X=all_columns()
    if mode=='generate':
        with open(path,'w') as f:
            for i,z in enumerate(data,1):
                C,b=instance(X,z); y=solve(C,b); score=check(C,b,y)
                f.write(json.dumps([z,y,len(C),score])+'\n');f.flush()
                if i%100==0:print('certified',i,flush=True)
    elif mode=='verify':
        n=0; total=0; hi=None; lo=None; mx=0
        with open(path) as f:
            for z,line in zip(data,f,strict=True):
                zz,y,k,s=json.loads(line);assert list(z)==zz
                C,b=instance(X,z); assert len(C)==k and check(C,b,y)==s
                total+=k;n+=1;hi=s if hi is None else max(hi,s);lo=s if lo is None else min(lo,s)
                mx=max(mx,max(map(abs,y)))
        print('exact PASS',n,'columns',total,'scores',lo,hi,'max coefficient',mx)
    else: raise ValueError(mode)

if __name__=='__main__':main()
