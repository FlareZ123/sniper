#!/usr/bin/env python3
"""Find integer dual certificates. SciPy only proposes weights; exact replay decides."""
import os
os.environ.setdefault('OPENBLAS_NUM_THREADS','1')
os.environ.setdefault('OMP_NUM_THREADS','1')
import numpy as np
from scipy.optimize import linprog
from multiprocessing import Pool
import time, json,gzip,sys
from pathlib import Path
from one_marker_relax_agent52 import *


def search(task):
    h,prof,br=task
    O=options(h,prof,br)
    if O is None:return task,'structural',None
    slots,rows,guard=O
    if not capok(h,slots,rows):return task,'cap',None
    fam=families(h);q=(h-1)//2
    active=[(n,r) for n,r in zip(slots,rows) if n]
    nr=h-1;nf=len(fam);nc=nr+nf+1+5
    mat=[];typ=[]
    ds=np.array([denominator(q,f) for f in fam],dtype=float)
    ranks=np.arange(3,h+2)
    for k,(n,row) in enumerate(active):
        for cap,side,na,nb,e,bal,gs in row:
            fs=np.array([sample_numerator(q,side,na,nb,e,*f) for f in fam])/ds
            mat.append(np.concatenate([cap>=ranks,fs,[gs],bal]))
            typ.append(k)
    mat=np.array(mat,dtype=float);typ=np.array(typ)
    ntyp=len(active);D=np.zeros((len(mat),ntyp));D[np.arange(len(mat)),typ]=-1
    A=np.hstack([mat,D]);R=np.zeros(len(A))
    # All weights except balances nonnegative. Normalize sum of inequality weights<=1.
    # Bound signed balance multipliers (normalization can always be scaled down).
    norm=np.zeros(nc+ntyp);norm[:nr+nf+1]=1
    A=np.vstack([A,norm]);R=np.r_[R,1.]
    obj=np.r_[-(h+2-ranks),-np.ones(nf),0.,np.zeros(5),[n for n,_ in active]]
    bounds=[(0,None)]*(nr+nf)+[(0,None) if guard else (0,0)]+[(-1,1)]*5+[(None,None)]*ntyp
    res=linprog(obj,A_ub=A,b_ub=R,bounds=bounds,method='highs',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
    if not res.success or res.fun>=-1e-9:return task,'open',None
    for scale in (10**5,10**7,10**9,10**11):
        w=[int(round(x*scale)) for x in res.x[:nc]]
        w[:nr+nf+1]=[max(0,x) for x in w[:nr+nf+1]]
        if not guard:w[nr+nf]=0
        sw=[list(f)+[weight] for f,weight in zip(fam,w[nr:nr+nf]) if weight]
        cert=[w[:nr],sw,w[nr+nf],w[nr+nf+1:nc]]
        if exact_gap(h,slots,rows,guard,cert)<0:
            return task,'integer',shrink(h,slots,rows,guard,cert)
    return task,'unrounded',float(res.fun)


def shrink(h,slots,rows,guard,cert):
    from math import gcd
    rw,sw,gw,bw=cert
    g=gcd(*(rw+[x[3] for x in sw]+[gw]+bw))
    if g>1:
        rw=[x//g for x in rw];sw=[x[:3]+[x[3]//g] for x in sw];gw//=g;bw=[x//g for x in bw]
    vmax=max(abs(x) for x in rw+[x[3] for x in sw]+[gw]+bw)
    for k in sorted({max(1,vmax//s) for s in (5,10,20,50,100,200,500,1000,2000,5000,10000,20000,50000,100000)},reverse=True):
        n=lambda x:round(x/k)
        v=[[n(x) for x in rw],[x[:3]+[n(x[3])] for x in sw if n(x[3])>0],n(gw),[n(x) for x in bw]]
        if exact_gap(h,slots,rows,guard,v)<0:return v
    return [rw,sw,gw,bw]

def main():
    tasks=[(h,prof,br) for h,prof in records(1) for br in BRANCHES]
    start=time.monotonic();counts=Counter();certs=[];openrows=[]
    nworkers=int(sys.argv[1]) if len(sys.argv)>1 else 2
    with Pool(nworkers) as pool:
        for j,(task,kind,cert) in enumerate(pool.imap(search,tasks,chunksize=8),1):
            counts[kind]+=1
            if kind=='integer':certs.append([*task,cert])
            if kind in ('open','unrounded'):openrows.append(task)
            if j%300==0:
                print(j,dict(counts),round(time.monotonic()-start,1),flush=True)
                with gzip.open('one-marker-certs-agent52.partial.json.gz','wt') as f:json.dump(certs,f,separators=(',',':'))
    print(dict(counts),'seconds',time.monotonic()-start,flush=True)
    with open('one-marker-certs-agent52.json.gz','wb') as f:
        f.write(gzip.compress(json.dumps(certs,separators=(',',':')).encode(),mtime=0))
    with open('one-marker-open-agent52.json','w') as f:json.dump(openrows,f,separators=(',',':'))
    print('open profiles',len(set((h,p) for h,p,b in openrows)),flush=True)
if __name__=='__main__':main()
