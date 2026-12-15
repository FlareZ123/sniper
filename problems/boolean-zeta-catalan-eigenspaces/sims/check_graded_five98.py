#!/usr/bin/env python3
"""All-degree mod-25 exclusion in degree 9 mod 20, by graded specialization."""
from collections import defaultdict
from check_graded_two_adic98 import mul1, pow1, power_sum, action

def rank_columns(cols,n,p):
    bs={}
    for col in cols:
        x=[col.get(i,0)%p for i in range(n)]
        for i,b in sorted(bs.items()):
            if x[i]:
                q=x[i]
                x=[(a-q*c)%p for a,c in zip(x,b)]
        i=next((i for i,v in enumerate(x) if v),None)
        if i is not None:
            q=pow(x[i],-1,p)
            bs[i]=[q*v%p for v in x]
    return bs

def inverse(A,p,mod):
    n=len(A)
    A=[list(row)+[int(i==j) for j in range(n)] for i,row in enumerate(A)]
    for k in range(n):
        t=next(i for i in range(k,n) if A[i][k]%p)
        A[t],A[k]=A[k],A[t]
        q=pow(A[k][k],-1,mod)
        A[k]=[q*x%mod for x in A[k]]
        for i in range(n):
            if i!=k and A[i][k]:
                q=A[i][k]
                A[i]=[(a-q*b)%mod for a,b in zip(A[i],A[k])]
    return [row[n:] for row in A]

def make5(cls):
    p,mod=5,25
    D2=mul1({2:1,3:-4},{0:1,1:-4,2:4},mod)
    E=defaultdict(int)
    for j in [0,4,8]:
        for t,v in power_sum(20-2*j,mod).items(): E[j+t]=(E[j+t]+v)%mod
    aw,bw=60,100
    ap,bp=pow1(D2,5,mod),pow1(E,5,mod)
    basis=[]
    for m in range(cls,aw+bw-2,20):
        n=m//2+1; cols=[]
        for w,P in [(aw,ap),(bw,bp)]:
            for j in range((m-w)//2+1):
                cols.append({j+t:v for t,v in P.items()})
        bs=rank_columns(cols,n,p)
        basis.extend((m,m-2*j,j) for j in range(n) if j not in bs)
    n=len(basis)
    M=[[0 for _ in basis] for _ in basis]
    cache={}
    for c,(m,i,j) in enumerate(basis):
        if m not in cache:
            cs=[]; cols=[]
            for z,(deg,I,J) in enumerate(basis):
                if deg>m: break
                for u in range((m-deg)//aw+1):
                    v,r=divmod(m-deg-aw*u,bw)
                    if r: continue
                    P=mul1(pow1(ap,u,mod),pow1(bp,v,mod),mod)
                    cs.append((z,u,v))
                    cols.append({J+t:x for t,x in P.items()})
            assert len(cs)==m//2+1
            A=[[P.get(t,0) for P in cols] for t in range(m//2+1)]
            cache[m]=(cs,inverse(A,p,mod))
        cs,AI=cache[m]
        h=action(i,j,mod)
        coeff=[sum(v*h.get(t,0) for t,v in enumerate(row))%mod for row in AI]
        for (z,u,v),x in zip(cs,coeff):
            M[z][c]=(M[z][c]+x)%mod # evaluation a=b=1
    return basis,M

def smith(M,p,mod):
    n=len(M); counts=[]
    while mod>1:
        q=0
        while q<n:
            piv=next(((i,j) for i in range(q,n) for j in range(q,n)
                      if M[i][j]%p),None)
            if piv is None: break
            i,j=piv
            M[q],M[i]=M[i],M[q]
            if j!=q:
                for row in M: row[q],row[j]=row[j],row[q]
            fac=pow(M[q][q],-1,mod)
            for i in range(q+1,n):
                z=M[i][q]*fac%mod
                if z:
                    for j in range(q+1,n):
                        M[i][j]=(M[i][j]-z*M[q][j])%mod
            q+=1
        counts.append(q)
        M=[[x//p for x in row[q:]] for row in M[q:]]
        n-=q;mod//=p
    return counts+[n]

def check_generators():
    from math import comb
    gs=[
        [1,1],
        [1,0,0,0,0,1],
        [1,4,4,1,1,1,1,4,4,1],
        [1,3,4,1,0,2,0,0,2,0,1,4,3,1],
        [0,0,0,4,3,1,0,3,2,0,4,2,1,0,0,0],
        [1,2,1,0,0,3,0,4,0,0,4,0,3,0,0,1,2,1]]
    for g in gs:
        m=len(g)-1; sign=-1 if m==15 else 1
        assert all((g[i]-sign*g[m-i])%5==0 for i in range(m+1))
        for i in range(m+1):
            t=sum((comb(j,i) if i<=j else 0)*g[j]+
                  (comb(m-j,m-i) if i>=j else 0)*g[j] for j in range(m+1))
            assert (t-3*g[i])%5==0
        ev=[sum(c*pow(t,j,5) for j,c in enumerate(g))%5 for t in range(5)]+[g[-1]]
        assert ev==([0,0,1,3,0,0] if m==15 else [1,2,3,4,0,1])
    print("Six independent modular generator identities and projective evaluations: PASS")

if __name__=="__main__":
    check_generators()
    basis,M=make5(9)
    assert len(basis)==150
    assert [sum(b[0]==m for b in basis) for m in range(9,150,20)]==[5,15,25,30,30,25,15,5]
    assert smith(M,5,25)==[120,30,0]
    print("Graded degree-9-mod-20 specialization: 120 unit pivots, 30 valuation-one pivots; PASS")
