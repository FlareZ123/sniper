#!/usr/bin/env python3
"""Literal partial-form graph diagnostics for defining-characteristic powers."""
from itertools import combinations, product
import numpy as np
import scipy.sparse as sp

class Field:
    def __init__(self,q):
        assert q in (2,3,4,5)
        self.q=q; self.p=2 if q==4 else q
    def add(self,a,b): return a^b if self.q==4 else (a+b)%self.q
    def neg(self,a): return a if self.q==4 else (-a)%self.q
    def mul(self,a,b):
        if self.q!=4:return a*b%self.q
        c=(a if b&1 else 0)^((a<<1) if b&2 else 0)
        return c^7 if c&4 else c # X^2+X+1
    def conj(self,a): return self.mul(a,a) if self.q==4 else a
    def sum(self,xs):
        s=0
        for x in xs:s=self.add(s,x)
        return s
    def dot(self,a,b):return self.sum(self.mul(x,y) for x,y in zip(a,b))


def subspaces(q,n,k):
    for piv in combinations(range(n),k):
        cells=[(i,j) for i in range(k) for j in range(piv[i]+1,n) if j not in piv]
        for vals in product(range(q),repeat=len(cells)):
            W=[[int(j==piv[i]) for j in range(n)] for i in range(k)]
            for (i,j),v in zip(cells,vals):W[i][j]=v
            yield tuple(tuple(r) for r in W)


def qform(F,c):
    if len(c)==1:return F.mul(c[0],c[0])
    if len(c)==2:
        a,b=c; aa=F.mul(a,a); bb=F.mul(b,b)
        if F.p==2:
            return F.sum([aa,F.mul(a,b),F.mul(2 if F.q==4 else 1,bb)])
        # q=3: -1 nonsquare; q=5: 2 nonsquare
        return F.add(aa,F.mul(1 if F.q==3 else 3,bb))
    return 0


def forms(F,k,kind,d):
    q=F.q
    pairs=list(combinations(range(k),2))
    for cv in product(range(q),repeat=k*d):
        C=tuple(tuple(cv[i*d+j] for j in range(d)) for i in range(k))
        diag=[]
        for i in range(k):
            if kind=='S':diag.append(range(q))
            elif kind=='O':diag.append([F.neg(qform(F,C[i]))])
            else:
                norm=F.dot(C[i],tuple(F.conj(x) for x in C[i]))
                diag.append([a for a in range(q) if F.add(a,F.conj(a))==F.neg(norm)])
        for ds in product(*diag):
            for off in product(range(q),repeat=len(pairs)):
                B=[[0]*k for _ in range(k)]
                for i in range(k):B[i][i]=ds[i]
                for (i,j),a in zip(pairs,off):
                    B[i][j]=a
                    if kind=='S':B[j][i]=a
                    elif kind=='O':
                        cplus=tuple(F.add(x,y) for x,y in zip(C[i],C[j]))
                        pol=F.sum([qform(F,cplus),F.neg(qform(F,C[i])),F.neg(qform(F,C[j]))])
                        B[j][i]=F.neg(F.add(pol,a))
                    else:
                        pol=F.dot(C[i],tuple(F.conj(x) for x in C[j]))
                        B[j][i]=F.conj(F.neg(F.add(pol,a)))
                yield tuple(tuple(r) for r in B),C


def restrict(F,U,W,B,C,kind,d):
    k=len(W); h=len(U); D=len(W[0])
    w=tuple(tuple(F.dot(u,[W[i][j] for i in range(k)]) for j in range(D)) for u in U)
    c=tuple(tuple(F.dot(u,[C[i][j] for i in range(k)]) for j in range(d)) for u in U)
    b=tuple(tuple(F.sum(F.mul(F.mul(u[i],B[i][j]),F.conj(v[j]) if kind=='H' else v[j])
                        for i in range(k) for j in range(k)) for v in U) for u in U)
    return w,b,c


def graph(q,D,kind,d):
    F=Field(q); X=[]; ls=[]; ids={}; rows=[]; cols=[]
    for k in range(D+1):
        forms_k=list(forms(F,k,kind,d)); hypers=list(subspaces(q,k,k-1)) if k else []
        for W in subspaces(q,D,k):
            for B,C in forms_k:
                i=len(X); key=(W,B,C); assert key not in ids
                X.append(key);ls.append(k);ids[key]=i
                for U in hypers:
                    j=ids[restrict(F,U,W,B,C,kind,d)]
                    rows.append(i);cols.append(j)
    n=len(X); R=sp.csr_matrix((np.ones(len(rows),dtype=np.int64),(rows,cols)),shape=(n,n))
    return F,np.array(ls),R


def rank_mod(M,p):
    if p==2:
        basis={}
        for row in np.packbits(M.astype(np.uint8),axis=1,bitorder='little'):
            x=int.from_bytes(row.tobytes(),'little')
            while x:
                b=x.bit_length()-1
                if b in basis:x^=basis[b]
                else:basis[b]=x;break
        return len(basis)
    B=M.copy();r=0
    for j in range(B.shape[1]):
        rows=np.flatnonzero(B[r:,j])
        if not len(rows):continue
        k=r+rows[0];B[[r,k]]=B[[k,r]]
        B[r]=B[r]*pow(int(B[r,j]),-1,p)%p
        mask=np.flatnonzero(B[r+1:,j])+r+1
        B[mask]=(B[mask]-B[mask,j,None]*B[r])%p
        r+=1
        if r==len(B):break
    return r


def check(q,D,kind,d):
    F,ls,R=graph(q,D,kind,d); p=F.p; n=len(ls); L=R.T.tocsr(); A=R+L
    # Independent size and local layer-degree formulas.
    E=q if kind=='S' else q**d if kind=='O' else 2*q**d
    assert n==np.prod([1+E*q**i for i in range(D)],dtype=object)
    assert np.all(np.asarray(R.sum(axis=1)).ravel()==[(q**i-1)//(q-1) for i in ls])
    assert np.all(np.asarray(L.sum(axis=1)).ravel()==[E*q**i*(q**(D-i)-1)//(q-1) for i in ls])
    assert np.all((L@R).data%p==0)
    threshold=D if (kind=='S' and p==2) or (kind=='O' and d==1) or (kind=='H' and d==0) else D+1
    P=np.eye(n,dtype=np.int64); S=ls[:,None]+ls[None,:]
    last_rank=None
    for k in range(1,2*D+2):
        P=(A@P)%p
        if D>=2 and k==threshold-1:
            last_rank=rank_mod(P,p)
            assert last_rank>2*D-k+1
        if k>=threshold:
            want=((S>=k)&((S-k)%2==0)).astype(np.int64)
            assert np.array_equal(P,want),(q,D,kind,d,k)
        if k==2*D:assert np.count_nonzero(P)==sum(ls==D)**2
    print('PASS',q,D,kind,d,n,threshold,'rank before threshold',last_rank,flush=True)

if __name__=='__main__':
    for q,D,kind,d in [(2,1,'S',0),(2,2,'S',0),(2,3,'S',0),(2,4,'S',0),
                       (3,2,'S',0),(3,3,'S',0),(4,2,'S',0),
                       (2,2,'O',1),(3,2,'O',1),(3,3,'O',1),
                       (2,2,'O',2),(2,3,'O',2),(3,2,'O',2),
                       (4,2,'H',0),(4,3,'H',0),(4,2,'H',1)]:
        check(q,D,kind,d)
