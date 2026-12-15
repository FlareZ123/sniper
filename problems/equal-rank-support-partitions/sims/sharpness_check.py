#!/usr/bin/env python3
"""Finite diagnostics for the sharpness and rank-pair kernel companion."""
import itertools
from functools import lru_cache


def rank_mod(rows, p):
    if not rows:
        return 0
    rows = [list(row) for row in rows]
    n = len(rows[0]); r = 0
    for j in range(n):
        i = next((i for i in range(r, len(rows)) if rows[i][j] % p), None)
        if i is None:
            continue
        rows[r], rows[i] = rows[i], rows[r]
        a = pow(rows[r][j] % p, -1, p)
        rows[r] = [x*a % p for x in rows[r]]
        for i in range(r+1, len(rows)):
            a = rows[i][j] % p
            if a:
                rows[i] = [(x-a*y) % p for x,y in zip(rows[i], rows[r])]
        r += 1
    return r


def check_projective():
    ncases = nentries = 0
    for p,r in [(2,2),(2,3),(2,4),(2,5),(3,2),(3,3),(3,4),(5,2),(5,3),(7,2)]:
        X = [x for x in itertools.product(range(p), repeat=r) if next((a for a in x if a), 0)==1]
        N = (p**r-1)//(p-1)
        assert len(X)==N
        M = [[sum(a*b for a,b in zip(x,y))%p for y in X] for x in X]
        assert rank_mod(M,p)==r
        S = [sum((int(v!=0)<<j) for j,v in enumerate(row)) for row in M]
        assert all(t.bit_count()==p**(r-1) for t in S)
        assert all((S[i]&S[j]).bit_count()==(p-1)*p**(r-2) for i in range(N) for j in range(i))
        assert N>2*(p**(r-1)-1)//(p-1)
        ncases += 1; nentries += N*N
    print(f"projective: {ncases} prime-field instances, {nentries} entries")

@lru_cache(None)
def rank_bits(m,n,bits):
    # All tested dimensions <= 6, so Hadamard gives absolute minors < 101.
    return rank_mod([[bits>>(i*n+j)&1 for j in range(n)] for i in range(m)],101)


def pair_set(M):
    m=len(M); n=len(M[0]) if m else 0
    s=sum((int(x)<<(i*n+j)) for i,row in enumerate(M) for j,x in enumerate(row))
    Q=s; ans=set()
    while True:
        ans.add((rank_bits(m,n,Q),rank_bits(m,n,s^Q)))
        if Q==0:
            return ans
        Q=(Q-1)&s


def kernel(M,h):
    if not M or not M[0]:
        return []
    m=len(M); n=len(M[0]); rs=[]; cs=[]; seen={}
    for i,row in enumerate(M):
        t=tuple(row)
        if any(t) and seen.get(t,0)<h:
            rs.append(i); seen[t]=seen.get(t,0)+1
    seen={}
    for j in range(n):
        t=tuple(M[i][j] for i in range(m))
        if any(t) and seen.get(t,0)<h:
            cs.append(j); seen[t]=seen.get(t,0)+1
    return [[M[i][j] for j in cs] for i in rs]


def check_kernel():
    instances=set()
    for m,n in [(1,1),(1,3),(2,2),(2,3),(3,3)]:
        for bits in range(1<<(m*n)):
            B=tuple(tuple(bits>>(i*n+j)&1 for j in range(n)) for i in range(m))
            instances.add(B)
            if m<=2 and n<=2:
                for rr in itertools.product(range(1,4),repeat=m):
                    for cc in itertools.product(range(1,4),repeat=n):
                        A=tuple(tuple(B[i][j] for j in range(n) for _ in range(cc[j])) for i in range(m) for _ in range(rr[i]))
                        if sum(map(sum,A))<=12:
                            instances.add(A)
    tests=0; partitions=0
    for M in sorted(instances,key=lambda a:(len(a),len(a[0]),a)):
        full=pair_set(M); r=rank_mod(M,101)
        partitions += 1<<sum(map(sum,M))
        for h in range(1,min(4,len(M)+len(M[0]))+1):
            small=pair_set(kernel(M,h)); assert small<=full,(M,h,small-full)
            want={(a,b) for a,b in full if min(a,b)<h}
            assert want<=small,(M,h,want-small)
            if h==1:
                assert {(a,b) for a,b in full if a+b==r}<=small,(M,full,small)
            tests+=len(full)
    print(f"multiplicity: {len(instances)} matrices, {partitions} literal full partitions, {tests} rank-pair comparisons")


if __name__=='__main__':
    check_projective(); check_kernel(); print('PASS sharpness and multiplicity diagnostics')
