"""Exact moment/flux regressions, not a proof of the analytic theorem."""
from fractions import Fraction as F
from math import factorial
from random import Random


def comps(d,k):
    if k==1:
        yield (d,)
    else:
        for i in range(d+1):
            for tail in comps(d-i,k-1):
                yield (i,)+tail


def moments(r,d):
    """E[(r dot s)^d s_j] for uniform simplex."""
    k=len(r)
    factor=F(factorial(d)*factorial(k-1),factorial(k+d))
    out=[F(0)]*k
    for a in comps(d,k):
        mon=F(1)
        for ri,ai in zip(r,a):
            mon*=ri**ai
        for j in range(k):
            out[j]+=factor*(a[j]+1)*mon
    return out


def facet_matrix(r,d):
    k=len(r)
    cols=[]
    for i in range(k):
        q=moments(r[:i]+r[i+1:],d)
        cols.append(q[:i]+[F(0)]+q[i:])
    return [[cols[i][j] for i in range(k)] for j in range(k)]


def solve(A,b):
    k=len(b); A=[row[:]+[bi] for row,bi in zip(A,b)]
    for j in range(k):
        p=next(i for i in range(j,k) if A[i][j])
        A[j],A[p]=A[p],A[j]
        v=A[j][j]; A[j]=[x/v for x in A[j]]
        for i in range(k):
            if i!=j:
                v=A[i][j]; A[i]=[x-v*y for x,y in zip(A[i],A[j])]
    return [row[-1] for row in A]


def gaps(r,c,d,u):
    D=[u+(1-u)*ri for ri in r]
    b=[ri/di for ri,di in zip(r,D)]
    V=moments(b,d); M=facet_matrix(b,d)
    E=[sum(ci*di/u*mi for ci,di,mi in zip(c,D,row))-vj
       for row,vj in zip(M,V)]
    return E,b,D


def check_quadratic(r):
    k=len(r); S=sum(r); e=sum(r[i]*r[j] for i in range(k) for j in range(i))
    B=F(k-1,k*(k+1)); A=B*S/e
    c=[A*x+B for x in r]
    M=facet_matrix(r,1); V=moments(r,1)
    assert all(sum(x*y for x,y in zip(row,c))==v for row,v in zip(M,V))
    # Flux on each facet at each vertex; homogeneous linear identities.
    for i in range(k):
        for j in range(k):
            if i!=j:
                assert A*r[i]*r[j]+B*r[j]==c[i]*r[j]
    # Sum of D_ij^2[s_i s_j(A r_i r_j+B g)/(k-1)] at all vertices.
    for l in range(k):
        s=[F(i==l) for i in range(k)]; g=r[l]
        val=sum((-2*(A*r[i]*r[j]+B*g)+2*B*(s[j]-s[i])*(r[i]-r[j]))/(k-1)
                for i in range(k) for j in range(i+1,k))
        assert val==-g


def main():
    rng=Random(1802); cnt=0; quad=0
    for k in range(2,7):
        for _ in range(30):
            r=[F(rng.randrange(1,30),rng.randrange(1,20)) for _ in range(k)]
            check_quadratic(r); quad+=1
        for d in range(1,5):
            eps=F(1,800*k*(d+2))
            for _ in range(8):
                r=[1+eps*F(rng.randrange(-10,11),10) for _ in range(k)]
                c=solve(facet_matrix(r,d),moments(r,d))
                assert all(x>0 for x in c)
                assert gaps(r,c,d,F(1))[0]==[0]*k
                for u in (F(1,10),F(1,2),F(2,3),F(9,10),F(99,100)):
                    E,b,D=gaps(r,c,d,u); hmin=min(b)**d; hmax=max(b)**d
                    if u<=F(1,2):
                        assert min(ci*di/u*hmin for ci,di in zip(c,D))>=hmax/k
                    else:
                        assert min(E)>0
                        o=[x/sum(E) for x in E]
                        assert all(ci*di/u*hmin >= F(k-1,k)*oi*hmax
                                   for ci,di,oi in zip(c,D,o))
                    cnt+=1
    print(f'PASS: {quad} exact quadratic moment/flux cases; {cnt} rational slice-certificate cases')

if __name__=='__main__':
    main()
