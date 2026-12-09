"""Finite checks for the two-code construction. Python 3, numpy, sympy.
Tests exact coverage at the first appended coordinate, exact pair distances
through every field evaluation (including all poles), and all palette bounds.
The proof, not this finite test, establishes arbitrary sizes/tails.
"""
from itertools import product
import numpy as np
from sympy.polys.galoistools import gf_irreducible_p
from sympy.polys.domains import ZZ

class Field:
    def __init__(self,p,n):
        self.p,self.n,self.N=p,n,p**n
        N=self.N
        self.digits=[tuple((v//p**i)%p for i in range(n)) for v in range(N)]
        if n==1: f=[1,0]
        else:
            f=next([1,*co] for co in product(range(p),repeat=n) if co[-1] and gf_irreducible_p([1,*co],p,ZZ))
        mod=f[::-1][:-1]
        self.add=np.array([[sum((a+b)%p*p**i for i,(a,b) in enumerate(zip(u,v))) for v in self.digits] for u in self.digits],dtype=int)
        self.neg=np.array([sum((-a)%p*p**i for i,a in enumerate(u)) for u in self.digits],dtype=int)
        mul=np.zeros((N,N),dtype=int)
        for a,b in product(range(N),repeat=2):
            c=[0]*(2*n-1)
            for i,j in product(range(n),repeat=2): c[i+j]=(c[i+j]+self.digits[a][i]*self.digits[b][j])%p
            for i in range(2*n-2,n-1,-1):
                for j in range(n):c[i-n+j]=(c[i-n+j]-c[i]*mod[j])%p
            mul[a,b]=sum(c[i]*p**i for i in range(n))
        self.mul=mul
        self.inv=np.array([0]+[int(np.flatnonzero(mul[a]==1)[0]) for a in range(1,N)])
    def power(self,a,e):
        z=1
        while e:
            if e&1:z=int(self.mul[z,a])
            a=int(self.mul[a,a]); e//=2
        return z
    def sum(self,x):
        z=0
        for y in x:z=int(self.add[z,y])
        return z
    def trace(self,a,q,r):return self.sum(self.power(a,q**i) for i in range(r))
    def sub(self,a,b):return int(self.add[a,self.neg[b]])
    def dot(self,a,b):return self.sum(self.mul[x,y] for x,y in zip(a,b))
    def div(self,a,b):assert b; return int(self.mul[a,self.inv[b]])

def check(p,e,m):
    q=p**e;r=1
    while q**r<m:r+=1
    assert r>=2
    R=q**r;f=Field(p,e*r);sub=[x for x in range(R) if f.power(x,q)==x]
    assert len(sub)==q
    words=list(product(sub,repeat=m)); D=m*(q-1);Q=D+1;K=min(Q,R)
    u=list(range(m)); c=[1]*m
    C1=[x for x in words if f.sum(x)==0 and f.dot(u,x)<K]
    tau1=[f.dot(u,x) for x in C1]
    theta=next(x for x in range(R) if x not in sub)
    types=[f.add[1,f.mul[theta,b]] for b in sub]+[theta]
    assert len(set(types))==q+1
    c0=[int(types[i%(q+1)]) for i in range(m)]
    H={int(v):[z for z in range(R) if f.trace(int(f.mul[v,z]),q,r)==0] for v in types}
    common=set.intersection(*(set(h) for h in H.values())); assert len(common)==R//q**2
    private={v:sorted(set(h)-common) for v,h in H.items()}; available=sorted(common);u0=[]
    for v in c0:u0.append((private[v] if private[v] else available).pop(0))
    assert len(set(u0))==m
    w0=[int(f.mul[v,z]) for v,z in zip(c0,u0)]
    assert all(f.trace(w,q,r)==0 for w in w0)
    W=[z for z in range(R) if f.trace(z,q,r)==0]; enc={z:i for i,z in enumerate(W)}
    C0=[x for x in words if f.dot(c0,x)==0]
    tau0=[enc[f.dot(w0,x)] for x in C0]
    assert len(C0)==q**(m-2) and len(C1)==K*q**(m-1-r)>len(C0)
    for C,tau,u,c in [(C0,tau0,u0,c0),(C1,tau1,u,[1]*m)]:
        arr=np.array(C); tags=np.array(tau)[:,None]; code=np.concatenate([arr,tags],axis=1)
        # Verify exact covering radius <=2 in prefix plus first tail.
        for x in words:
            dist=(arr!=x).sum(axis=1)
            if dist.min()>1:
                assert set(np.array(tau)[dist==2])==set(range(Q))
        def mindist(A):
            return min(int((A[i+1:]!=A[i]).sum(axis=1).min()) for i in range(len(A)-1))
        assert mindist(code)>=3
        evals=[z for z in range(R) if z not in u]+u
        for l,z in enumerate(evals,1):
            weights=[f.div(c[i],f.sub(z,u[i])) if z!=u[i] else 0 for i in range(m)]
            vals=[f.dot(weights,x) for x in C]
            if z in u:
                i=u.index(z); vals=[R*sub.index(x[i])+v for x,v in zip(C,vals)]
            assert max(vals)<1+2**l*D
            code=np.column_stack([code,vals]); assert mindist(code)>=l+3
    print(f'q={q}, m={m}, R={R}, first alphabet={Q}, small={len(C0)}, large={len(C1)}, checked every prefix covering radius and all {R} field evaluation tags',flush=True)

if __name__=='__main__':
    for p,e,ms in [(2,1,range(3,10)),(3,1,range(4,8)),(2,2,[5,6])]:
        for m in ms:check(p,e,m)
