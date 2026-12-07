#!/usr/bin/env python3
"""Independent exact checks for the rank-six 3-club norm criterion.
Direct all (V,W) scalar-orbit pairs for q=2,3; all irreducible quadratic
parameters over GF(q^3) for q=2,3,4,5. Requires only NumPy.
"""
import itertools as it
import numpy as np
import sys

class Field:
    def __init__(self,p,n,low):
        self.p,self.n,self.N=p,n,p**n
        self.digits=np.array([[(a//p**i)%p for i in range(n)] for a in range(self.N)],dtype=np.int32)
        self.weights=np.array([p**i for i in range(n)],dtype=np.int32)
        assert len(low)==n and low[0]!=0
        self.add=(((self.digits[:,None,:]+self.digits[None,:,:])%p)@self.weights).astype(np.int32)
        self.neg=((-self.digits%p)@self.weights).astype(np.int32)
        self.sub=self.add[:,self.neg]
        cv=np.zeros((2*n-1,self.N,self.N),dtype=np.int32)
        for i in range(n):
            for j in range(n):
                cv[i+j]+=self.digits[:,i,None]*self.digits[None,:,j]
        for k in range(2*n-2,n-1,-1):
            for i,c in enumerate(low):
                cv[k-n+i]-=c*cv[k]
            cv[k]%=p
        self.mul=np.sum((cv[:n]%p)*self.weights[:,None,None],axis=0).astype(np.int32)
        # Every nonzero element has exactly one inverse: proves fieldhood.
        assert np.all(np.sum(self.mul[1:,:]==1,axis=1)==1)
        self.inv=np.zeros(self.N,dtype=np.int32)
        self.inv[1:]=np.argmax(self.mul[1:,:]==1,axis=1)
        assert np.all(self.mul[1:,self.inv[1:]].diagonal()==1)
    def power(self,a,e):
        a=np.array(a,dtype=np.int32); b=np.ones_like(a)
        while e:
            if e&1:b=self.mul[a,b]
            a=self.mul[a,a];e//=2
        return b
    def trace(self,q):
        a=np.arange(self.N,dtype=np.int32)
        assert self.N==q**3
        return self.add[self.add[a,self.power(a,q)],self.power(a,q*q)]

def field_q3(q):
    if q==2:return Field(2,3,[1,1,0])
    if q==3:return Field(3,3,[1,2,0])
    if q==4:return Field(2,6,[1,1,0,0,0,0])
    if q==5:return Field(5,3,[1,1,0])
    raise ValueError(q)

def quotient(q):
    F=field_q3(q); E=F.N; a=np.arange(E,dtype=np.int32)
    tr=F.trace(q); norm=F.power(a,1+q+q*q)
    base=np.flatnonzero(F.power(a,q)==a)
    assert len(base)==q and set(tr)==set(base)
    trlabel=np.zeros(E,dtype=np.int32);trlabel[base]=np.arange(q)
    r=np.flatnonzero(norm==1)
    assert len(r)==q*q+q+1
    # All rank-one maps: a=u*v, r=v^(q-1); a=0 includes zero.
    aa=np.repeat(a,len(r));rr=np.tile(r,E)
    a1=F.mul[aa,rr];a2=F.mul[aa,F.power(rr,q+1)];aq=F.power(aa,q)
    xs=np.arange(E,dtype=np.int32); x2=F.mul[xs,xs]
    non1=one=0
    for p in range(1,E):
        pq=F.power(p,q); z=F.sub[a2,F.mul[pq,aq]]
        for s in range(E):
            if np.any(F.add[F.sub[x2,F.mul[s,xs]],p]==0):continue
            k=trlabel[tr[F.sub[a1,F.mul[s,aa]]]]
            seen=np.zeros(q*E,dtype=np.bool_);seen[z*q+k]=True
            if norm[p]==1:
                assert np.all(seen),(q,p,s,np.count_nonzero(seen));one+=1
            else:
                assert seen[0] and not np.any(seen[1:q]),(q,p,s);non1+=1
    assert one+non1==E*(E-1)//2
    print('quotient q=',q,'irreducible norm-one=',one,'norm-nonone=',non1,'all PASS',flush=True)

def rref_null(A,p):
    A=A.copy()%p; m,n=A.shape; piv=[];r=0
    for c in range(n):
        nz=np.flatnonzero(A[r:,c])
        if not len(nz):continue
        t=r+int(nz[0]);A[[r,t]]=A[[t,r]]
        A[r]=A[r]*pow(int(A[r,c]),-1,p)%p
        for i in range(m):
            if i!=r and A[i,c]:A[i]=(A[i]-A[i,c]*A[r])%p
        piv.append(c);r+=1
        if r==m:break
    free=[j for j in range(n) if j not in piv]
    C=np.zeros((len(free),n),dtype=np.int32)
    for i,j in enumerate(free):
        C[i,j]=1
        for k,c in enumerate(piv):C[i,c]=-A[k,j]%p
    assert np.all((A@C.T)%p==0)
    return C

def all_orbits(q,K):
    cs=np.array(list(it.product(range(q),repeat=3)),dtype=np.int32)
    seen={}; reps=[]; nspaces=0
    for piv in it.combinations(range(6),3):
        free=[(i,j) for i in range(3) for j in range(piv[i]+1,6) if j not in piv]
        B=np.zeros((3,6),dtype=np.int32);B[np.arange(3),piv]=1
        for vals in it.product(range(q),repeat=len(free)):
            for (i,j),v in zip(free,vals):B[i,j]=v
            nspaces+=1
            basis=B@K.weights
            elems=((cs@B)%q)@K.weights
            key=tuple(sorted(elems.tolist()))
            if key in seen:continue
            idx=len(reps);reps.append(basis.copy())
            orbit=K.mul[1:,elems]
            for row in np.sort(orbit,axis=1):
                k=tuple(row.tolist())
                assert seen.get(k,idx)==idx
                seen[k]=idx
    assert nspaces==len(seen)
    assert len(reps)==q**4+q*q+q+1
    return reps,seen

def direct(q):
    K=Field(q,6,[1,1,0,0,0,0] if q==2 else [2,1,0,0,0,0]);N=K.N
    reps,orbit=all_orbits(q,K)
    allv=np.arange(N,dtype=np.int32);E=allv[K.power(allv,q**3)==allv]
    assert len(E)==q**3
    good={orbit[tuple(sorted(E.tolist()))]}; scat={}; normcnt={}
    for beta in allv:
        if beta in E:continue
        V=K.add[E,K.mul[beta,K.power(E,q)]]
        assert len(set(V))==q**3
        i=orbit[tuple(sorted(V.tolist()))]; c=int(K.power(beta,(N-1)//(q-1)))
        assert scat.get(i,c)==c;scat[i]=c
        if c!=1:good.add(i)
    assert len(scat)==(q-1)*q**3
    for c in scat.values():normcnt[c]=normcnt.get(c,0)+1
    # Literal rank-one tensors, not the norm formula, for all W,V pairs.
    vecs=np.array(list(it.product(range(q),repeat=3)),dtype=np.int32)
    rankone=np.unique((vecs[:,None,:,None]*vecs[None,:,None,:]).reshape(-1,9)%q,axis=0)
    assert len(rankone)==1+(q**3-1)**2//(q-1)
    obtained=set(); pairs=0;badcounts={}
    for i,V in enumerate(reps):
        for W in reps:
            products=K.mul[W[:,None],V[None,:]].ravel()
            C=rref_null(K.digits[products].T,q);d=len(C)
            if q**d>len(rankone):miss=True
            else:
                synd=(rankone@C.T%q)@np.array([q**j for j in range(d)],dtype=np.int32)
                miss=len(set(synd.tolist()))<q**d
            if miss:obtained.add(i);badcounts[d]=badcounts.get(d,0)+1
            pairs+=1
    assert obtained==good,(q,obtained^good)
    assert len(good)==(q-2)*q**3+(2 if q%2 else 1)
    print('direct q=',q,'spaces=',len(orbit),'scalar classes=',len(reps),'pairs=',pairs,'scattered norm counts=',normcnt,'radius5=',len(good),'radius4=',len(reps)-len(good),'missing pairs by kernel dim=',badcounts,'PASS',flush=True)

if __name__=='__main__':
    for q in (2,3):direct(q)
    for q in (2,3,4,5):quotient(q)
