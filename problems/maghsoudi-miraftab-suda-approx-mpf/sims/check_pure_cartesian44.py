"""Literal integer checks of Agent44's pure balanced Cartesian construction.

This is finite corroboration of the general block proof, not a proof of
all parameters. Nonfactorability uses the separate analytic coprime
maximum-degree parity theorem.
"""
from pathlib import Path
import hashlib,json
import numpy as np


def construction(m):
    assert m>=3 and m%2
    q=m+2
    Q=np.ones((q,q),dtype=np.int64)-np.eye(q,dtype=np.int64)
    deleted=[(0,1),(0,2)]+[(i,i+1) for i in range(3,q,2)]
    for i,j in deleted:Q[i,j]=Q[j,i]=0
    assert list(Q.sum(axis=1))==[m-1]+[m]*(q-1)
    labels=[('A',j) for j in range(q)]+[('D',i) for i in range(q)]+[('I',i,j,d) for i in range(q) for j in range(q) for d in range(m)]
    lookup={a:i for i,a in enumerate(labels)};n=len(labels)
    B=np.zeros((n,n),dtype=np.int64);C=B.copy()
    def put(X,a,b):
        i,j=lookup[a],lookup[b]
        assert i!=j and not X[i,j]
        X[i,j]=X[j,i]=1
    for i in range(q):
        for k in range(i+1,q):
            if not Q[i,k]:continue
            put(B,('D',i),('D',k));put(C,('A',i),('A',k))
            for j in range(q):
                for d in range(m):
                    put(B,('I',i,j,d),('I',k,j,d))
                    put(C,('I',j,i,d),('I',j,k,d))
    for i in range(q):
        for d in range(m):
            put(B,('A',i),('I',0,i,d))
            put(C,('D',i),('I',i,0,d))
    u=lookup[('A',0)];v=lookup[('D',0)]
    R=[lookup[('I',0,0,d)] for d in range(m)]
    assert not np.any(B*C)
    assert list(B.sum(axis=1))==[m-int(i==v) for i in range(n)]
    assert list(C.sum(axis=1))==[m-int(i==u) for i in range(n)]
    P=B@C;A=P.copy();A[u,v]=0
    assert P[u,v]==m and P[v,u]==0
    assert np.array_equal(A,A.T) and not np.any(np.diag(A))
    assert set(A.flatten())<={0,1}
    assert np.array_equal(np.flatnonzero(B[u]),R)
    assert np.array_equal(np.flatnonzero(C[v]),R)
    degrees=A.sum(axis=1)
    assert all(int(degrees[i])==(m*(m-1) if i in (u,v) else m*m-int(i in R)) for i in range(n))
    assert np.count_nonzero(P-A)==1
    assert int(degrees.sum())%4==0
    assert n==m*(m+2)**2+2*(m+2)
    edges={name:[(i,j) for i in range(n) for j in range(i+1,n) if X[i,j]] for name,X in [('Q',Q),('B',B),('C',C),('A',A)] if name!='Q'}
    # The target is connected: check this finite claim independently.
    seen={0};todo=[0]
    while todo:
        i=todo.pop()
        for j in np.flatnonzero(A[i]):
            j=int(j)
            if j not in seen:seen.add(j);todo.append(j)
    digest=hashlib.sha256(B.tobytes()+C.tobytes()+A.tobytes()).hexdigest()
    report={'m':m,'q':q,'n':n,'delta':int(degrees.min()),'D':n-1-int(degrees.min()),'edges':int(degrees.sum())//2,'factor_edges':[int(B.sum())//2,int(C.sum())//2],'ordinary_entries_checked':n*n,'one_error':[u,v,m,0],'degree_spectrum':{str(int(d)):int((degrees==d).sum()) for d in sorted(set(degrees))},'connected':len(seen)==n,'matrix_sha256':digest,'status':'PASS'}
    witness={'construction':'Agent44 direct Cartesian block construction','m':m,'q':q,'n':n,'u':u,'v':v,'R':R,'labels':labels,'base_Q_deleted_edges':deleted,'B_edges':edges['B'],'C_edges':edges['C'],'A_edges':edges['A'],'report':report,'distance':'Exactly 1 by the analytic coprime top-degree parity obstruction, applied to this pure balanced representation.'}
    return report,witness

if __name__=='__main__':
    root=Path(__file__).resolve().parent
    reports=[]
    for m in (3,5,7):
        report,witness=construction(m);reports.append(report)
        print(json.dumps(report),flush=True)
        if m==3:(root/'pure-cartesian-m3-n85-agent44.json').write_text(json.dumps(witness,indent=2)+'\n')
    (root/'pure-cartesian-checks-agent44.json').write_text(json.dumps({'scope':'Finite literal integer checks; the general theorem is analytic.','results':reports},indent=2)+'\n')
