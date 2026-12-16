#!/usr/bin/env python3
"""Exact prime-field tests for quantitative splitting, cheap rows and central selectors.
The theorems are analytic over all finite fields; these checks are diagnostics.
"""
import itertools as it
import random
from collections import Counter
import numpy as np

class Span:
    def __init__(self,p): self.p=p; self.piv={}
    def add(self,v):
        x=np.array(v,dtype=np.int64)%self.p
        for i in sorted(self.piv): x=(x-x[i]*self.piv[i])%self.p
        nz=np.flatnonzero(x)
        if not len(nz): return False
        i=int(nz[0]); self.piv[i]=(x*pow(int(x[i]),-1,self.p))%self.p
        return True
    def basis(self): return list(self.piv.values())
    def __len__(self): return len(self.piv)

def same_span(xs,ys,p):
    a=Span(p); b=Span(p)
    for x in xs: a.add(x)
    for y in ys: b.add(y)
    c=len(a); d=len(b)
    for y in ys: a.add(y)
    return c==d==len(a)

def local(n,p,s,U):
    m=1<<n; eye=np.eye(n,dtype=np.int64); ueye=np.eye(m,dtype=np.int64)
    C=np.zeros((n,m,m),dtype=np.int64)
    for i in range(n):
        for a in range(m):
            if a>>i&1: C[i,a^(1<<i),a]=(-1)**((a&((1<<i)-1)).bit_count())
    def ctr(t,w): return np.einsum('i,ijk,k->j',t,C,w)%p
    def D(i,k): return (s*(C[i]@k)-U[i]*k[0])%p
    def eq(a,b): return np.array_equal(a%p,b%p)
    R=[(C[j]@U[i]+s*C[i]@U[j]-U[j,0]*U[i]-s*U[i,0]*U[j])%p for i in range(n) for j in range(n)]
    K=Span(p); queue=[]
    def push(k):
        if K.add(k): queue.append(k)
    for r in R: push(r)
    for k in queue:
        for i in range(n): push(D(i,k))
    if len(K)<=1: return (len(K),0,0)
    W=Span(p)
    for r in R:
        W.add(r)
        for i in range(n): W.add(D(i,r))
    assert len(W)>=2
    ws=W.basis(); k=next((w for w in ws if not w[0]),None)
    if k is None: k=(ws[1]*ws[0][0]-ws[0]*ws[1][0])%p
    assert np.any(k) and not k[0]
    mask=min((a for a in range(1,m) if k[a]),key=int.bit_count)
    seq=[i for i in range(n) if mask>>i&1]
    for i in seq[:-1]:
        assert not k[0]; k=D(i,k)
    j=seq[-1]; f=int((C[j]@k)[0]%p)
    assert not k[0] and f
    h=(C[j]@k*pow(f,-1,p))%p
    assert h[0]==1
    for i in range(n):
        g=int((C[i]@k)[0]%p)
        if g: recovered=(-s*pow(g,-1,p)*D(i,D(i,k)))%p
        else:
            chi=(-pow(f,-1,p)*D(j,D(i,k)))%p
            assert eq(chi,C[i]@h)
            recovered=(s*chi-D(i,h))%p
        assert eq(recovered,U[i])
    states=[]
    for u in U:
        for mask in range(m):
            w=u.copy()
            for i in range(n):
                if mask>>i&1:
                    w2=s*(D(i,w)+U[i]*w[0]); assert eq(w2,C[i]@w); w=w2%p
            states.append(w)
    assert same_span(states,K.basis(),p)
    # Reduced dual quotient: pick independent columns t -> (C_t k)_{k in K}.
    KB=K.basis(); active=Span(p); ids=[]
    for i in range(n):
        if active.add(np.concatenate([C[i]@k for k in KB])): ids.append(i)
    # Verify row triangularity on K (hence on CK); raw multiplication can be
    # computed in H without reducing duals, since inactive duals never feed U.
    def raw(i,w,t): return ((s*(C[i]@w)+ctr(t,U[i]))%p,(w[0]*eye[i]+s*U[i,0]*t)%p)
    checks=0; row=Span(p)
    for mask in range(m):
        seq=[i for i in range(n) if mask>>i&1]; k=len(seq)
        rows=[]; actual=[]
        for w in KB:
            a=w.copy(); t=np.zeros(n,dtype=np.int64); b=w.copy(); prefix=[int(b[0])]
            for i in seq:
                a,t=raw(i,a,t); b=C[i]@b%p; prefix.append(int(b[0]))
            rows.append(prefix); actual.append(int(a[0]))
        rows=np.array(rows).T; delta=(np.array(actual)-s**k*rows[-1])%p
        sp=Span(p)
        for z in rows[:-1]: sp.add(z)
        assert not sp.add(delta)
        row.add(rows[-1]); checks+=1
    assert len(row)==len(K)
    # Faithful reduced dual coordinate functionals e C_T C_t w.
    ds=Span(p)
    for w in KB:
        for a in range(m):
            ds.add(np.array([(C[i]@w)[a] for i in ids]))
    assert len(ds)==len(ids)
    return (len(K),len(ids),checks)

def poly(r):
    out={(0,)*(r+1):1}
    for shift in (0,1):
        for a,b in it.combinations(range(shift,shift+r),2):
            q=Counter()
            for k,c in out.items():
                x=list(k); x[a]+=1; q[tuple(x)]+=c
                x=list(k); x[b]+=1; q[tuple(x)]-=c
            out={k:c for k,c in q.items() if c}
    return out

def cp(r,A,B,p):
    k=A.shape[0]; powers=[np.eye(k,dtype=np.int64)]
    for _ in range(2*r): powers.append(powers[-1]@A%p)
    val=np.zeros_like(A)
    for ex,c in poly(r).items():
        w=powers[ex[0]]
        for j in ex[1:]: w=w@B@powers[j]%p
        val=(val+c*w)%p
    return val

def run():
    rng=np.random.default_rng(1704067); count=Counter(); checks=0
    for p in (2,3,5,7):
        for n in range(1,6):
            m=1<<n
            for s in (1,-1):
                samples=[]
                if n==1 or (n==2 and p==2):
                    samples.extend(np.array(a,dtype=np.int64).reshape(n,m) for a in it.product(range(p),repeat=n*m))
                samples.extend(rng.integers(0,p,size=(n,m)) for _ in range(24))
                # Force inactive duals and nongeneric zero/line strata.
                for _ in range(8):
                    U=rng.integers(0,p,size=(n,m)); U[:,m//2:]=0; samples.append(U)
                for U in samples:
                    k,r,c=local(n,p,s,U); count['split' if k>=2 else 'exceptional']+=1; checks+=c
    polys=0
    for p in (2,3,5,7,11,101):
        for r in (1,2,3):
            for k in range(1,r+1):
                for _ in range(160):
                    A=rng.integers(0,p,size=(k,k)); B=rng.integers(0,p,size=(k,k)); Z=cp(r,A,B,p)
                    assert np.array_equal(Z,np.eye(k,dtype=np.int64)*Z[0,0]); assert k==r or not np.any(Z)
                    polys+=1
            if p>=r:
                A=np.diag(np.arange(r,dtype=np.int64)); B=np.roll(np.eye(r,dtype=np.int64),1,axis=1)
                Z=cp(r,A,B,p); assert Z[0,0] and np.array_equal(Z,np.eye(r,dtype=np.int64)*Z[0,0]); polys+=1
    print('PASS',dict(count),checks,'raw-word row triangularity checks;',polys,'central-polynomial evaluations')

if __name__=='__main__': run()
