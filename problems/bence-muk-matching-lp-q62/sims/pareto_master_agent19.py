"""Numerical discovery for an exact finite cut-signature master.
All rounded allocations and the dual lower bound are checked in C++."""
import sys
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix, hstack, csr_matrix
p=sys.argv[1]
with open(p+"/master.txt") as f:
    m,g,K,D=map(int,f.readline().split())
    sizes=np.array(list(map(int,f.readline().split())),dtype=np.float64)
    assert len(sizes)==m
    counts=[]; lens=[]; pos=[]; dbl=[]; group=[]
    for i in range(g):
        n,q=map(int,f.readline().split())
        counts.append(n); lens.append(q)
        for j in range(q):
            a,b=map(int,f.readline().split()); assert b&~a==0
            pos.append(a); dbl.append(b); group.append(i)
n=len(pos)
cols=[]; rows=[]; vals=[]
for i,(a,b) in enumerate(zip(pos,dbl)):
    while a:
        low=a&-a;k=low.bit_length()-1
        rows.append(k);cols.append(i);vals.append(1+bool(b&low));a-=low
A=coo_matrix((vals,(rows,cols)),shape=(m,n)).tocsr()
A=hstack([A,-np.ones((m,1))],format="csr")
B=coo_matrix((np.ones(n),(group,np.arange(n))),shape=(g,n+1)).tocsr()
ans=linprog(np.r_[np.zeros(n),1.],A_ub=A,b_ub=sizes,A_eq=B,b_eq=np.array(counts,dtype=np.float64),bounds=[(0,None)]*n+[(None,None)],method="highs")
assert ans.success,ans.message
def round_sum(x,target):
    x=np.maximum(x,0.)
    assert x.sum()>0
    z=x/x.sum()*target
    y=np.floor(z).astype(np.int64)
    need=target-int(y.sum())
    assert 0<=need<=len(y),(need,len(y))
    if need:y[np.argsort(-(z-y),kind="stable")[:need]]+=1
    assert y.sum()==target and np.all(y>=0)
    return y
r=round_sum(-ans.ineqlin.marginals,D)
with open(p+"/master-weights.txt","w") as f:
    print(ans.fun,file=f);print(*r,file=f)
    j=0
    for n,q in zip(counts,lens):
        y=round_sum(ans.x[j:j+q],n*K);j+=q
        print(*y,file=f)
