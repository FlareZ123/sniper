#!/usr/bin/env python3
"""Independent exact grid and inverse-orbit checks for the fractional-phase theorem.
All arithmetic affecting a conclusion is integer or Fraction; randomness selects
finite test cases only. The analytic manuscript, not testing, proves all-real scope.
"""
from fractions import Fraction as F
from math import gcd, lcm, ceil
from heapq import heappush, heappop
from random import Random


def shortest(q, m, edges):
    n=q*m
    inf=10**30
    d=[inf]*n
    d[0]=0
    heap=[(0,0)]
    while heap:
        c,i=heappop(heap)
        if d[i]!=c: continue
        r,s=divmod(i,m)
        for dr,ds,w in edges:
            j=((r+dr)%q)*m+(s+ds)%m
            cc=c+w
            if cc<d[j]:
                d[j]=cc
                heappush(heap,(cc,j))
    assert all(x<inf for x in d)
    return d


def gaps(m,p,j):
    pts=sorted({(i*p)%m for i in range(j)})
    return [b-a for a,b in zip(pts,pts[1:]+[pts[0]+m])]


def prefix_distances(m,p,n):
    pts={(i*p)%m for i in range(n+1)}
    return [min((k-j)%m for j in pts) for k in range(m)]


def Fcap(j,t,phi):
    return (1-phi)*min(j,t)+phi*min(j,t+1)


def Kcap(j,t,phi):
    return max(1+min(j,t),phi+min(j,t+1))


def check(q,m,p,a,phi,shift=0,grid=True):
    assert 1<=m<=q+1 and gcd(m,p)==1 and a>0 and 0<=phi<1
    h=q*a
    u=(phi+shift)/q
    L=lcm(a.denominator,u.denominator)
    M=m*L
    aL=int(a*L)
    uL=int(u*L)
    phiL=int(phi*L)
    hL=q*aL
    ds=[prefix_distances(m,p,n) for n in range(q)]
    # Independently solve the unit-circle cycle metric, including arbitrary repeats.
    f=shortest(1,L,[(0,1,1),(0,phiL,hL)])
    b=[hL+f[(s-phiL)%L] for s in range(L)]
    # Exact continuous mean/sup from grid values: each cell has slope one.
    Mf=F(sum(f),L*L)+F(1,2*L)
    Hf=F(max(f)+1,L)
    assert 2*Hf-Mf>0 and (F(2)-Mf/Hf)**2>=2
    count=0
    if grid:
        d=shortest(q,M,[(0,1,1),(1,uL,aL),(1,uL+p*L,aL)])
        for n in range(q):
            for k in range(m):
                for s in range(L):
                    z=(n*uL+k*L+s)%M
                    assert d[n*M+z]==n*aL+min(s+ds[n][k]*L,b[s]), (q,m,p,a,phi,n,k,s)
                    count+=1
        mu=F(sum(d),q*M*L)+F(1,2*L)
        D=F(max(d)+1,L)
    else:
        mu=F(sum(n*aL+min(s+ds[n][k]*L,b[s]) for n in range(q) for k in range(m) for s in range(L)),q*M*L)+F(1,2*L)
        D=F(max(n*aL+min(s+ds[n][k]*L,b[s]) for n in range(q) for k in range(m) for s in range(L))+1,L)
    if m==1 or phi>h:
        assert mu==Mf+F(q+m-2,2)*a
        assert D==Hf+(q+m-2)*a
    else:
        assert f==list(range(L))
        t=h-phi
        p_inv=pow(p,-1,m)
        ig=[gaps(m,p_inv,j) for j in range(1,m+1)]
        H=[max(g) for g in ig]
        Q=[sum(x*(x-1)//2 for x in g) for g in ig]
        T=[sum(x**3 for x in g) for g in ig]
        delta=[Q[j]-Q[j+1] for j in range(m-1)]
        split=[F(T[j]-T[j+1],3*delta[j]) for j in range(m-1)]
        fs=[Fcap(j,t,phi) for j in range(1,m)]
        ks=[Kcap(j,t,phi) for j in range(1,m)]
        es=[1+z-k for z,k in zip(fs,ks)]
        assert all(0<=e<=F(1,4) for e in es)
        assert sum(e!=0 for e in es)<=1
        for j in range(1,m):
            assert sum(s>=j for drow in ds for s in drow)==Q[j-1]
            assert max(n for n,drow in enumerate(ds) if any(s>=j for s in drow))==H[j-1]-2
            assert 0<split[j-1]<=H[j-1] and delta[j-1]<=F((m-j+1)**2,4)
        C=sum(z*d for z,d in zip(fs,delta))
        assert C==sum(Fcap(s,t,phi) for drow in ds for s in drow)
        assert mu==F(1,2)+F(q-1,2)*a+C/(q*m)
        assert D==max([1+(q-1)*a]+[(H[j]-2)*a+ks[j] for j in range(m-1)])
        E=sum(e*d for e,d in zip(es,delta))
        assert C<=(D-1+2*a)*Q[0]-a*F(T[0]-T[-1],3)+E
        if 2<=m<q and t<=m-2:
            K=ceil(t+1); eps=K-h; beta=a*m/K
            assert 0<eps<2 and 0<beta<1 and 1<=K<=m-1
            assert all(e<=eps*(2-eps)/4 for e in es)
            assert D>=1+h
            sigma=[D-1+2*a-z-a*g for z,g in zip(fs,split)]
            for j in range(1,m):
                if j<K:
                    assert H[j-1]-H[K-1]<=F(m*(K-j),K)
                    assert sigma[j-1]>=(1-beta)*(h-fs[j-1])-beta*eps
                else:
                    assert sigma[j-1]>=0
            assert beta*C<=(D-1-h+a*(m+2))*Q[0]-a*F(T[0]-T[-1],3)
            c=F(K*(m-1),2*m)/h
            M0=F(1,2)+F(q-1,2)*a+F(K*(m-1)*(m+4),6*q*m)
            assert mu<=M0+c*(D-1-h)
            R=F(2,3)-F(1,6*q*q)
            if c>=R or M0>=R*(1+h):
                X=(q-m)*(2*m-q-6)-3
                assert h*X+6*E*q/m<q*q-1
    ratio=mu/D
    if q==1:
        assert (2-ratio)**2>=2 and ratio<=1
    elif (q,m)==(2,2):
        assert (3-2*ratio)**2>=3 and ratio<=1
    else:
        R=F(2,3)-F(1,6*q*q)
        assert ratio<=R, (q,m,p,a,phi,ratio,R)
        if ratio==R:
            assert m==q and a==1 and p%m in (1,m-1), (q,m,p,a,phi)
    return count


def scalar_checks(rng,trials=100000):
    # Test the two complementary scalar implications with the WORST admissible
    # exceptional contribution, no rotation data or sampled gap size required.
    c1=c2=0
    for _ in range(trials):
        q=rng.randrange(3,1200)
        m=rng.randrange(2,q)
        den=rng.randrange(2,101)
        phi=F(rng.randrange(den),den)
        t=F(rng.randrange((m-2)*den+1),den)
        h=t+phi
        if not h: continue
        a=h/q
        K=ceil(t+1); eps=K-h
        R=F(2,3)-F(1,6*q*q)
        c=F(K*(m-1),2*m)/h
        M0=F(1,2)+F(q-1,2)*a+F(K*(m-1)*(m+4),6*q*m)
        X=(q-m)*(2*m-q-6)-3
        e=eps*(2-eps)/4
        err=F(3,2)*e*q*m # q^2 times worst normalized exceptional error
        if c>=R:
            assert h*X+err<q*q-1,("slope",q,m,t,phi)
            c1+=1
        if M0>=R*(1+h):
            assert h*X+err<q*q-1,("base",q,m,t,phi)
            c2+=1
    return c1,c2


def main():
    rng=Random(181215)
    cases=vertices=0
    # Deliberately include q=1,2, m=1, m=q+1, boundary caps and primitive
    # nonconsecutive phase differences. Independent Dijkstra on all these.
    for q in range(1,8):
        for m in range(1,q+2):
            ps=[p for p in range(m) if gcd(p,m)==1]
            if m==1: ps=[0]
            for p in ps:
                for a in [F(1,3*q),F(1,2*q),F(1,q),F(max(1,m-1),2*q),F(max(1,m-1),q),F(m,q),F(m+1,q)]:
                    for phi in [F(0),F(1,3),F(1,2),F(2,3)]:
                        vertices+=check(q,m,p,a,phi,shift=rng.randrange(m*q))
                        cases+=1
    for _ in range(350):
        q=rng.randrange(2,31)
        m=rng.randrange(1,q+2)
        p=rng.choice([p for p in range(m) if gcd(p,m)==1])
        den=rng.randrange(2,17)
        a=F(rng.randrange(1,(m+1)*den+1),den*q)
        phi=F(rng.randrange(den),den)
        vertices+=check(q,m,p,a,phi,shift=rng.randrange(m*q))
        cases+=1
    print('PASS',cases,'exact complete metrics;',vertices,'pointwise Dijkstra comparisons',flush=True)
    n1,n2=scalar_checks(rng)
    print('PASS 100000 scalar selections; slope-complement checks',n1,'base-complement checks',n2,flush=True)


if __name__=='__main__':main()
