#!/usr/bin/env python3
"""Exact CRT certificates, optional tiny bivariate actual v-profile census."""
from itertools import combinations
from math import gcd, prod, factorial


def construct(n, q):
    m = n - 1
    L = 2*m + 1
    M = 2*L*factorial(m)*q
    a = [i*M+1 for i in range(1, m+1)]
    r = [i*(A-1)//L for i,A in enumerate(a, 1)]
    assert all(gcd(A,B)==1 for A,B in combinations(a,2))
    assert all(gcd(A,R)==1 for A,R in zip(a,r))
    N = prod(a)
    t = [(N//A)*R for A,R in zip(a,r)]
    w = [pow(T, -1, A) for T,A in zip(t,a)]
    D = max(max(a), sum(w))
    exps = [(0,)*m+(D,)]
    exps += [tuple(A if j==i else 0 for j in range(m))+(D-A,) for i,A in enumerate(a)]
    exps += [tuple(w)+(D-sum(w),)]
    assert len(set(exps))==n+1 and all(sum(e)==D and min(e)>=0 for e in exps)
    assert all(min(e[j] for e in exps)==0 for j in range(n))
    t_all = t + [0]
    for i,T in enumerate(t):
        assert all((T*W-int(i==j))%A==0 for j,(A,W) in enumerate(zip(a,w)))
    diffs = [abs(T-U) for T,U in combinations(t_all,2)]
    assert all(2*L*d>=N and 2*d<N for d in diffs)
    delta = min(diffs)
    # Construct simultaneous unit-root relations in all n coordinates.
    zs=[]
    for i,T in enumerate(t):
        z = [(int(i==j)-T*W)//A for j,(A,W) in enumerate(zip(a,w))]
        z = [-T-sum(z)]+z+[T]
        assert sum(z)==0
        assert [sum(c*e[j] for c,e in zip(z,exps)) for j in range(n)] == [int(j==i)-int(j==m) for j in range(n)]
        zs.append(z)
    b=[max(0,max(-z[j] for z in zs)) for j in range(n+1)]
    b[0]+=1
    k=sum(b)
    u=[sum(c*e[j] for c,e in zip(b,exps))-int(j==m) for j in range(n)]
    assert min(u)>=0 and sum(u)==D*k-1 and 2*(k-1)<=n*N
    for i,z in enumerate(zs):
        c=[x+y for x,y in zip(b,z)]
        assert min(c)>=0 and sum(c)==k
        assert [sum(x*e[j] for x,e in zip(c,exps)) for j in range(n)]==[u[j]+int(i==j) for j in range(n)]
    return D,N,delta,k,exps


def actual_bivariate(exps, upper, lower):
    """For gcd-one equigenerated bivariate ideals, v is min adjacent staircase socle degree."""
    D=sum(exps[0]); A={e[0] for e in exps}; S={0}
    for k in range(1,upper+1):
        S={s+a for s in S for a in A}
        T=sorted(S)
        # Every adjacent pair of generator products yields the socle x^(b-1)y^(kD-a-1).
        v=k*D+min(b-a for a,b in zip(T,T[1:]))-2
        if v==k*D-1:
            assert lower<=k<=upper
            return k
    raise AssertionError('no eventual witness')


if __name__=='__main__':
    checked=0; roots=0; small=[]
    for n in range(2,13):
        for q in range(1,41):
            D,N,delta,k,exps=construct(n,q)
            roots+=n*(n-1)//2
            checked+=1
            if n==2:
                s=actual_bivariate(exps,k,delta)
                small.append((D,delta,s,k))
    print(f'PASS {checked} CRT ideals; {roots} pairwise root obstructions; 40 literal bivariate profiles')
    print('sample bivariate (D, lower, actual, explicit upper):',small[:5])
    for n in range(2,7):
        D,N,delta,k,_=construct(n,1)
        print(n,D,N,delta,k)
