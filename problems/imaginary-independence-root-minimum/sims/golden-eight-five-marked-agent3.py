"""Marked truncated-neighborhood law, exact five-private exclusions through order 26."""
from pathlib import Path
import importlib.util
import itertools,math
from itertools import product
from math import comb
from fractions import Fraction
from collections import Counter
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import hstack,vstack,csr_matrix,coo_matrix
def load(name,file):
    spec=importlib.util.spec_from_file_location(name,Path(__file__).with_name(file))
    m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
base=load('extreme','golden-eight-five-extreme-agent3.py')
bal=load('balanced','golden-eight-six-balanced-agent3.py')
model=base.model;general5=base.general5
def sparse_rows(rows,nv):
    rr=[];cc=[];dd=[]
    for i,row in enumerate(rows):
        for j,z in row.items():
            if z:rr.append(i);cc.append(j);dd.append(z)
    return coo_matrix((dd,(rr,cc)),shape=(len(rows),nv),dtype=np.int64).tocsr()
perms3=list(itertools.permutations(range(3)))
maskperm3=[tuple(sum(1<<p[j] for j in range(3) if m>>j&1) for m in range(8)) for p in perms3]
U3=[[m for m in range(8) if m.bit_count()==k] for k in range(4)]
submasks3=[[b for b in range(8) if b&u==b] for u in range(8)]
def local_patterns_general(n,L,internal=False,cap_local=22):
    cap=min(n,cap_local)
    sym=maskperm3 if not internal else maskperm3[:1]+[tuple(sum(1<<(1-j if j<2 else 2) for j in range(3) if m>>j&1) for m in range(8))]
    good=[u for u in range(8) if not internal or u&3!=3]
    for a in product(range(L+1),repeat=8):
        if sum(a)>cap:continue
        if any(tuple(a[j] for j in p)<a for p in sym):continue
        z=sum(a)
        sat=[i for i in range(8) if a[i]==L]
        uc=[sum(a[b] for b in bs) for bs in submasks3]
        c=-sum((-1)**u.bit_count() for u in good if uc[u]==0)
        assert c in [-1,0,1,2]
        for T in (range(z,cap+1) if sat else [z]):
            uhi=[v+(T-z if any(b in sat for b in bs) else 0) for v,bs in zip(uc,submasks3)]
            ulo=uc.copy()
            ulo[-1]=uhi[-1]=T
            for u,bs in enumerate(submasks3):
                if all(b in bs for b in sat):ulo[u]=uhi[u]
            yield (a,c,z,T,tuple(ulo),tuple(uhi),tuple(sat))
def extend_marked_general(data,N,first,p=0,q=0,L=2,category_counts=None):
    A,b,E,f,cols,atoms,n=data
    assert n==N-5-p-q
    internal=p>0
    old=A.shape[1]; nv=old
    patterns=list(local_patterns_general(n,L,internal))
    eq=[];eb=[];ub=[];ubv=[]
    def EQ(a,b=0):eq.append(a);eb.append(b)
    def UB(a,b=0):ub.append(a);ubv.append(b)
    qgroups=[list(range(old,old+len(patterns)))]
    nv+=len(patterns)
    EQ({i:1 for i in qgroups[0]},1)
    B=(1+int(p==1)-int(p+q==1)) if internal else 0
    EQ({i:pt[1]*5 for i,pt in zip(qgroups[0],patterns) if pt[1]},first-B)
    if category_counts:
        for c,nc in zip([-1,0,1,2],category_counts):
            EQ({i:5 for i,pt in zip(qgroups[0],patterns) if pt[1]==c},nc)
    if internal:
        Utypes={(j,k):[m for m in range(8) if (m&3).bit_count()==j and (m>>2)==k] for j in range(3) for k in range(2)}
        free=(2,1)
    else:
        Utypes={(j,):U3[j] for j in range(4)}
        free=(3,)
    for ty,us in Utypes.items():
        s=(*[a-b for a,b in zip(free,ty)],4)
        ds=[d for t,d in cols if t==s]; M=len(us)
        for ell in range(1,n+1):
            row={cols[s,d]:-M for d in ds if n-d>=ell}
            for i,pt in zip(qgroups[0],patterns):
                z=sum(pt[4][u]>=ell for u in us)
                if z:row[i]=z
            UB(row)
            row={cols[s,d]:M for d in ds if n-d>=ell}
            for i,pt in zip(qgroups[0],patterns):
                z=sum(pt[5][u]>=ell for u in us)
                if z:row[i]=-z
            UB(row)
    for ty,us in Utypes.items():
        t=(*ty,1)
        row={atoms[t]:-1}
        for i,pt in zip(qgroups[0],patterns):
            z=5*sum(pt[0][u] for u in us)
            if z:row[i]=z
        UB(row)
        row={atoms[t]:1}
        for i,pt in zip(qgroups[0],patterns):
            z=5*(sum(pt[0][u] for u in us)+(pt[3]-pt[2] if any(u in pt[6] for u in us) else 0))
            if z:row[i]=-z
        UB(row)
    EQ({**{atoms[(*ty,1)]:1 for ty in Utypes},**{i:-5*pt[3] for i,pt in zip(qgroups[0],patterns) if pt[3]}},0)
    A=vstack([hstack([A,csr_matrix((A.shape[0],nv-old),dtype=np.int64)]),sparse_rows(ub,nv)]).tocsr()
    E=vstack([hstack([E,csr_matrix((E.shape[0],nv-old),dtype=np.int64)]),sparse_rows(eq,nv)]).tocsr()
    c=np.zeros(nv,dtype=np.int64);c[old-1]=1
    return A,np.concatenate([b,np.array(ubv)]),E,np.concatenate([f,np.array(eb)]),c,cols,atoms,qgroups,n
def expand(data):
    A,b,E,f,cols,atoms,cap=data
    c=np.zeros(A.shape[1],dtype=np.int64);c[-1]=1
    return A,b,E,f,c,cols,atoms,[],cap
def solve(data):
    A,b,E,f,c,cols,atoms,qgroups,cap=data
    res=linprog(c,A_ub=A,b_ub=b,A_eq=E,b_eq=f,bounds=(0,None),method='highs')
    if not res.success:return None
    Q=10**12
    y=[min(0,round(float(z)*Q)) for z in res.ineqlin.marginals]
    w=[round(float(z)*Q) for z in res.eqlin.marginals]
    return bal.w.certificate(A,b,E,f,c,cols,atoms,qgroups,y,w,cap)
def relaxed(data):
    A,b,E,f,cols,atoms,cap=data
    old=A.shape[1];slack=old-1
    A2=vstack([A,E,-E]).tocsr()
    col=A2[:,slack].toarray().ravel()
    assert np.all((col==0)|(col==-1))
    addrows=np.where(col==0)[0]
    A2=A2+coo_matrix((-np.ones(len(addrows),dtype=np.int64),(addrows,np.full(len(addrows),slack))),shape=A2.shape).tocsr()
    c=np.zeros(old,dtype=np.int64);c[slack]=1
    return solve((A2,np.concatenate([b,f,-f]),csr_matrix((0,old),dtype=np.int64),np.array([],dtype=np.int64),c,cols,atoms,[],cap))
def internal5(p=1,q=0,fixed=False):
    base={(0,0,1):1,(2,0,0):p}
    if q:base[(2,1,0)]=q
    if fixed:ban=lambda t:t[2]==0
    else:ban=lambda t:t[2]==0 and t not in [(2,0,0),(2,1,0)]
    return (2,1,5),base,ban
def marked(N,first,p=0,q=0,counts=None):
    spec=general5() if not p else internal5(p,q,True)
    data=model(*spec,N,N,first=first)
    data=extend_marked_general(data,N,first,p,q,category_counts=counts)
    return bal.transpose(data,[3,5] if not p else [2,1,5],N-5-p-q)
def counts_for(total):
    return [p for p in product(range(6),repeat=4) if sum(p)==5 and sum(c*n for c,n in zip([-1,0,1,2],p))==total]
def branch(N,first,p,q):
    try:d=model(*internal5(p,q,True),N,N,first=first)
    except AssertionError as e:
        assert len(e.args)==1 and isinstance(e.args[0],tuple) and len(e.args[0])==3 and e.args[0][1]>e.args[0][2]
        return 'empty-support',None
    val=solve(expand(d))
    method='basic'
    if val is None:
        val=relaxed(d);method='all-row'
    if val is not None and val>0:return method,val
    val=solve(marked(N,first,p,q))
    return 'marked',val
def main():
    for first,Ns in [(0,range(15,19)),(5,[18,19])]:
        for N in Ns:
            val=solve(marked(N,first));assert val is not None and val>0,(first,N,val)
            print('no internal',first,N,val,flush=True)
    for counts in counts_for(0):
        val=solve(marked(19,0,counts=counts))
        if counts==(3,0,1,1):assert val is not None and val>0
        print('order27 no internal profile',counts,val,flush=True)
    for first in [0,5,10]:
        for N in range(15,20 if first==10 else 18):
            val=solve(expand(model(*internal5(),N,N,first=first)))
            assert val is not None and val>0,(first,N,val)
            print('coarse internal',first,N,val,flush=True)
    for N in [18,19]:
        for first in [0,5]:
            results=Counter();unresolved=[];margins=[]
            for p in range(1,N-4):
                for q in range(N-5-p+1):
                    method,val=branch(N,first,p,q)
                    if method=='empty-support':results[method]+=1;continue
                    if val is not None and val>0:
                        results[method]+=1;margins.append(val)
                    else:unresolved.append((p,q))
            assert unresolved==([(1,0)] if (N,first)==(19,5) else []),(N,first,unresolved)
            assert sum(results.values())+len(unresolved)==(N-5)*(N-4)//2
            print('internal census',N,first,results,unresolved,min(margins),flush=True)
    for counts in counts_for(4):
        val=solve(marked(19,5,1,0,counts))
        if counts[0]>0:assert val is not None and val>0
        print('order27 internal profile',counts,val,flush=True)
    print('PASS: five-private independent eight-covers require at least 27 vertices')
if __name__=='__main__':main()
