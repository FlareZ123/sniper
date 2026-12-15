#!/usr/bin/env python3
"""Exact graded specialization certificates. NumPy is used only for int64 arithmetic."""
import numpy as np
from math import gcd,lcm,comb
from check_graded_two_adic98 import mul1,pow1

def pivot_rows(cols,n,p):
    if not cols: return set()
    A=np.zeros((n,len(cols)),dtype=np.int64)
    for j,col in enumerate(cols):
        for i,v in col.items(): A[i,j]=v%p
    q=0; rows=set()
    for i in range(n):
        js=np.flatnonzero(A[i,q:]%p)
        if not len(js): continue
        j=q+int(js[0]); A[:,[q,j]]=A[:,[j,q]]
        fac=pow(int(A[i,q]),-1,p); A[:,q]=A[:,q]*fac%p
        A[:,q+1:]=(A[:,q+1:]-A[:,q:q+1]*A[i:i+1,q+1:])%p
        rows.add(i); q+=1
        if q==A.shape[1]: break
    return rows

def inverse(A,p,mod):
    n=A.shape[0]
    A=np.concatenate([A,np.eye(n,dtype=np.int64)],axis=1)
    for k in range(n):
        js=np.flatnonzero(A[k:,k]%p)
        assert len(js)
        i=k+int(js[0]); A[[k,i]]=A[[i,k]]
        A[k]=A[k]*pow(int(A[k,k]),-1,mod)%mod
        v=A[:,k].copy(); v[k]=0
        A=(A-v[:,None]*A[k:k+1,:])%mod
    return A[:,n:]

def smith(M,p,mod):
    M=M.copy(); counts=[]
    while mod>1:
        n=len(M); q=0
        while q<n:
            nz=np.argwhere(M[q:,q:]%p)
            if not len(nz): break
            i,j=(int(x)+q for x in nz[0])
            M[[q,i]]=M[[i,q]]; M[:,[q,j]]=M[:,[j,q]]
            v=M[q+1:,q]*pow(int(M[q,q]),-1,mod)%mod
            M[q+1:,q+1:]=(M[q+1:,q+1:]-v[:,None]*M[q:q+1,q+1:])%mod
            q+=1
        counts.append(q)
        assert not np.any(M[q:,q:]%p)
        M=M[q:,q:]//p; mod//=p
    return counts+[len(M)]

class Context:
    def __init__(self,p,k):
        self.p=p; self.k=k; self.e=e=p**(k-1); self.mod=mod=p**k
        assert p in (2,3,5)
        aw,bw=(2*e,3*e) if p==2 else (2*(p+1)*e,p*(p-1)*e)
        self.aw,self.bw=aw,bw; self.stride=gcd(aw,bw)
        self.maxm=maxm=aw+bw-3
        assert maxm<lcm(aw,bw)
        # Exact signed int64 arithmetic: dot products and outer updates have
        # at most this many products of two residues (and one subtraction).
        assert (maxm+2)*mod*mod < 2**62
        self.ps=ps=np.zeros((maxm+1,maxm//2+2),dtype=np.int64)
        ps[0,0]=2; ps[1,0]=1
        for n in range(2,maxm+1):
            ps[n]=ps[n-1]
            ps[n,1:]=(ps[n,1:]-ps[n-2,:-1])%mod
        self.bc=bc=np.zeros((maxm+1,maxm+1),dtype=np.int64)
        bc[0,0]=1
        for n in range(1,maxm+1):
            bc[n,0]=1
            bc[n,1:]=(bc[n-1,1:]+bc[n-1,:-1])%mod
        if p==2:
            assert e%2==0
            self.ap={j:comb(e,j)*(-3)**j%mod for j in range(e+1)}
            self.bp={e+j:comb(e//2,j)*(-4)**j%mod for j in range(e//2+1)}
        else:
            D2={j+2:int(v) for j,v in enumerate(ps[2*p-2]) if v}
            D2[p+1]=(D2.get(p+1,0)-2)%mod
            E={}
            for j in range((p+1)//2):
                z=j*(p-1)
                for t,v in enumerate(ps[p*(p-1)-2*z]):
                    if v: E[z+t]=(E.get(z+t,0)+int(v))%mod
            self.ap,self.bp=pow1(D2,e,mod),pow1(E,e,mod)
        self.products={}
        for u in range(maxm//aw+1):
            for v in range((maxm-aw*u)//bw+1):
                self.products[u,v]=mul1(pow1(self.ap,u,mod),pow1(self.bp,v,mod),mod)

    def matrix(self,cls):
        p,mod,aw,bw,stride=self.p,self.mod,self.aw,self.bw,self.stride
        basis=[]
        for m in range(cls,self.maxm+1,stride):
            n=m//2+1; cols=[]
            for w,P in [(aw,self.ap),(bw,self.bp)]:
                for j in range((m-w)//2+1):
                    cols.append({j+t:v for t,v in P.items() if v})
            bs=pivot_rows(cols,n,p)
            basis.extend((m,m-2*j,j) for j in range(n) if j not in bs)
        n=len(basis)
        M=np.zeros((n,n),dtype=np.int64)
        for m in sorted(set(b[0] for b in basis)):
            cs=[]; cols=[]; d=m//2+1
            for z,(deg,I,J) in enumerate(basis):
                if deg>m: break
                for u in range((m-deg)//aw+1):
                    v,r=divmod(m-deg-aw*u,bw)
                    if r: continue
                    P=self.products[u,v]; cs.append((z,u,v))
                    cols.append({J+t:x for t,x in P.items() if x})
            assert len(cs)==d
            A=np.zeros((d,d),dtype=np.int64)
            for j,P in enumerate(cols):
                for i,x in P.items(): A[i,j]=x
            AI=inverse(A,p,mod)
            ci=[i for i,b in enumerate(basis) if b[0]==m]
            Hs=np.zeros((d,len(ci)),dtype=np.int64)
            for c,z in enumerate(ci):
                _,i,j=basis[z]
                Hs[:,c]=(self.bc[i,:i+1]@self.ps[j:j+i+1,:d])%mod
                Hs[j,c]=(Hs[j,c]-3)%mod
            CO=AI@Hs%mod
            assert np.array_equal(A@CO%mod,Hs)
            for h,(z,u,v) in enumerate(cs):
                M[z,ci]=(M[z,ci]+CO[h])%mod # a=b=1
        return basis,M

def certificate(p,k,classes,expected):
    C=Context(p,k)
    for cls in classes:
        B,M=C.matrix(cls)
        assert len(B)==sum(expected)
        actual=smith(M,p,C.mod)
        assert actual==expected,(p,k,cls,actual,expected)
        assert actual[-1]==0
        print("PASS",p,k,cls,"mod",C.stride,actual,flush=True)

def literal(m,p,k):
    mod=p**k; d=(m+1)//2
    def a(i,j):
        return (comb(j,i) if i<=j else 0)+(comb(m-j,m-i) if i>=j else 0)
    return np.array([[(a(i,j)+a(i,m-j)-(3 if i==j else 0))%mod
                      for j in range(d)] for i in range(d)],dtype=np.int64)

if __name__=="__main__":
    certificate(3,3,[5,11,17],[72,18,18,0])
    c81=[3,7,9,13,21,25,27,31,39,43,45,49]
    certificate(3,4,c81,[216,54,27,27,0])
    c243=[15,37,69,91,123,145]
    certificate(3,5,c243,[648,162,81,0,81,0])
    certificate(5,2,[9],[120,30,0])
    c125=[21,41,57,77]
    certificate(5,3,c125,[600,125,25,0])
    for m in range(3,202,2):
        p,k=(3,3) if m%3==2 else (3,4) if m%54 in c81 else (
            (3,5) if m%162 in c243 else (5,2) if m%20==9 else (
            (5,3) if m%100 in c125 else (0,0)))
        if p: assert smith(literal(m,p,k),p,p**k)[-1]==0,(m,p,k)
    remaining=[m for m in range(1,2700,4)
               if m%54 in (1,19,33,51) and m%20!=9 and m%100 not in c125]
    assert len(remaining)==64
    print("Literal cross-check and 64 remaining positive residues mod 2700: PASS")
