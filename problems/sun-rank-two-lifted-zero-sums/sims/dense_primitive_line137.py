#!/usr/bin/env python3
"""Exact finite regressions; not a substitute for the analytic proof.

No external dependencies. The modular solver counts all lift label solutions for
each feasible small residue profile, rather than sampling actual lifts.
"""
from itertools import product
from math import gcd


def rotation(mask, a, n):
    a %= n
    return ((mask << a) | (mask >> (n-a))) & ((1 << n)-1)


def sumset(counts, n, reps=None):
    if reps is None:
        reps = range(1, len(counts)+1)
    bits=1
    for a,c in zip(reps, counts):
        for _ in range(c):
            bits |= rotation(bits,a,n)
    return bits


def profiles(caps, total):
    if not caps:
        if total == 0:
            yield ()
        return
    lo=max(0,total-sum(caps[1:]))
    hi=min(caps[0],total)
    for x in range(lo,hi+1):
        for rest in profiles(caps[1:],total-x):
            yield (x,)+rest


def reduced(counts, n):
    full=sumset(counts,n)
    for i, c in enumerate(counts):
        if c:
            cut=list(counts)
            cut[i]-=1
            if sumset(cut,n)==full:
                return False
    return True


def factor(n):
    k=n
    for p in range(2,n+1):
        if k%p==0:
            q=1
            while k%p==0:
                q*=p
                k//=p
            yield p,q
        if k==1:
            return


def reduced_check():
    examined=valid=0
    for n in range(4,17):
        caps=[n//gcd(i,n)-1 for i in range(1,n//2+1)]
        for d in range(0,(n-4)//3+1):
            m=n-1-d
            for cs in profiles(caps,m):
                examined+=1
                if not reduced(cs,n):
                    continue
                valid+=1
                M=max(cs)
                assert M>=n-1-2*d,(n,d,cs)
                for i,c in enumerate(cs,1):
                    assert c+1<=n//gcd(i,n)
    print("reduced signed profiles",examined,"valid",valid)


def diagonal_count(rows, rhs, cols, p, q):
    """Exact diagonal elimination over Z/q, q=p^k.
    Returns (feasible, kernel size). Min p-valuation pivot divides every
    entry of the remaining submatrix, so row and column eliminations are valid.
    """
    A=[[a%q for a in row]+[b%q] for row,b in zip(rows,rhs)]
    m=len(A); r=0; ker=1; feasible=True

    def pv(x):
        d=1
        while x%d==0 and d<q:
            if x%(d*p):
                break
            d*=p
        return d

    while r<m and r<cols:
        best=None
        for i in range(r,m):
            for j in range(r,cols):
                if A[i][j]:
                    d=pv(A[i][j])
                    if best is None or d<best[0]:
                        best=(d,i,j)
                        if d==1: break
            if best is not None and best[0]==1: break
        if best is None: break
        d,i,j=best
        A[r],A[i]=A[i],A[r]
        for row in A:
            row[r],row[j]=row[j],row[r]
        u=A[r][r]//d
        inv=pow(u,-1,q)
        A[r]=[v*inv%q for v in A[r]]
        assert A[r][r]==d
        for i in range(r+1,m):
            assert A[i][r]%d==0
            c=A[i][r]//d
            if c:
                A[i]=[(v-c*w)%q for v,w in zip(A[i],A[r])]
        for j in range(r+1,cols):
            assert A[r][j]%d==0
            c=A[r][j]//d
            if c:
                for i in range(m):
                    A[i][j]=(A[i][j]-c*A[i][r])%q
        if A[r][-1]%d:
            feasible=False
        ker*=d
        r+=1
    if any(row[-1] for row in A[r:]):
        feasible=False
    return feasible,ker*q**(cols-r)


def solve_profile(n, counts):
    # For every zero-residue count vector, selectable partial multiplicity
    # forces equality between every pair of actual lift carries of that type.
    vals=[a for a,c in enumerate(counts,1) if c]
    cnt=[counts[a-1] for a in vals]
    tlist=[]
    rigid=[False]*len(vals)
    for t in product(*(range(c+1) for c in cnt)):
        s=sum(a*x for a,x in zip(vals,t))
        if not s or s%n: continue
        tlist.append((t,(-s//n)%n))
        for i,(x,c) in enumerate(zip(t,cnt)):
            rigid[i] |= (0<x<c)
    equations={}
    for t,b in tlist:
        row=tuple((x if rig else int(x==c))%n
                  for x,c,rig in zip(t,cnt,rigid))
        if row in equations and equations[row]!=b:
            return False,0
        equations[row]=b
    rows=list(equations); rhs=list(equations.values())
    ker=n**sum(c-1 for c,rig in zip(cnt,rigid) if not rig)
    for p,q in factor(n):
        ok,k=diagonal_count(rows,rhs,len(vals),p,q)
        if not ok: return False,0
        ker*=k
    return True,ker


def modular_regression():
    # Cross-check elimination against brute force, including nonsquarefree q.
    import random
    rng=random.Random(137)
    cases=0
    for p,q in [(2,4),(2,8),(3,9),(5,5)]:
        for cols in range(1,4):
            for _ in range(100):
                m=rng.randrange(0,5)
                rows=[[rng.randrange(q) for _ in range(cols)] for _ in range(m)]
                rhs=[rng.randrange(q) for _ in range(m)]
                got=diagonal_count(rows,rhs,cols,p,q)
                zero=0; feasible=False
                for xs in product(range(q),repeat=cols):
                    ys=[sum(x*a for x,a in zip(xs,row))%q for row in rows]
                    zero+=all(y==0 for y in ys)
                    feasible|=(ys==rhs)
                assert got==(feasible,zero),(p,q,rows,rhs,got,feasible,zero)
                cases+=1
    print("modular diagonal solver brute-force fixtures",cases)


def lift_check():
    examined=feasible=0
    for n in range(4,9):
        caps=[2*(n//gcd(i,n)-1) for i in range(1,n)]
        p=next(factor(n))[0]
        for D in range(2*n-1):
            if not (5*D+4<=2*n or n%2 and 3*p*(D+4)<=(2*p-1)*n):
                continue
            m=2*n-2-D
            for cs in profiles(caps,m):
                examined+=1
                ok,k=solve_profile(n,cs)
                if not ok:
                    continue
                feasible+=1
                assert any(c and gcd(i,n)==1 for i,c in enumerate(cs,1)),(n,cs)
                # Residue vector itself is a homogeneous solution. A unit
                # coordinate gives n distinct multiples. Kernel size n says
                # all transverse labels are exactly those multiples.
                assert k==n,(n,cs,k)
                assert sumset(cs,n)==(1<<n)-1,(n,cs)
    print("exact small cyclic profiles",examined,"lift-feasible",feasible)


def arithmetic_check():
    uniform=odd=paths=0
    for n in range(4,501):
        p=next(factor(n))[0]
        for D in range(2*n-1):
            condA=5*D+4<=2*n
            condB=n%2 and 3*p*(D+4)<=(2*p-1)*n
            if not (condA or condB):
                continue
            for a in range(D+1):
                y=D-a
                d,e=sorted((a,y))
                if condA:
                    assert n>=e+4*d+2 and (d==0 or n>=3*d+4)
                    assert n>4*d and n>=2*d+e+3
                    assert n-1-e>4*d
                    assert (n-1-2*d)+(n-1-e)>=n-1
                    uniform+=1
                if condB:
                    if n>=3*y+4:
                        assert 3*(n-2*y)>n
                        assert n>=a+2*y+4
                    else:
                        assert n>=3*a+4 and n>=2*a+y+3
                        assert 3*(n-2*a)>n
                        assert (p-1)*(n-1-y)-2*p*a>=6*p
                    odd+=1
    for q in range(2,61):
        for L in range(1,101):
            for start in range(q):
                nz=sum((start+j)%q!=0 for j in range(L+1))
                assert q*nz>=(q-1)*L
                paths+=1
    print("uniform threshold tuples",uniform,"odd threshold tuples",odd,
          "path-label fixtures",paths)


if __name__=="__main__":
    reduced_check()
    modular_regression()
    lift_check()
    arithmetic_check()
