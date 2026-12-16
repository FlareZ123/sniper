"""Exact polynomial-ratio diagnostics for the fractional rank-state theorem.
Reuses the deterministic block generators of check_scalar_carry_chains8.py.
The unbounded result is analytic, not inferred from these finite cases.
"""
from itertools import product
from collections import Counter
from random import Random
import check_scalar_carry_chains8 as base


def trim(P):
    P=P[:]
    while P and not P[-1]:P.pop()
    return P


def eval_poly(P,x):
    a=0
    for c in reversed(P):a=a*x+c
    return a


def vp(a,p):
    assert a!=0
    v=0
    while a%p==0:a//=p;v+=1
    return v


def check_ratio(p,d,T,M,c,N,z,outputs):
    n=2**d;q=len(T[0]);stats=Counter(blocks=1)
    roots=[]
    for a in range(2):
        rt=[]
        for w in product(range(p),repeat=q):
            t=[sum(x*y for x,y in zip(row,w))%p for row in T]
            plus=[(c[i]*a+sum(x*y for x,y in zip(M[i],w)))%p for i in range(d)]
            minus=[(z[i]*a+sum(x*y for x,y in zip(N[i],w)))%p for i in range(d)]
            if all(not(plus[i] if t[i] else minus[i]) for i in range(d)):
                rt.append((w,sum((1<<i) for i,x in enumerate(t) if x)))
        roots.append(rt)
    B,A=map(lambda a:base.coeffs(a,n),roots)
    F=trim(base.polydiff(A,B));K=next(j for j,x in enumerate(F) if x)
    m=base.rank(M,p,q)
    assert K<=n and (m==d or K<2**(m+1))
    if K==0:
        stats['Kzero']+=1
        return stats
    assert all(A[j]==1 and B[j]==int(j==0) for j in range(K))
    # The first possible homogeneous positive support has <=p-1 roots.
    assert K>=n or B[K]<=p-1
    rows=[(c[i],)+tuple(M[i]) for i in range(d)]
    for v in outputs:
        stats['outputs']+=1
        V,U=[base.coeffs([(w,j) for w,j in rt if (v[0]*a+sum(x*y for x,y in zip(v[1:],w)))%p==0],n) for a,rt in enumerate(roots)]
        G=trim(base.polydiff(U,V));h=next(j for j,x in enumerate(G) if x)
        if h>=K:continue
        assert G[h]==1
        C=F[K];g=K-h
        if C<=0 or F[K:]!=[C*x for x in G[h:]]:continue
        stats['exact_ratio']+=1
        assert 1<=C<=p and sum(B)==C*sum(V)
        assert len(F)-len(G)==g
        if len(G)>h+1:stats['nonmonomial_zero']+=1
        if g>2**(d-1):stats['large_gain']+=1
        for f in (0,1):
            old=[(1,)+(0,)*q] if f else []
            inc=base.rank(old+rows,p,q+1)-f
            fnew=int(base.rank(old+rows+[v],p,q+1)==base.rank(old+rows,p,q+1))
            R=(p-1)*d+inc
            assert inc in (m,m+1) and inc<=d
            assert g**p<=2**(R+f-fnew),(p,d,T,M,c,N,z,v,K,h,m,inc,f,fnew)
            if inc==d-1 and f==0:
                assert 4*g<=3*2**d
                stats['defect1_free_paid']+=1
            if f==0 and fnew==1 and inc==d:
                assert 4*g<=3*2**d
                stats['full_rank_bind_paid']+=1
            if fnew==1 and m<d:
                assert g<=2**(d-1)
                stats['bound_output_low_gain']+=1
            stats[f'transition_{f}{fnew}_inc{inc}']+=1
    return stats


def forward(p,d,M,c,outputs):
    T=[[int(i==j) for j in range(d)] for i in range(d)]
    return check_ratio(p,d,T,M,c,[[0]*d for i in range(d)],[0]*d,outputs)


def separation_diagnostic():
    rng=Random(8144275);count=0
    for p,d in [(3,1),(3,3),(5,2),(7,4)]:
        for i in range(200):
            u=2*d+3+rng.randrange(5);x=p**u
            G=[rng.randint(-p**d,p**d) for j in range(1+rng.randrange(8))]
            if not any(G):G=[1]
            # Exact shifted multiples, then a sparse perturbation. Only keep
            # cases whose coefficients meet the stated uniform bound.
            g=1+rng.randrange(5);delta=rng.randrange(2)
            F=[0]*g+[p**delta*a for a in G]
            if i%2:
                F[rng.randrange(len(F))]+=rng.choice([-1,1])
            if max(map(abs,F))>2*p**d:continue
            F=trim(F);G=trim(G)
            if not F:continue
            vF=eval_poly(F,x);vG=eval_poly(G,x)
            if vF<=0 or vG<=0:continue
            b=vp(vF,p)-vp(vG,p)
            if b<=0 or vF!=p**b*vG:continue
            K=next(j for j,a in enumerate(F) if a);h=next(j for j,a in enumerate(G) if a)
            q=K-h;delta=b-u*q
            assert q>=0 and abs(delta)<=d+1
            if q>0:
                assert [p**max(-delta,0)*a for a in F]==[0]*q+[p**max(delta,0)*a for a in G]
            count+=1
    print('SEPARATION PASS',count)


if __name__=='__main__':
    base.check=forward
    base.check_general=check_ratio
    base.main()
    base.general_main()
    separation_diagnostic()
