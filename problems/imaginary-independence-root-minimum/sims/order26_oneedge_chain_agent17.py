#!/usr/bin/env python3
"""Exact integer prefix-chain separation for one-edge covers at N outside vertices."""
from functools import lru_cache
from itertools import product
from pathlib import Path
import argparse,json,time
import numpy as np
import private2 as P
B=P.B;C=B.C
B.poly=lru_cache(None)(B.poly)
CAP=86

def cases(N):
    return [(a,b,c,N-a-b-c) for a in range(N+1) for b in range(N-a+1)
            for c in range(b,N-a-b+1) if a+c<=N-2]

@lru_cache(None)
def residue(j,a,b,c,d):
    return tuple(C(6,j)*sum(v) for v in zip(B.poly(a+b,7-j),B.poly(a+c,7-j),B.poly(a+b+c+d,6-j)))

def data(N,T):
    shape=tuple(t+1 for t in T);W=np.indices(shape,dtype=np.int64);a,b,c,d=W;S=a+b+c+d
    allowed=[];vec=[]
    for j in range(7):
        ok=(a+b<=N-8+j)&(a+c<=N-8+j)
        if j<6:ok=ok&(S<=N-7+j)
        else:ok=ok&(S==N)
        if j==0:ok=ok&(a==0)
        allowed.append(ok);V=np.zeros((*shape,5),dtype=np.int64)
        for w in product(*(range(t+1) for t in T)):
            if ok[w]:V[w][:4]=residue(j,*w)
        if j==5:V[...,4]=-6*S
        if j==6:V[...,4]=8*N-2*T[0]-T[1]-T[2]-CAP
        vec.append(V)
    return shape,allowed,vec

def dp(dat,w,chain=False):
    shape,allowed,vec=dat;w=np.asarray(w,dtype=np.int64);assert w[4]>=0
    bound=sum(sum(int(np.max(np.abs(v[...,i])))*abs(int(w[i])) for i in range(5)) for v in vec)
    assert bound<10**17
    inf=np.int64(10**18);costs=[np.sum(v*w,axis=-1,dtype=np.int64) for v in vec]
    d=np.where(allowed[0],costs[0],inf);states=[]
    for j in range(1,7):
        if chain:
            idx=np.arange(d.size,dtype=np.int64).reshape(shape);q=d.copy()
            for ax in range(4):
                z=np.moveaxis(q,ax,0);iz=np.moveaxis(idx,ax,0)
                for i in range(1,z.shape[0]):
                    take=z[i-1]<z[i];z[i]=np.where(take,z[i-1],z[i]);iz[i]=np.where(take,iz[i-1],iz[i])
            states.append(idx)
        else:
            q=d
            for ax in range(4):q=np.minimum.accumulate(q,axis=ax)
        d=np.where(allowed[j],q+costs[j],inf)
    end=tuple(s-1 for s in shape);ans=int(d[end])
    if not chain:return ans
    assert ans<10**17
    cur=end;path=[cur]
    for j in reversed(range(6)):
        cur=tuple(int(x) for x in np.unravel_index(states[j][cur],shape));path.append(cur)
    path=path[::-1];v=sum((vec[j][x] for j,x in enumerate(path)),np.zeros(5,dtype=np.int64));assert int(v@w)==ans
    return ans,tuple(map(int,v)),path

def find(dat,bank,limit=80):
    from scipy.optimize import linprog
    shape,allowed,vec=dat
    for w in bank:
        gap=dp(dat,w)
        if gap>0:return w,gap
    scales=np.asarray([max(1,sum(int(np.max(np.abs(v[...,i]))) for v in vec)) for i in range(5)],dtype=np.float64)
    rows=[];seen=set();_,v,_=dp(dat,(0,0,0,0,0),True);rows.append(v);seen.add(v)
    for it in range(1,limit+1):
        A=np.column_stack([-np.array(rows,dtype=float)/scales,np.ones(len(rows))]);c=np.array([0.,0.,0.,0.,0.,-1.])
        a=linprog(c,A_ub=A,b_ub=np.zeros(len(rows)),bounds=[(-1.,1.)]*4+[(0.,1.),(None,None)],method='highs')
        if a.status!=0 or a.x[-1]<=1e-12:return None,0
        for scale in (10**8,10**11,10**14):
            ww=tuple(map(int,np.rint(a.x[:5]*scale/scales)));gap,v,_=dp(dat,ww,True)
            if gap>0:return ww,gap
            if v not in seen:seen.add(v);rows.append(v);break
        else:return None,0
    return None,0

def generate(N,certdir):
    ts=cases(N);bank=[];closed=0;surv=[];entries=[{'N':N,'count':len(ts)}]
    for T in sorted(ts,key=lambda t:(-sum(x*x for x in t),t)):
        w,g=find(data(N,T),bank)
        if w is not None:
            if w not in bank:bank.insert(0,w)
            closed+=1;entries.append({'T':T,'w':w,'gap':g})
        else:surv.append(T);entries.append({'T':T,'open':True})
    entries.append({'complete':True,'closed':closed,'open':len(surv)})
    (certdir/f'edgechain_{N}.jsonl').write_text(''.join(json.dumps(x)+'\n' for x in entries))

def verify(N,certdir):
    entries=[json.loads(s) for s in (certdir/f'edgechain_{N}.jsonl').read_text().splitlines()]
    ts=cases(N);assert entries[0]=={'N':N,'count':len(ts)}
    seen=set();closed=0;op=[]
    for c in entries[1:-1]:
        T=tuple(c['T']);assert T in ts and T not in seen;seen.add(T)
        if c.get('open'):op.append(T);continue
        w=tuple(c['w']);assert len(w)==5 and all(isinstance(v,int) for v in w) and w[4]>=0
        assert dp(data(N,T),w)==c['gap']>0;closed+=1
    assert seen==set(ts) and entries[-1]=={'complete':True,'closed':closed,'open':len(op)}
    print('EXACT EDGE CHAIN',N,len(ts),closed,len(op),flush=True);return op

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('N',nargs='+',type=int);ap.add_argument('--certdir',type=Path,default=Path('.'));ap.add_argument('--generate',action='store_true');a=ap.parse_args();a.certdir.mkdir(exist_ok=True,parents=True)
    for N in a.N:
        if a.generate:generate(N,a.certdir)
        verify(N,a.certdir)
