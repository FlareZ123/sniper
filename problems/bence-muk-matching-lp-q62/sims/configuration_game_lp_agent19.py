import sys
import numpy as np
from scipy.optimize import linprog
p=sys.argv[1]
with open(p+'/matrix.txt') as f:
    n,m,K,D=map(int,f.readline().split())
    A=np.array([list(map(int,f.readline().split())) for _ in range(n)],dtype=np.float64).reshape(n,m)
# A is unscaled integer overload. Use scaling for numerical discovery.
scale=max(1.,np.max(np.abs(A))) if n else 1.
if n:
    ans=linprog(np.r_[np.zeros(m),1],A_ub=np.c_[A/scale,-np.ones(n)],b_ub=np.zeros(n),A_eq=np.array([np.r_[np.ones(m),0]]),b_eq=[1],bounds=[(0,None)]*m+[(None,None)],method='highs')
    assert ans.success,ans.message
    col=ans.x[:m];row=-ans.ineqlin.marginals
    val=ans.x[-1]*scale
else:
    col=np.ones(m)/m;row=np.empty(0);val=0.
def integral(x,k):
    x=np.maximum(x,0);x=x/x.sum()*k
    a=np.floor(x).astype(np.int64)
    z=k-int(a.sum());a[np.argsort(-(x-a),kind='stable')[:z]]+=1
    assert a.sum()==k
    return a
cols=integral(col,K)
rows=integral(row,D) if n else []
with open(p+'/weights.txt','w') as f:
    print(val,file=f)
    print(*cols,file=f)
    print(*rows,file=f)
