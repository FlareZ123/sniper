"""Independent exact checks for first Fermat-block nim table theorem.
Run python nim_first_block28.py. Modular ranks are lower bounds over Q;
analytic proof supplies exact ranks on upper half and universal claims.
"""
from functools import lru_cache
import numpy as np

@lru_cache(None)
def nim(x, y):
    if x < 2 or y < 2:
        return x*y
    if x > y:
        return nim(y,x)
    m=1
    while 1 << (2*m) <= y:
        m *= 2
    q=1 << m
    a,b=x%q,x//q
    d,e=y%q,y//q
    be=nim(b,e)
    return (nim(a,d)^nim(q//2,be)) | ((nim(a,e)^nim(b,d)^be)<<m)

def rev_rank(d,s,t):
    if s==0 or t==0:
        return 0
    if d==0:
        return 1
    h=1 << (d-1)
    if s<=h:
        return rev_rank(d-1,s,(t+1)//2)
    return (t+1)//2+rev_rank(d-1,s-h,t//2)

def rankmod(A,p=65521):
    A=np.array(A,dtype=np.int64,copy=True)%p
    r=0
    for j in range(A.shape[1]):
        idx=np.flatnonzero(A[r:,j])
        if not len(idx):
            continue
        k=r+int(idx[0]); A[[r,k]]=A[[k,r]]
        A[r,j:]=A[r,j:]*pow(int(A[r,j]),-1,p)%p
        if r+1<A.shape[0]:
            A[r+1:,j:]=(A[r+1:,j:]-A[r+1:,j,None]*A[r,None,j:])%p
        r+=1
        if r==A.shape[0]:break
    return r

def check(m):
    q=1<<m
    a=np.arange(q,dtype=np.int64)
    bits=(a[:,None]>>np.arange(m))&1
    B=np.array([[(i|j)==m-1 for j in range(m)] for i in range(m)],dtype=np.int64)
    H=1-2*(bits@B@bits.T%2)
    raw=np.array([[nim(i,j) for j in range(q)] for i in range(q)],dtype=np.int64)
    assert np.array_equal(H,1-2*((raw>>(m-1))&1))
    S=H+2*(1-q-2*(bits[:,0,None]+bits[None,:,0])+2*bits[:,0,None]*bits[None,:,0]-2*((a[:,None]&a[None,:])&~1))
    C=np.zeros((m+1,m+1),dtype=np.int64)
    C[0,0]=1-3*q
    for i in range(m):
        C[0,i+1]=C[i+1,0]=1<<i
        C[i+1,i+1]=(1 if i==0 else -1)*(1<<i)
    F=np.column_stack([np.ones(q,dtype=np.int64),1-2*bits])
    assert np.array_equal(S,H+F@C@F.T)
    assert all(int(x)%2==0 for x in C.sum(axis=1))
    for i in range(q):
        for j in range(q):
            sub=nim(q+i,q+j)-nim(i,j)-q*(i+j)-q*q
            assert sub==(q//2)*int(S[i,j]),(q,i,j,sub,S[i,j])
    peak=0
    singular=[]
    for s in range(1,q+1):
        corank=s-rankmod(S[:s,:s])
        assert corank<=q//4-1,(q,s,corank)
        if s>=q//2:
            r=q-s
            exact=0 if r<2 else r-rev_rank(m,r,r)-1
            assert corank==exact,(q,s,corank,exact)
        assert bool(corank)==(4<=s<=q-3),(q,s,corank)
        if s==q//2:assert corank==q//4-1
        if corank:singular.append(q+s-1)
        peak=max(peak,corank)
    print(f'q={q}: all {q} Schur-prefix modular ranks agree with interval and peak; upper-half ranks agree with exact formula. Interval [{singular[0]},{singular[-1]}], peak {peak}.',flush=True)

if __name__=='__main__':
    for m in (4,8):check(m)
    m=16;q=1<<m
    print('q=65536: theorem interval',q+3,2*q-4,'peak',q//4-1,'at',3*q//2-1)
