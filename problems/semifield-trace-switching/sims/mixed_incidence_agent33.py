#!/usr/bin/env python3
"""Exact degree-five mixed moments, with direct normalized plane census for small q."""
from itertools import product, combinations
from math import comb
import sys
from generic_triple_count_agent33 import Field

class Extension:
    def __init__(self,q):
        F=self.F=Field(q);self.q=q;self.Q=Q=q**5
        a,m,n=F.add,F.mul,F.neg
        self.ds=[x[::-1] for x in product(range(q),repeat=5)]
        self.enc=lambda u:sum(v*q**i for i,v in enumerate(u))
        def rem(f,g):
            c=f[:]
            for i in range(len(f)-len(g),-1,-1):
                k=c[i+len(g)-1]
                for j,v in enumerate(g):c[i+j]=a[c[i+j]][n[m[k][v]]]
            return c[:len(g)-1]
        divs=[[n[x],1] for x in range(q)]
        divs += [[c,b,1] for b,c in product(range(q),repeat=2) if all(F.eval([c,b,1],x) for x in range(q))]
        f=next(list(d)+[1] for d in self.ds if d[0] and all(any(rem(list(d)+[1],g)) for g in divs))
        self.f=f
        def mul(x,y):
            c=[0]*9
            for i,u in enumerate(self.ds[x]):
                if u:
                    for j,v in enumerate(self.ds[y]):
                        if v:c[i+j]=a[c[i+j]][m[u][v]]
            for i in range(8,4,-1):
                if c[i]:
                    for j,v in enumerate(f[:5]):c[i-5+j]=a[c[i-5+j]][n[m[c[i]][v]]]
            return self.enc(c[:5])
        def power(x,k):
            r=1
            while k:
                if k&1:r=mul(r,x)
                x=mul(x,x);k//=2
            return r
        self.mul=mul;self.power=power
        self.add=lambda x,y:self.enc(a[u][v] for u,v in zip(self.ds[x],self.ds[y]))
        self.scale=lambda x,s:self.enc(m[u][s] for u in self.ds[x])
        k=Q-1;pr=[];p=2
        while p*p<=k:
            if k%p==0:
                pr.append(p)
                while k%p==0:k//=p
            p+=1
        if k>1:pr.append(k)
        g=next(x for x in range(2,Q) if all(power(x,(Q-1)//p)!=1 for p in pr))
        vals=[1]
        for i in range(1,Q-1):vals.append(mul(vals[-1],g))
        assert len(set(vals))==Q-1
        self.inv=[0]*Q
        for i,x in enumerate(vals):self.inv[x]=vals[-i%(Q-1)]
        self.proj=[0]+[self.scale(x,F.inv[next(u for u in self.ds[x] if u)]) for x in range(1,Q)]
    def trace(self,x):
        if not hasattr(self,"trace_basis"):
            self.trace_basis=[]
            for i in range(5):
                z=self.q**i;r=z
                for _ in range(4):z=self.power(z,self.q);r=self.add(r,z)
                assert r<self.q
                self.trace_basis.append(r)
        r=0
        for u,v in zip(self.ds[x],self.trace_basis):r=self.F.add[r][self.F.mul[u][v]]
        return r
    def plane_census(self):
        q=self.q;F=self.F;planes=[];iv=self.inv;pr=self.proj
        a,m=F.add,F.mul
        coef=[(1,b,c) for b,c in product(range(q),repeat=2)]+[(0,1,c) for c in range(q)]+[(0,0,1)]
        for i,j in combinations(range(4),2):
            free=[(0,k) for k in range(i+1,4) if k!=j]+[(1,k) for k in range(j+1,4)]
            for vv in product(range(q),repeat=len(free)):
                u=[0]*4;v=[0]*4;u[i]=v[j]=1
                for (row,k),val in zip(free,vv):(u if row==0 else v)[k]=val
                W=frozenset(pr[self.enc([c0]+[a[m[c1][x]][m[c2][y]] for x,y in zip(u,v)])] for c0,c1,c2 in coef)
                assert len(W)==q*q+q+1
                planes.append((W,frozenset(pr[iv[x]] for x in W)))
        assert len(planes)==(q*q+1)*(q*q+q+1)
        assert len(set(w for w,_ in planes))==len(planes)
        M=H=0
        for i,(U,Ui) in enumerate(planes):
            for V,Vi in planes[i+1:]:
                I=U&V
                if len(I)!=q+1:continue
                r=len(U&Vi)
                M+=2*(r-1)*(r-2)
                w=next(x for x in I if x!=1)
                w2=self.mul(w,w)
                if r>1:
                    Uvec={0}|{self.scale(x,t) for x in U for t in range(1,q)}
                    Vvec={0}|{self.scale(x,t) for x in V for t in range(1,q)}
                    if any(self.add(w2,self.scale(x,F.neg[1])) in Uvec for x in Vvec):H+=2*(r-1)
        return M,H

def elliptic_Z(F):
    q=F.q;a,m,n,iv=F.add,F.mul,F.neg,F.inv
    eta=[0]+[-1]*(q-1)
    for x in range(1,q):eta[m[x][x]]=1
    four=4%F.p
    S0=S2=Z=0
    for A,B in product(range(q),range(1,q)):
        if m[A][A]==m[four][B]:continue
        t=-sum(eta[a[a[A][x]][m[B][iv[x]]]] for x in range(1,q))
        S0+=1;S2+=t*t
        Z+=t**6-5*q*t**4+6*q*q*t*t-q**3
    assert S0==(q-1)**2 and S2==(q-1)*(q*q-q-2)
    assert Z%(q-1)==0
    return Z//(q-1)

def hecke_power(p,e):
    a=[1]+[0]*(p-1)
    for step in (1,2):
        for j in range(step,p,step):
            b=[0]*p
            for k in range(min(8,(p-1)//j)+1):
                c=(-1)**k*comb(8,k)
                for i in range(p-k*j):b[i+k*j]+=c*a[i]
            a=b
    ap=a[p-1];t0,t1=2,ap
    for _ in range(2,e+1):t0,t1=t1,ap*t1-p**7*t0
    return t1

def count(q):
    K=Extension(q);F=K.F;Q=K.Q;N=(Q-1)//(q-1)
    ns=[0]*(q**4)
    for x in range(q,Q):
        for d in range(1,q):
            xi=K.add(x,K.scale(K.inv[x],d))//q
            assert xi
            ns[xi]+=1
    ss=sum(n*n for n in ns)
    assert sum(ns)==(Q-q)*(q-1)
    assert ss%(q-1)==0
    M=(N-1)*(6*q*q-4*q-2)+ss//(q-1)
    H=(N-1)*q*(q+3)
    if F.p==2:
        tracepairs=sum(K.trace(x)==1 and K.trace(K.inv[x])==1 for x in range(q,Q))
        expected=(N-1)*(6*q*q-4*q-2)+q*q*(q-1)*(q**4-1)+q*q*tracepairs
        assert M==expected,(q,M,expected)
        assert tracepairs==q**3-(-1)**F.n*q
        detail=f'tracepair={tracepairs}'
    else:
        Z=elliptic_Z(F)
        expected=(N-1)*(6*q*q-4*q-2)+q*q*(q-1)*(q**4-1)+q**5+q*q+2+Z
        assert M==expected,(q,M,expected)
        assert Z==-2-hecke_power(F.p,F.n)
        detail=f'Z={Z}, Hecke trace={-Z-2}'
    if q<=5:
        direct=K.plane_census()
        assert direct==(M,H),(q,direct,(M,H))
        detail+=' direct plane census PASS'
    print(f'q={q}, M={M}, H={H}, {detail}',flush=True)
if __name__=='__main__':
    for q in map(int,sys.argv[1:]):count(q)
