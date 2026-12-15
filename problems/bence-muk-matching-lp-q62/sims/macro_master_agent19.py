"""Exact integer replay of a numeric macro/charge-pattern master."""
import sys
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix, hstack, vstack
p=sys.argv[1]
with open(p+"/master.txt") as f:
    m,g,K,D,Q=map(int,f.readline().split())
    sizes=np.array(list(map(int,f.readline().split())),dtype=np.float64)
    mc=np.array([list(map(int,f.readline().split())) for _ in range(m)],dtype=np.float64)
    assert mc.shape==(m,Q)
    counts=[]; lens=[]; pos=[]; dbl=[]; group=[]; coeff=[]
    for i in range(g):
        a=list(map(int,f.readline().split()));n,q=a[:2];c=a[2:]
        assert len(c)==Q
        counts.append(n); lens.append(q);coeff.append(c)
        for j in range(q):
            a,b=map(int,f.readline().split()); assert b&~a==0
            pos.append(a); dbl.append(b); group.append(i)
n=len(pos)
rows=[];cols=[];vals=[]
for i,(a,b) in enumerate(zip(pos,dbl)):
    while a:
        low=a&-a;k=low.bit_length()-1
        rows.append(k);cols.append(i);vals.append(1+bool(b&low));a-=low
c=np.array(coeff,dtype=np.float64);counts=np.array(counts,dtype=np.int64)
# normalized macro variable: z_q = norm_q * literal multiplier
norm=np.maximum(1,c.max(axis=0))
A=coo_matrix((vals,(rows,cols)),shape=(m,n)).tocsr()
A=hstack([A,mc/norm,-np.ones((m,1))],format="csr")
B=coo_matrix((-np.ones(n),(group,np.arange(n))),shape=(g,n)).tocsr()
B=hstack([B,-counts[:,None]*c/norm,np.zeros((g,1))],format="csr")
ans=linprog(np.r_[np.zeros(n+Q),1.],A_ub=vstack([A,B],format="csr"),b_ub=np.r_[sizes,-counts],bounds=[(0,None)]*n+[(0,float(x)) for x in norm]+[(0,None)],method="highs")
assert ans.success,ans.message
def round_sum(x,target):
    x=np.maximum(x,0.)
    if not target:return np.zeros(len(x),dtype=np.int64)
    if x.sum()<=0:
        y=np.zeros(len(x),dtype=np.int64);y[0]=target;return y
    z=x/x.sum()*target
    y=np.floor(z).astype(np.int64)
    need=target-int(y.sum())
    if need<0:
        k=np.argsort(-(y-z),kind="stable")
        for i in k:
            if need==0:break
            if y[i]>0:y[i]-=1;need+=1
    assert 0<=need<=len(y),(need,len(y))
    if need:y[np.argsort(-(z-y),kind="stable")[:need]]+=1
    assert y.sum()==target and np.all(y>=0)
    return y
r=round_sum(-ans.ineqlin.marginals[:m],D)
mac=np.clip(np.rint(ans.x[n:n+Q]/norm*K),0,K).astype(np.int64)
with open(p+"/master-weights.txt","w") as f:
    print(ans.fun,file=f);print(*r,file=f);print(*mac,file=f)
    j=0
    for i,(cnt,q) in enumerate(zip(counts,lens)):
        residual=max(0,K-int(np.dot(c[i].astype(np.int64),mac)))
        y=round_sum(ans.x[j:j+q],int(cnt)*residual);j+=q
        print(*y,file=f)
