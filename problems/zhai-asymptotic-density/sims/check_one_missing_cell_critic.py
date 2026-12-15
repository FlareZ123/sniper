#!/usr/bin/env python3
"""Independent exact tick-grid Dijkstra vs one-missing-cell relaxation."""
from fractions import Fraction as F
from heapq import heappush, heappop
from math import gcd
from random import Random

def actual(q, m, mesh, u, p, a):
    W=m*mesh
    d=[10**18]*(q*W)
    d[0]=0
    heap=[(0,0)]
    while heap:
        val,i=heappop(heap)
        if val!=d[i]: continue
        n,z=divmod(i,W)
        for nn,zz,c in ((n,(z+1)%W,1),
                         ((n+1)%q,(z+u)%W,a),
                         ((n+1)%q,(z+u+p*mesh)%W,a)):
            j=nn*W+zz
            if val+c<d[j]:
                d[j]=val+c
                heappush(heap,(d[j],j))
    return d

def relaxed(q,m,mesh,u,p,a):
    W=m*mesh
    out=[]
    for n in range(q):
        starts=[10**18]*W
        k=0
        # The fixed n-jump route plus forward motion costs < n*a+W.
        while k*q*a<W:
            count=n+k*q
            for j in range((n+1) if k==0 else m):
                i=(count*u+j*p*mesh)%W
                starts[i]=min(starts[i],count*a)
            k+=1
        # On the doubled ring, all weighted starts at or before z compete.
        v=10**18
        for z in range(2*W):
            v=min(v+1,starts[z%W])
            if z>=W: out.append(v)
    return out

def stats(ds,mesh):
    return F(2*sum(ds)+len(ds),2*len(ds)*mesh),F(max(ds)+1,mesh)

def moments(j,m,p):
    inv=pow(p,-1,m)
    b=sorted((i*inv)%m for i in range(j))
    gaps=[y-x for x,y in zip(b,b[1:]+[b[0]+m])]
    return max(gaps),sum(g*(g-1)//2 for g in gaps),sum(g**3 for g in gaps)

def verify(q,mesh,u,p,A):
    m=q+2; W=m*mesh
    a=F(A,mesh); h=q*a; phi=F((q*u)%mesh,mesh)
    ds=actual(q,m,mesh,u,p,A); rs=relaxed(q,m,mesh,u,p,A)
    missing=(q*u+(m-1)*p*mesh)%W
    affected={(missing+i)%W for i in range(mesh)}
    assert all(0<=v-r<=mesh and (v==r or i in affected)
               for i,(v,r) in enumerate(zip(ds,rs))), (q,mesh,u,p,A)
    mu,D=stats(ds,mesh); mu0,D0=stats(rs,mesh)
    assert mu0<=mu<=mu0+F(1,q*m) and D>=D0
    if phi<=h:
        t=h-phi
        Q=[None]+[moments(j,m,p) for j in range(1,m+1)]
        ff=[F(0)]; kk=[F(1)]; ee=[F(0)]
        for j in range(1,m):
            Fj=(1-phi)*min(j,t)+phi*min(j,t+1)
            Kj=max(1+min(j,t),phi+min(j,t+1))
            ej=1+Fj-Kj
            assert 0<=ej<=F(1,4)
            ff.append(Fj); kk.append(Kj); ee.append(ej)
        delta=[0]+[Q[j][1]-Q[j+1][1] for j in range(1,m)]
        assert all(delta[j]>0 for j in range(1,m))
        N=[0]*m
        for n in range(q):
            anchors={(j*p)%m for j in range(n+1)}
            for ell in range(m):
                d=min((ell-v)%m for v in anchors)
                for j in range(1,d+1): N[j]+=1
        assert all(N[j]==Q[j][1]-(j==1) for j in range(1,m))
        C=sum(ff[j]*delta[j] for j in range(1,m))-ff[1]
        assert mu0==F(1,2)+(q-1)*a/2+C/(q*m)
        DD=max([1+(q-1)*a]+[(Q[j][0]-2-(j==1))*a+kk[j]
                            for j in range(1,m)])
        assert D0==DD
        E=6*sum(ee[j]*delta[j] for j in range(1,m))/(q*m)
        rhs=3*(D-1)/q+(q-5)*a+6*a*delta[1]/(q*m)+E+6*(1-ff[1])/(q*m)
        assert 6*(mu-D/2)<=rhs
        if q>=4 and h<m:
            assert rhs < D*(1-F(1,q*q)), (q,mesh,u,p,A,mu,D,rhs)
        if q==3 and h<m:
            assert rhs<D
    else:
        assert mu0/D0<=F(3,5)
    target=F(2,3) if q==3 else F(2,3)-F(1,6*q*q)
    assert mu/D<target, (q,mesh,u,p,A,mu,D,target)
    return len(ds),phi<=h

def main():
    rng=Random(202612150819)
    cases=points=defect=0
    # Exhaustive small rational meshes (including all integer common phases)
    for q in (3,4,5):
        m=q+2
        for mesh in (2,3,4):
            for u in range(m*mesh):
                for p in range(1,m):
                    if gcd(p,m)!=1: continue
                    for a in range(1,2*mesh+1):
                        n,k=verify(q,mesh,u,p,a)
                        cases+=1; points+=n; defect+=k
    # Broader exact, reproducible samples, including supercritical costs.
    for q in range(6,23):
        m=q+2; ps=[p for p in range(1,m) if gcd(p,m)==1]
        for _ in range(80):
            mesh=rng.choice((3,4,5,7,11,13))
            n,k=verify(q,mesh,rng.randrange(m*mesh),rng.choice(ps),
                       rng.randrange(1,2*mesh+1))
            cases+=1; points+=n; defect+=k
    # Cheap-cycle branch: force phi>h with many potentially useful cycles.
    cheap=0
    for q in range(3,13):
        m=q+2; ps=[p for p in range(1,m) if gcd(p,m)==1]
        mesh=5*q+1  # coprime to q, so every fractional phase is reachable
        inv=pow(q,-1,mesh)
        for _ in range(36):
            a=rng.randrange(1,4)
            residue=rng.randrange(q*a+1,mesh)
            u=(residue*inv)%mesh + rng.randrange(m)*mesh
            n,k=verify(q,mesh,u,rng.choice(ps),a)
            assert not k
            cases+=1; points+=n; cheap+=1
    print(f"PASS: {cases} full metrics, {points} exact pointwise comparisons, "
          f"{defect} inverse-arrival/cubic checks, {cheap} targeted cheap-cycle cases")
if __name__=="__main__":
    main()
