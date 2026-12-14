"""Exact adaptive consecutive-triple rank projection rows.
All rows are averaged literal rank-(r-1) LP projections; no block constancy.
"""
from itertools import product
from math import comb
import numpy as np
from scipy.sparse import coo_matrix,vstack

def projection_coeff(L,A,W,a,adaptive=True):
    """a is the 1-based first of 3 consecutive removed positions."""
    n=sum(L);assert 3<=a<=n-2
    starts=np.cumsum([0]+L[:-1])+1;ends=np.cumsum(L)
    touched=[j for j in range(len(L)) if starts[j]<=a+2 and ends[j]>=a]
    before=[j for j in range(len(L)) if ends[j]<a]
    p0=A[:,before].sum(axis=1,dtype=np.int64) if before else np.zeros(len(A),dtype=np.int64)
    localweight=np.ones(len(A),np.int64)
    for j in touched:localweight*=np.array([comb(L[j],int(k)) for k in A[:,j]],dtype=np.int64)
    out=np.zeros(len(A),np.int64)
    for masks in product(*[range(1<<L[j]) for j in touched]):
        bits={};valid=np.ones(len(A),dtype=bool)
        for j,mask in zip(touched,masks):
            valid &= A[:,j]==mask.bit_count()
            for off in range(L[j]):bits[int(starts[j]+off)]=(mask>>off)&1
        t=[bits[a+h] for h in range(3)]
        if sum(t)!=1:continue
        off=t.index(1)
        p=p0+sum(v for pos,v in bits.items() if pos<a)
        if adaptive:
            selected=np.where(2*p>a-1,0,np.where(3*p>a-1,1,2))
            valid &= selected==off
        elif off!=2:continue
        out+=valid
    assert np.all(W%localweight==0)
    return (W//localweight)*out

def add_adaptive(M,b,L,A,W,s,x,top=10,allrows=False):
    L=list(map(int,L));A=np.asarray(A);W=np.asarray(W,dtype=np.int64)
    D=2560000;P=229;target=591261;rows=[]
    assert sum(L)==28 and L[:2]==[1,1]
    for a in range(3,sum(L)-1):
        coef=projection_coeff(L,A,W,a);assert coef[:s].sum()==target,(a,coef[:s].sum())
        c=coef*(D+P);c[:s]=coef[:s]*(D-P);rhs=(D-P)*target
        vio=float(c@x-rhs)/rhs
        if allrows or vio>1e-10:rows.append((vio,a,c,rhs))
    rows.sort(key=lambda t:-t[0]);rows=rows[:top]
    print('adaptive rows',[(a,round(v,8)) for v,a,_,_ in rows],flush=True)
    if not rows:return M,b
    rr=[];cc=[];vv=[];bb=[]
    for _,a,c,rhs in rows:
        g=np.gcd.reduce(np.append(c,rhs));c=c//g;rhs=rhs//g;j=len(bb);nz=np.flatnonzero(c);rr.extend([j]*len(nz));cc.extend(nz.tolist());vv.extend(c[nz].tolist());bb.append(rhs)
    R=coo_matrix((np.array(vv,dtype=np.int64),(rr,cc)),shape=(len(bb),len(A))).tocsr()
    return vstack([M,R],format='csr'),np.concatenate([b,np.array(bb,dtype=np.int64)])
