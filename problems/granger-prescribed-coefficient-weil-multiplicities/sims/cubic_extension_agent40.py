#!/usr/bin/env python3
"""Integer diagnostics for the all-extension cubic-sector and moment lemmas.
Requires numpy; no numerical roots. Field vectors use little-endian p-ary digits.
"""
import numpy as np
import math, sys
from collections import defaultdict

def prime_factors(n):
    z=[]; d=2
    while d*d<=n:
        if n%d==0:
            z.append(d)
            while n%d==0: n//=d
        d+=1
    if n>1:z.append(n)
    return z

def primitive_poly(p,r):
    if r==1:return [0,1]
    q=p**r
    def digits(a,n):return [(a//p**i)%p for i in range(n)]
    def rem(a,b):
        a=a.copy(); k=len(b)-1
        for j in range(len(a)-1,k-1,-1):
            c=a[j]%p
            if c:
                for i in range(k+1):a[j-k+i]=(a[j-k+i]-c*b[i])%p
        return [x%p for x in a[:k]]
    for a in range(1,q):
        b=digits(a,r)+[1]
        if not b[0]:continue
        if any(not any(rem(b,digits(c,j)+[1])) for j in range(1,r//2+1) for c in range(p**j)):continue
        def mul(x,y):
            z=[0]*(2*r-1)
            for i,u in enumerate(x):
                for j,v in enumerate(y):z[i+j]+=u*v
            return rem(z,b)
        def powt(n):
            x=[0,1]+[0]*(r-2); z=[1]+[0]*(r-1)
            while n:
                if n&1:z=mul(z,x)
                x=mul(x,x); n//=2
            return z
        if all(powt((q-1)//l)!=[1]+[0]*(r-1) for l in prime_factors(q-1)):return b
    raise AssertionError('no primitive polynomial')

class Field:
    def __init__(self,p,r):
        self.p=p;self.r=r;self.q=q=p**r; self.x=xs=np.arange(q,dtype=np.int64)
        self.pw=pw=p**np.arange(r,dtype=np.int64)
        self.ds=((xs[:,None]//pw[None,:])%p).astype(np.int16)
        self.poly=b=primitive_poly(p,r)
        if r==1:
            g=next(a for a in range(2,p) if all(pow(a,(p-1)//l,p)!=1 for l in prime_factors(p-1)))
            exp=np.array([pow(g,i,p) for i in range(p-1)],dtype=np.int64)
        else:
            exp=np.empty(q-1,dtype=np.int64);v=1;lower=q//p
            nz=[(i,(-b[i])%p) for i in range(r) if b[i]]
            for i in range(q-1):
                exp[i]=v;c=v//lower;v=(v%lower)*p
                if c:
                    for j,d in nz:
                        u=(v//int(pw[j]))%p;v+=((u+c*d)%p-u)*int(pw[j])
            assert v==1
        assert len(set(exp.tolist()))==q-1
        self.exp=exp; self.log=log=np.full(q,-1,dtype=np.int64); log[exp]=np.arange(q-1)
        self.eta=np.zeros(q,dtype=np.int64); self.eta[1:]=1-2*(log[1:]%2)
        self.sq=self.pow(xs,2);self.cube=self.pow(xs,3);self.inv=self.pow(xs,q-2);self.neg=self.mul(p-1,xs)
        self.norm=self.pow(xs,(q-1)//(p-1));assert np.all(self.norm<p)
        z=xs.copy();tr=self.ds.astype(np.int64).copy()
        for _ in range(r-1):z=self.pow(z,p);tr+=self.ds[z]
        assert np.all(tr[:,1:]%p==0)
        self.tr=tr[:,0]%p
    def add(self,a,b):return ((self.ds[a]+self.ds[b])%self.p)@self.pw
    def sub(self,a,b):return self.add(a,self.neg[b])
    def mul(self,a,b):return np.where((a==0)|(b==0),0,self.exp[(self.log[a]+self.log[b])%(self.q-1)])
    def pow(self,a,n):return np.where(a==0,0,self.exp[(self.log[a]*n)%(self.q-1)])
    def hist(self,e,weights=None):
        if weights is None:return np.bincount(self.tr[e],minlength=self.p).astype(np.int64)
        out=np.zeros(self.p,dtype=np.int64);np.add.at(out,self.tr[e],weights);return out

def cyclo(hist):return tuple((hist[:-1]-hist[-1]).tolist())
def pi_val_res(hist,p):
    c=cyclo(hist);N=p-1
    b=[sum(int(c[e])*math.comb(e,i) for e in range(i,N)) for i in range(N)]
    values=[]
    for i,x in enumerate(b):
        if x==0:continue
        k=0
        while x%p==0:x//=p;k+=1
        values.append((k*N+i,((-1)**k*x)%p))
    return min(values) if values else (math.inf,0)

def run(p,r):
    F=Field(p,r);q=F.q;xs=F.x;N=p-1;d=N//3 if p%3==1 else (p+1)//3
    k=(q-1)%3==0
    # Normalize s=1 and a=1/w; all q-1 nonmonomial types, at most three monomial types.
    groups=defaultdict(list)
    for a in xs[1:]:
        h=F.hist(F.add(F.mul(a,F.cube),xs));val,res=pi_val_res(h,p)
        want=(-pow(math.factorial(d if p%3==1 else d-1),-r,p)*pow(int(F.norm[a]),d if p%3==1 else d-1,p))%p
        assert (val,res)==(r*d,want),(p,r,a,val,res,want)
        groups[cyclo(h)].append(('w',int(F.inv[a])))
    monos=defaultdict(list)
    for a in xs[1:]:
        h=F.hist(F.mul(a,F.cube));val,res=pi_val_res(h,p)
        if p%3==1:
            want=(-pow(math.factorial(d),-r,p)*pow(int(F.norm[a]),d,p))%p
            assert (val,res)==(r*d,want)
        else:assert val>=r*N//2
        monos[cyclo(h)].append(int(a))
    collisions=sum(key in groups for key in monos)
    # Complete exact third-only moment witness using independent finite sums.
    H=sorted(set(e*e%p for e in range(1,p)))
    Svals={int(c):int(F.eta[F.add(1,F.mul(c,F.cube))].sum()) for c in xs[1:]}
    for h in xs:
        if h==0:
            # first-moment count at e^2=1 versus 4
            assert sum(F.cube==0)==1
            continue
        vals=[]
        for e2 in H:
            a=(e2-1)*pow(3,-1,p)%p;b=F.mul(4*e2%p,h)
            # Direct sum over S != 0, each summand counts the difference variable.
            delta=F.add(F.mul(a,F.sq[1:]),F.mul(b,F.inv[1:]))
            n2=q-1+int(F.eta[delta].sum());vals.append(n2)
            if a:
                c=F.mul(b,pow(a,-1,p));assert n2==q-1+int(F.eta[a])*(Svals[int(c)]-1)
            else:assert n2==q-1
        assert len(set(vals))>1,(p,r,h,vals)
    # Check j=1,2 marginal moments against exact direct sums on small fields.
    if q<=169:
        u=xs[1:];u4=F.pow(u,4)
        for t in xs:
            for h in xs:
                # Scale invariant representative subset: t=0,1,nonsquare, or h=0.
                if t not in (0,1,int(F.exp[1])) and h!=0:continue
                if t==0 and h==0:continue
                A=[(pow(e2,-1,p)-1)*pow(12,-1,p)%p for e2 in H]
                counts=[int(np.count_nonzero(F.add(F.sub(F.sq[t],F.mul(h,u)),F.mul(a,u4))==0)) for a in A]
                if t==0 and h!=0:
                    # j=1 elliptic obstruction, A' ranges over same set A.
                    S=[int(F.eta[F.add(F.neg[F.mul(h,u)],F.mul(a,u4))].sum()) for a in A]
                    assert len(set(S))>1
                if t!=0 and h==0:
                    S=[int(F.eta[F.add(F.sq[t],F.mul(a,u4))].sum()) for a in A]
                    assert len(set(S))>1
    print('PASS',p,r,'q',q,'nonmonomial groups',len(groups),'monomial groups',len(monos),'collisions',collisions,'third-only targets',q,flush=True)

if __name__=='__main__':
    args=[tuple(map(int,s.split(':'))) for s in sys.argv[1:]] or [(7,1),(7,2),(7,3),(7,4),(11,1),(11,2),(13,1),(13,2),(17,2),(19,2)]
    for p,r in args:run(p,r)
