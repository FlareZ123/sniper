import numpy as np
from itertools import combinations_with_replacement
P=1000003
assert all(P%i for i in range(2,1001))

def rank(A):
    A=np.asarray(A,dtype=np.int64)%P
    r=0
    for j in range(A.shape[1]):
        idx=np.flatnonzero(A[r:,j])
        if not len(idx):continue
        i=r+idx[0];A[[r,i]]=A[[i,r]];A[r]=A[r]*pow(int(A[r,j]),-1,P)%P
        fac=A[:,j].copy();fac[r]=0;A=(A-fac[:,None]*A[r])%P;r+=1
        if r==len(A):break
    return r
c=np.arange(4,dtype=np.int8)[:,None]
for m in range(2,12):
    c=np.concatenate([np.column_stack((c[c[:,-1]!=a], np.full(np.sum(c[:,-1]!=a),a,dtype=np.int8))) for a in range(4)])
    assert len(c)==4*3**(m-1)
    X=c.sum(axis=1);k=m//2;s=(m+1)//2
    pairs=list(combinations_with_replacement(range(k),2))
    a=[];b=[]
    for x in np.unique(X):
        C=c[X==x]
        sy=[];anti=[]
        for z in range(4):
            v=(C==z).astype(np.int64)
            w=v[:,:k]+v[:,::-1][:,:k]
            if m%2:w=np.column_stack((w,v[:,k]))
            sy.append(w.sum(axis=0))
            anti.append(v[:,:k]-v[:,::-1][:,:k])
        a.extend(sy)
        for z,t in combinations_with_replacement(range(4),2):
            G=anti[z].T@anti[t]
            b.append([G[i,j]+(G[j,i] if i!=j else 0) for i,j in pairs])
    ra,rb=rank(a),rank(b)
    print(m,ra,s,rb,len(pairs),flush=True)
    assert ra==s and rb==len(pairs)
