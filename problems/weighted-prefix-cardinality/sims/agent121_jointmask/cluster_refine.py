#!/usr/bin/env python3
"""Exact refinement with forbidden-gap chain and safe-axis residue pressure."""
from gen_joint import *
from cluster_pressure import pressure_cluster
from fractions import Fraction as Q
import os,time

XS1=[Q(i,1000)for i in (625,650,660,675,690,730,820)]+[Q(2,3)]

def job(t):
    i,f,r,k,bf,br,S,m,*_=t;prep,st=prepare3(i,f,r,k,bf,br,S,m,S)
    if prep is None:return t,True,None,st
    F,V,rows,W,target,U,sol=prep
    PR,N=pressure_rows(F,V,k);rows+=PR
    results=[]
    # Use windows first, then the actual deterministic dictionary, and finally
    # the augmented marker residue language. All additions are exact rows.
    configs=[('window',dict(dictionary=False,gradients=2)),('dictionary',dict(dictionary=True)),('residue',dict(dictionary=True,k=k,gradients=2))]
    for tag,kw in configs:
        t0=time.time();C,detail=pressure_cluster(F,V,m=m,xs=XS1,Ls=(5,6,7,8,9),**kw);rows+=C
        ok,U,sol=row_bound(rows,W,target)
        results.append((tag,len(C),U,round(time.time()-t0,2)))
        if ok:return t,True,U,results
    ok,U,rep=refine3(F,V,rows,W,target,f,r,bf,br,S,m,limit=30)
    results.append(rep)
    if ok:return t,True,U,results
    return t,ok,U,results

if __name__=='__main__':
    R=json.load(open(sys.argv[1]));start=time.time();opened=[]
    with ProcessPoolExecutor(max_workers=int(os.environ.get('WORKERS','1')))as e:
        for j,(t,ok,U,st)in enumerate(e.map(job,R,chunksize=1),1):
            print(j,len(R),t[:8],ok,U,st,'elapsed',round(time.time()-start,1),flush=True)
            if not ok:opened.append(t[:8]+[U,st])
    json.dump(opened,open(sys.argv[1]+'.cluster.json','w'));print('OPEN',len(opened),flush=True)
