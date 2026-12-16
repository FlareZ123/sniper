#!/usr/bin/env python3
"""Squarefree rank-two stock search; HiGHS numerical bounds are not proof.
Logical encoding is exact; every found candidate is checked by SP and integer stock.
"""
import argparse,itertools,math,time
from collections import defaultdict
import numpy as np
import scipy.sparse as sparse
from scipy.optimize import Bounds,LinearConstraint,milp
from rank_two_chains76 import split,sp,path_ud,sc,pc,fit,stock

def candidates(n):
    S='abcdefgh'[:n];U=[]
    for k in range(n+1):
        for p in itertools.permutations(S,k):
            v=''.join(p)
            for i in range(k+1):
                for t in 'tu':U.append(v[:i]+t+v[i:])
                for j in range(i,k+1):
                    for t,u in ('tu','ut'):U.append(v[:i]+t+v[i:j]+u+v[j:])
    return S,U

def model(n,limit=120,threshold=False):
    S,U=candidates(n);S=set(S);N=len(U);ids={w:i for i,w in enumerate(U)}
    M,D=split(S|set(U),S)
    mon=defaultdict(list);dim=defaultdict(list);core=defaultdict(list)
    for L,t,R in M:mon[t].append((L,R,ids[L+t+R]))
    for A,t,g,u,B in D:
        i=ids[A+t+g+u+B];dim[t].append((A,g,u,B,i));core[(t,g,u)].append((A,B,i))
    rows=[];cols=[];vals=[];ub=[];nv=N
    def add(terms,b):
        row=len(ub);z=defaultdict(int)
        for i,v in terms:z[i]+=v
        for i,v in z.items():
            if v:rows.append(row);cols.append(i);vals.append(v)
        ub.append(b)
    for fam in list(mon.values())+list(core.values()):
        masks=set();left={l for l,r,i in fam};right={r for l,r,i in fam}
        left={l for l in left if not any(len(k)>len(l) and k.endswith(l) for k in left)}
        right={r for r in right if not any(len(k)>len(r) and k.startswith(r) for k in right)}
        for L in left:
            lf=[(r,i) for l,r,i in fam if L.endswith(l)]
            for R in right:
                m=tuple(sorted(i for r,i in lf if R.startswith(r)))
                if len(m)>1:masks.add(m)
        for m in masks:add([(i,1) for i in m],1)
    st={}
    for t,ds in dim.items():
        for A,g,u,B,i in ds:
            for k in range(len(g)+1):st[(g[:k],i)]=nv;nv+=1
    for t,ds in dim.items():
        for A,g,u,B,i in ds:
            for L,R,j in mon[t]:
                if sc(L,A) and g.startswith(R):add([(i,1),(j,1),(st[(R,i)],-1)],1)
            for k in range(len(g)+1):
                p=g[:k];s=st[(p,i)]
                for L,R,j in mon[u]:
                    if fit(g,p,L) and pc(B,R):add([(s,1),(j,1)],1)
                for A2,g2,v,B2,j in dim[u]:
                    if fit(g,p,A2) and g2.startswith(B):add([(s,1),(j,1),(st[(B,j)],-1)],1)
    weight=np.array([math.factorial(n+2-len(w)) for w in U],dtype=float);cap=2*math.factorial(n+1)
    if threshold:add(list(zip(range(N),-weight)),-cap-1)
    print('model',n,'words',N,'variables',nv,'rows',len(ub),'nonzeros',len(vals),'capacity',cap,flush=True)
    A=sparse.coo_matrix((vals,(rows,cols)),shape=(len(ub),nv)).tocsc();c=np.zeros(nv);c[:N]=-weight if not threshold else 0
    integrality=np.zeros(nv);integrality[:N]=1;t0=time.time()
    res=milp(c,integrality=integrality,bounds=Bounds(0,1),constraints=LinearConstraint(A,-np.inf,np.array(ub)),options={'time_limit':limit,'mip_rel_gap':0.0,'disp':True})
    print('RESULT',res.message,'seconds',time.time()-t0,'dual',getattr(res,'mip_dual_bound',None),'nodes',getattr(res,'mip_node_count',None),flush=True)
    if res.x is not None:
        C=S|{w for i,w in enumerate(U) if res.x[i]>.5};val=stock(C,''.join(sorted(S))+'tu',(1,)*(n+2));z=sp(C);assert path_ud(C,S)==z
        print('EXACT STOCK',val,'UD',z,'CODE',sorted(C),flush=True);assert z
        return val,C
    return None,None

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('--seconds',type=int,default=120);p.add_argument('--threshold',action='store_true');a=p.parse_args();model(a.n,a.seconds,a.threshold)
