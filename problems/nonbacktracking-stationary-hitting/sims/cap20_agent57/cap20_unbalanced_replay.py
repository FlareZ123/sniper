"""Exact batched order-20 9|11 cut-four/six replay.

All accepted inequalities use integer residual certificates. Rational
Kirchhoff solves discharge any J0 obstruction; no numerical score accepts a
case. The catalog supplies every labeled cross gluing of all missing shapes.
"""
from __future__ import annotations
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from pathlib import Path
import argparse,json,time
import numpy as np
import lowcut19 as q
import cap20_catalog as c
from cap20_cut2_unbalanced import cross_exact

Q=1<<26
OUT_DIR=Path(__file__).resolve().parent
assert 400*(2*Q)**2<2**63

def shore(n,E):
    L=n*np.eye(n,dtype=np.int64)-np.ones((n,n),dtype=np.int64)
    assert len(set(E))==len(E) and all(0<=u<v<n for u,v in E)
    for u,v in E:L[u,u]-=1;L[v,v]-=1;L[u,v]+=1;L[v,u]+=1
    return L

def components(L):
    n=len(L);remaining=set(range(n));out=[]
    while remaining:
        v=min(remaining);remaining.remove(v);S={v};todo=[v]
        while todo:
            u=todo.pop()
            for w in list(remaining):
                if L[u,w]<0:remaining.remove(w);S.add(w);todo.append(w)
        out.append(S)
    return out

@lru_cache(maxsize=256)
def crosses(rd,ad,nr):
    return np.array([[(u,v+nr) for u,v in X] for X in q.cross_graphs(rd,ad)],dtype=np.int64)

def scores(full,k):
    assert np.all(np.diagonal(full,axis1=1,axis2=2)==np.array([k]+[8]*19))
    assert np.max(np.sum(np.abs(full),axis=2))<=16
    ground=full[:,1:,1:]
    proposal=Q*np.linalg.inv(ground.astype(float))
    assert np.all(np.isfinite(proposal))
    rounded=np.rint(proposal)
    assert np.all(rounded>=-20*Q) and np.all(rounded<=20*Q)
    A=rounded.astype(np.int64)
    assert np.all(A>=-20*Q) and np.all(A<=20*Q)
    R=ground@A-Q*np.eye(19,dtype=np.int64)
    err=19**2*np.max(np.abs(R),axis=(1,2))
    P=np.zeros_like(full);P[:,1:,1:]=A
    diag=np.diagonal(P,axis1=1,axis2=2)
    diffs=np.abs(diag[:,:,None]-np.swapaxes(P,1,2))
    maxdiff=int(np.max(diffs))
    assert maxdiff+2*err < 2**63, (maxdiff, err)
    currents=np.where(full<0,diffs+2*err[:,None,None],0)
    assert np.max(currents)<=2*Q
    value=np.sum(currents*currents,axis=(1,2),dtype=np.int64)
    assert np.min(value)>=0
    return value

def edges_from_lap(L):return [(u,v) for u,v in combinations(range(20),2) if L[u,v]<0]

def run(K,kvals=(2,4,6),batch=128):
    start=time.time();counts={};exact=[];fallback={};failed=[]
    for k in kvals:
        target=q.target(20,k);threshold=(target.numerator*Q*Q-1)//target.denominator
        for nr in (9,11):
            roots=list(q.rooted_missing(9,k,K) if nr==9 else c.rooted_eleven(k,K))
            free=list(c.free_eleven(K) if nr==9 else q.free_missing(9,K))
            rootdata=[]
            for R,rd in roots:
                lr=shore(nr,R);parts=components(lr)
                if len(parts)==1:connected=True
                else:
                    assert len(parts)==2 and parts[0]=={0} and len(parts[1])==nr-1
                    connected=(rd[0]>0 and sum(rd[1:])>0)
                rootdata.append((lr,tuple(rd),connected))
            freedata=[]
            for A,ad in free:
                la=shore(20-nr,A);assert len(components(la))==1
                freedata.append((la,tuple(ad)))
            count=0;bad=0;worst=-1;fallback_count=0
            print('START_REPLAY',K,k,nr,len(roots),len(free),'seconds',time.time()-start,flush=True)
            for lr,rd,connected in rootdata:
                for la,ad in freedata:
                    X=crosses(rd,ad,nr)
                    if not connected:bad+=len(X);continue
                    base=np.zeros((20,20),dtype=np.int64);base[:nr,:nr]=lr;base[nr:,nr:]=la
                    for off in range(0,len(X),batch):
                        xs=X[off:off+batch];z=np.arange(len(xs));full=np.repeat(base[None,:,:],len(xs),axis=0)
                        assert xs.shape==(len(xs),K,2)
                        for t in range(K):
                            u=xs[:,t,0];v=xs[:,t,1]
                            full[z,u,u]+=1;full[z,v,v]+=1;full[z,u,v]-=1;full[z,v,u]-=1
                        score=scores(full,k)
                        for j in np.flatnonzero(score>threshold):
                            E=edges_from_lap(full[j]);assert q.connected(20,E)
                            signature=c.canonical(20,E,(1,)+(0,)*19)
                            if signature not in fallback:
                                value,j0=cross_exact(20,E);margin=target-value
                                record=dict(k=k,nr=nr,J0=str(j0),Jcross=str(value),margin=str(margin),edges=E)
                                fallback[signature]=record;exact.append(record)
                                print('EXACT_FALLBACK',K,k,nr,'margin',margin,flush=True)
                                if margin<=0:failed.append(record)
                            assert F(fallback[signature]['margin'])>0
                            fallback_count+=1
                        worst=max(worst,int(np.max(score)));count+=len(score)
            counts[f'{k},{nr}']=dict(connected=count,disconnected=bad,rooted_shapes=len(roots),free_shapes=len(free),minimum_J0_gap=str(target-F(worst,Q*Q)) if count else None,exact_fallback_assemblies=fallback_count)
            print('DONE_REPLAY',K,k,nr,counts[f'{k},{nr}'],'seconds',time.time()-start,flush=True)
            (OUT_DIR/f'cap20_cut{K}_unbalanced_results.json').write_text(json.dumps(dict(complete=False,K=K,kvals=kvals,counts=counts,cross_certificates=exact,failures=failed,seconds=time.time()-start),indent=2)+'\n')
    result=dict(complete=True,K=K,kvals=kvals,counts=counts,cross_certificates=exact,failures=failed,seconds=time.time()-start)
    (OUT_DIR/f'cap20_cut{K}_unbalanced_results.json').write_text(json.dumps(result,indent=2)+'\n')
    assert not failed
    print('PASS_UNBALANCED',K,sum(x['connected'] for x in counts.values()),'seconds',time.time()-start,flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--cut',type=int,choices=(4,6),default=4);p.add_argument('--k',default='2,4,6');p.add_argument('--batch',type=int,default=128);a=p.parse_args()
    run(a.cut,tuple(map(int,a.k.split(','))),a.batch)
