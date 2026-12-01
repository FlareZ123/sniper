"""Neighborhood-type moments and exact integer verification of proposed LP duals."""
from pathlib import Path
import importlib.util
from itertools import product
from math import comb
from fractions import Fraction
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
src=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('tables',src/'golden-eight-quantitative-tables-agent3.py')
v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)
S=v.S
basis=[]
for j in range(4):
    w=[0]*4;w[j]=1
    low=v.costs(8,320,w);w[j]=-1
    minus_high=v.costs(8,320,w)
    basis.append((low,minus_high))

def make_lp(groups,lo,hi,forbid):
    states=list(product(*(range(m+1) for m in groups)))[1:]
    good={s:sum(s[i] for i in forbid)<=1 for s in states}
    cols={};nv=0;L={};H={};mult={}
    for s in states:
        n=sum(s);L[s]=max(max(lo[i] for i,a in enumerate(s) if a),n+1 if good[s] else 0);H[s]=sum(x*y for x,y in zip(s,hi));m=1
        for a,b in zip(groups,s):m*=comb(a,b)
        mult[s]=m
        assert L[s]<=H[s]
        for d in range(L[s],H[s]+1):cols[s,d]=nv;nv+=1
    atoms={s:nv+i for i,s in enumerate(states)};nv+=len(states)
    eq=[];eb=[];ub=[];ubv=[]
    def EQ(a,b):eq.append(a);eb.append(b)
    def UB(a,b):ub.append(a);ubv.append(b)
    for s in states:
        EQ({cols[s,d]:1 for d in range(L[s],H[s]+1)},1)
        m=mult[s];a={cols[s,d]:d*m for d in range(L[s],H[s]+1)}
        for t,col in atoms.items():
            miss=1
            for k,ss,tt in zip(groups,s,t):miss*=comb(k-tt,ss) if ss<=k-tt else 0
            a[col]=miss-m
        EQ(a,0)
    for s in states:
        for i,m in enumerate(groups):
            if s[i]==m:continue
            t=list(s);t[i]+=1;t=tuple(t)
            for d in range(L[s],H[s]+1):
                a={cols[s,e]:1 for e in range(d,H[s]+1)};a.update({cols[t,e]:-1 for e in range(max(d,L[t]),H[t]+1)})
                UB(a,0)
            for d in range(L[t],H[t]+1):
                a={cols[t,e]:1 for e in range(d,H[t]+1)};a.update({cols[s,e]:-1 for e in range(max(d-hi[i],L[s]),H[s]+1)})
                UB(a,0)
    for j in range(4):
        a={};b={}
        for s in states:
            if not good[s]:continue
            m=mult[s]
            for d in range(L[s],H[s]+1):
                a[cols[s,d]]=m*(basis[j][0][sum(s)][d]*10**6//S)
                b[cols[s,d]]=m*(basis[j][1][sum(s)][d]*10**6//S)
        target=-10**6 if j%2==0 else 0
        UB(a,target);UB(b,-target)
    def matrix(rows):
        data=[];ii=[];jj=[]
        for i,row in enumerate(rows):
            for j,z in row.items():
                if z:ii.append(i);jj.append(j);data.append(z)
        return coo_matrix((data,(ii,jj)),shape=(len(rows),nv),dtype=np.int64).tocsr()
    return matrix(ub),np.array(ubv,dtype=np.int64),matrix(eq),np.array(eb,dtype=np.int64),cols,atoms

def certificate(A,b,E,f,c,cols,atoms,y,w,cap):
    Q=10**12
    assert len(y)==len(b) and len(w)==len(f) and all(t<=0 for t in y)
    dd=[-int(z)*Q for z in c]
    for M,dual in [(A,y),(E,w)]:
        for i,wi in enumerate(dual):
            if wi:
                for t in range(M.indptr[i],M.indptr[i+1]):dd[M.indices[t]]+=wi*int(M.data[t])
    pmax={}
    for (s,d),i in cols.items():pmax[s]=max(pmax.get(s,0),dd[i])
    err=sum(pmax.values())+cap*max(0,max(dd[i] for i in atoms.values()))
    obj=sum(wi*int(z) for wi,z in zip(y,b))+sum(wi*int(z) for wi,z in zip(w,f))-err
    return Fraction(obj,Q)

for groups,lo,hi,forbid,expected in [([8],[2],[23],(),(84,113)),([2,6],[2,2],[20,18],(0,),(52,86))]:
    A,b,E,f,cols,atoms=make_lp(groups,lo,hi,forbid);cap=sum(a*b for a,b in zip(groups,hi))
    for goal,bound in zip(['order','degree'],expected):
        c=np.zeros(A.shape[1],dtype=np.int64)
        for s,i in atoms.items():c[i]=-1 if goal=='order' else -sum(s)
        res=linprog(c,A_ub=A,b_ub=b,A_eq=E,b_eq=f,bounds=(0,None),method='highs')
        assert res.success,res.message
        y=[min(0,round(float(z)*10**12)) for z in res.ineqlin.marginals]
        w=[round(float(z)*10**12) for z in res.eqlin.marginals]
        val=certificate(A,b,E,f,c,cols,atoms,y,w,cap)
        assert val>-(bound+1),val
        print(groups,goal,'certified upper bound',float(-val),'integer cap',bound)
print('PASS: exact dual checks, order caps 92 and 60, cross-edge caps 113 and 86')
