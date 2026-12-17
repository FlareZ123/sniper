#!/usr/bin/env python3
"""Finite diagnostics for the cap-transfer proof; general proof is in manuscript."""
from itertools import product
from functools import lru_cache


@lru_cache(None)
def conv(ws):
    a = [1]
    for w in ws:
        assert w >= 0
        b = [0] * (len(a)+w)
        for i,v in enumerate(a):
            for j in range(w+1):
                b[i+j] += v
        a = b
    return tuple(a)


def coefficient(a, t):
    return a[t] if 0 <= t < len(a) else 0


def count(p, a):
    return coefficient(conv(tuple(p)), a) if all(x >= 0 for x in p) else 0


def check_fiber(p,q,h,e,A,B):
    L = tuple(max(0,z-b) for z,b in zip(e,q))
    U = tuple(min(z,a) for z,a in zip(e,p))
    if any(u<l for l,u in zip(L,U)):
        return 0
    P = conv(tuple(u-l for l,u in zip(L,U)))
    j = sum(U)-A
    original = coefficient(P,A-sum(L))
    if not original:
        return 0
    assert original == coefficient(P,j)
    LL = tuple(max(0,z-b+h) for z,b in zip(e,q))
    UU = tuple(min(z,a+h) for z,a in zip(e,p))
    dl = [a-b for a,b in zip(LL,L)]
    du = [a-b for a,b in zip(UU,U)]
    assert all(0<=l<=u<=h for l,u in zip(dl,du))
    assert all(z-l-u>=d for z,l,u,d in zip(e,L,U,dl))
    Q = conv(tuple(u-l for l,u in zip(LL,UU)))
    i = A-h-sum(LL)
    assert i>=j and len(Q)-1-i>=j
    assert coefficient(Q,i)>=coefficient(Q,j)>=original
    return 1


def check_transfer(p,q,h,full=False):
    checks=fibers=0
    pp=tuple(x+h for x in p)
    qq=tuple(x-h for x in q)
    for A in range(sum(p)+1):
        for B in range(sum(q)+1):
            if A-B<h:
                continue
            assert count(p,A)*count(q,B)<=count(pp,A-h)*count(qq,B+h), (p,q,h,A,B)
            checks+=1
            if full:
                for e in product(*(range(a+b+1) for a,b in zip(p,q))):
                    if sum(e)==A+B:
                        fibers+=check_fiber(p,q,h,e,A,B)
    return checks,fibers


def first_max(n,S,k,t):
    return count(tuple(k-int(i<t) for i in range(n-1)),S-k)


def literal(n,S):
    a=[0]*(S+1)
    for x in product(range(S+1),repeat=n):
        if sum(x)==S:
            a[max(x)]+=1
    return a


def main():
    # Arbitrary heterogeneous cap transfers, including multi-unit shifts.
    checks=fibers=0
    for m in range(1,4):
        for p in product(range(3),repeat=m):
            for gaps in product(range(1,4),repeat=m):
                q=tuple(a+b for a,b in zip(p,gaps))
                for h in range(1,min(gaps)+1):
                    a,b=check_transfer(p,q,h,m<=2)
                    checks+=a;fibers+=b
    # Exhaustively check each first-maximum pair; not just the summed result.
    pairs=0
    for n in range(2,13):
        for S in range(41):
            a=[sum(first_max(n,S,k,t) for t in range(n)) for k in range(S+1)]
            if n<=4 and S<=8:
                assert a==literal(n,S)
            for k in range(1,S):
                f0=[first_max(n,S,k-1,t) for t in range(n)]
                f1=[first_max(n,S,k,t) for t in range(n)]
                f2=[first_max(n,S,k+1,t) for t in range(n)]
                for t in range(n):
                    for u in range(n):
                        assert f0[t]*f2[u]<=f1[t]*f1[u],(n,S,k,t,u)
                        pairs+=1
                assert a[k]**2>=a[k-1]*a[k+1]
    # Fixed-sum fibers from the exact first-maximum cap geometry.
    first_fibers=0
    for m in range(1,6):
        for k in range(1,5):
            for t in range(m+1):
                for u in range(m+1):
                    p=tuple(k-1-int(i<t) for i in range(m))
                    q=tuple(k+1-int(i<u) for i in range(m))
                    if min(p)<0:
                        continue
                    for e in product(*(range(a+b+1) for a,b in zip(p,q))):
                        if sum(e)%2==0 and sum(e)>=2:
                            T=sum(e)//2
                            first_fibers+=check_fiber(p,q,1,e,T+1,T-1)
    print(f'PASS {checks} heterogeneous transfers; {fibers} heterogeneous fibers; {pairs} first-max pair inequalities; {first_fibers} first-max fibers')

    strict=0
    for m in range(2,15):
        for k in range(1,51):
            for T in range(1,m*k):
                a,b=divmod(T,k)
                if b==0: s,v=k,a-1
                elif a<=m-2: s,v=b,a
                else: s,v=k+b,a-1
                e=(s,s)+(2*k,)*v+(0,)*(m-2-v)
                assert len(e)==m and sum(e)==2*T and 1<=s<2*k
                L=[max(0,z-k-1) for z in e]
                U=[min(k-1,z) for z in e]
                P=conv(tuple(u-l for l,u in zip(L,U)))
                LL=[max(0,z-k) for z in e]
                UU=[min(k,z) for z in e]
                Q=conv(tuple(u-l for l,u in zip(LL,UU)))
                assert coefficient(Q,T-sum(LL))>coefficient(P,T+1-sum(L))
                strict+=1
    print(f'PASS {strict} explicit strict-fiber witnesses')

if __name__=='__main__':
    main()
