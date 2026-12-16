#!/usr/bin/env python3
"""Exact diagnostics for centered primary-complement digit alignment.
Run alongside centered_composite102.py (same directory).
The unbounded proof does not depend on these tests.
"""
from math import gcd, prod
from itertools import product
from centered_composite102 import choose, cyclotomic_reducer, row


def raw_cohort(p, e, m, k, t):
    g = p**t
    return sum((-1)**h*choose(m,h)*sum(k-e*h-i+1
               for i in range(g,k-e*h+1,g) if i%(p*g))
               for h in range(k//e+1))


def numerator(p,e,m,k):
    l,r = divmod(k,e)
    u = r+1
    phi = e-e//p
    a = sum(r-i+1 for i in range(1,r+1) if i%p)
    return (2*a*(m-1)*(m-2)-phi*l*((e+2*u)*m-4*u-2*e*l))//2


def scalar_checks():
    cases = 0
    for p in (3,5,7,11,13):
        for e in (p,p*p):
            for m in range(3,30,2):
                for k in range(e,(e*m-3)//2+1):
                    l=k//e
                    A=raw_cohort(p,e,m,k,0)
                    V=choose(m-3,l-1)
                    assert A*l*(m-l-1)==(-1)**l*V*numerator(p,e,m,k)
                    if (k+1)%e==0:
                        assert A!=0
                    cases+=1
    return cases


def dp_case(D,p,factors):
    E=max(factors); N=prod(factors); n=D*N; cap=(n-3)//2
    A=0; temp=E
    while temp>1:
        assert temp%p==0; temp//=p; A+=1
    assert factors[0]==E
    coords=list(product(*(range(f) for f in factors)))
    ids={c:i for i,c in enumerate(coords)}
    hsub=[[ids[tuple((a-b)%f for a,b,f in zip(x,y,factors))] for x in coords] for y in coords]
    shift=[[((x//N-y//N)%D)*N+hsub[y%N][x%N] for x in range(n)] for y in range(n)]
    holes={0,N}; target=((D-1)//2)*N
    B=[[0]*n for _ in range(cap+1)]; B[0][0]=1
    used=0
    for y in range(n):
        if y in holes: continue
        used+=1
        perm=shift[y]
        for k in range(min(used,cap),0,-1):
            B[k]=[v+B[k-1][z] for v,z in zip(B[k],perm)]
    c=[prod(gcd(p**t,f) for f in factors) for t in range(A+1)]
    rD=cyclotomic_reducer(D)
    reduce={e:cyclotomic_reducer(e) for e in [p**s for s in range(1,A+1)]}
    reduce_mix={e:cyclotomic_reducer(D*e) for e in [p**s for s in range(1,A+1)]}
    rows={i:row(D,i) for i in range(1,D) if gcd(i,D)==1}
    profiles=moment_checks=0
    for k in range(D-1,cap+1,D):
        if k<2: continue
        R=[]; sign=(-1)**(k-1)
        for y in range(n):
            z=target; val=0
            for i in range(1,k+1):
                z=shift[y][z]; val+=(-1)**(i-1)*B[k-i][z]
            R.append(sign*val)
        # W_t includes the common nonzero (1-zeta^-1) factor.
        W=[]; U=[]
        for t in range(A+1):
            g=p**t; s=k//g%D; w=[0]*D
            for j in range(1,s+1):
                if gcd(j,D)==1:
                    w=[a+b for a,b in zip(w,rows[g*j%D])]
            W.append(w)
            J=k//(D*g); U.append((-1)**J*choose(N//g-1,J))
        assert not any(rD(W[0]))
        # Sum over all gamma equals N times the H=0 restriction.
        avg=rD([R[((-i)%D)*N] for i in range(D)])
        assert not any(avg), (D,p,factors,k,avg)
        pure=[0]*D
        for y in range(D): pure[-y%D]=sum(R[y*N:(y+1)*N])
        exp=[sum((c[t]-(c[t-1] if t else 0))*U[t]*W[t][j]
                 for t in range(A+1)) for j in range(D)]
        assert rD(pure)==rD(exp), (D,p,factors,k,'trivial')
        moment_checks+=2
        for s in range(1,A+1):
            e=p**s; v=A-s
            mixed=[0]*(D*e); scalar=[0]*e
            for y in range(D):
                for i,w in enumerate(coords):
                    val=R[y*N+i]
                    mixed[(-y*e-w[0]*D)%(D*e)]+=val
                    scalar[-w[0]%e]+=val
            exp=[0]*(D*e)
            for j in range(D):
                exp[j*e]=sum(c[t]*U[s+t]*(W[t][j]-W[t+1][j]) for t in range(v+1))
            assert reduce_mix[e](mixed)==reduce_mix[e](exp), (D,p,factors,k,s,'mixed')
            value=sum(c[t]*raw_cohort(p,p**(s+t),n//p**(s+t),k,t) for t in range(v+1))
            exp_scalar=[value]+[0]*(e-1)
            assert reduce[e](scalar)==reduce[e](exp_scalar), (D,p,factors,k,s,'scalar')
            moment_checks+=2
        if len(set(R[i] for i in range(n) if i not in holes))==1:
            assert all(not any(rD(w)) for w in W)
        # All examples here are cyclic complements or p<D or non-elementary.
        assert len(set(R[i] for i in range(n) if i not in holes))>1
        profiles+=1
    return profiles,moment_checks


def margin_checks():
    tests=0
    for p in (5,7,11,13,17,19):
        for D in (3,5,7,9,15,21,25):
            if gcd(p,D)!=1: continue
            for S in (p,p*p):
                for L in (p,p*p):
                    m=D*S*L
                    assert D**5*S**4*L**3>161280*p*p
                    R=m-m//p-1
                    c=(D-1)*(L-L//p)-1
                    assert c>=7 and R-c>=7 and 2*(R-6)>=m
                    assert 4*choose(R,7)>m*m*p*p*S*L*L
                    tests+=1
    return tests


if __name__=='__main__':
    print('scalar checks',scalar_checks())
    print('margin checks',margin_checks())
    cases=[(5,3,(9,)),(7,3,(9,3)),(3,5,(25,)),(9,5,(25,)),(3,5,(25,5)),(5,3,(27,)),(3,7,(49,)),(5,3,(9,9))]
    results=[dp_case(*c) for c in cases]
    print('literal profiles',sum(r[0] for r in results),'moments',sum(r[1] for r in results))
    print('PASS')
