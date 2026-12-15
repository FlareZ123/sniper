#!/usr/bin/env python3
"""Finite exact modular checks of the maximal-degenerate exterior-power proof.

Not a proof of generic rank. Verifies a specialization over F_p, including
kernel-overlap cases, and checks bad-column independence for selected DAGs.
"""
import argparse
import itertools as it
import math
import random

P = 1000003

def choose(n, j):
    return math.comb(n, j) if n >= j >= 0 else 0

def path_count(n, k, j):
    return sum((-1)**q * choose(j-1,q) * choose(n-q*k,j)
               for q in range(j))

def det(mat):
    a = [list(row) for row in mat]
    result = 1
    for i in range(len(a)):
        q = next((q for q in range(i,len(a)) if a[q][i] % P), None)
        if q is None:
            return 0
        if q != i:
            a[i],a[q] = a[q],a[i]
            result = -result
        v = a[i][i] % P
        result = result*v % P
        inv = pow(v,-1,P)
        for q in range(i+1,len(a)):
            f = a[q][i]*inv % P
            if f:
                for r in range(i+1,len(a)):
                    a[q][r] = (a[q][r]-f*a[i][r]) % P
    return result % P

def rank(columns):
    pivots = {}
    for col in columns:
        a = list(col)
        for i,v in enumerate(a):
            v %= P
            if v == 0:
                continue
            if i not in pivots:
                inv = pow(v,-1,P)
                pivots[i] = [x*inv % P for x in a[i:]]
                break
            row = pivots[i]
            for q,x in enumerate(row,i):
                a[q] = (a[q]-v*x) % P
    return len(pivots)

def columns(n,k,j,seed):
    subsets = list(it.combinations(range(1,n+1),j))
    d=n-k
    exps=list(it.combinations(range(d),j))
    # Distinct roots, all outside the beta list. Use independent random
    # specializations for each (n,k,j). The determinant factors by column.
    rng=random.Random(seed)
    alphas=rng.sample(range(n+1,P),k*(j-1))
    f=[[math.prod((b-a)%P for a in alphas[h*k:(h+1)*k])%P
        for b in range(1,n+1)] for h in range(j-1)]
    powers={b:[pow(b,e,P) for e in range(d)] for b in range(1,n+1)}
    result=[]
    for S in subsets:
        wedge=[det([[powers[b][e] for b in S] for e in E]) for E in exps]
        block=[]
        for h in range(j-1):
            scalar=math.prod(f[h][b-1] for b in S)%P
            block.extend(scalar*x%P for x in wedge)
        result.append(tuple(block))
    return subsets,result

def bad(S,parents):
    seen=set()
    for v in S:
        if seen and not (parents[v] & seen):
            return True
        seen.add(v)
    return False

def dag(n,k,rng,kind):
    if kind==0:
        return [set()]+[set(range(max(1,v-k),v)) for v in range(1,n+1)]
    if kind==1:
        return [set()]+[set(range(1,min(v,k+1))) for v in range(1,n+1)]
    return [set()]+[set(rng.sample(range(1,v),min(k,v-1))) for v in range(1,n+1)]

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-n',type=int,default=10)
    ap.add_argument('--random-dags',type=int,default=6)
    a=ap.parse_args()
    cases=overlap=systems=bad_columns=0
    for n in range(2,a.max_n+1):
        for k in range(1,n):
            for j in range(2,n+1):
                p=path_count(n,k,j)
                literal=sum(all(y-x<=k for x,y in zip(S,S[1:]))
                            for S in it.combinations(range(1,n+1),j))
                assert p==literal,(n,k,j,p,literal)
                target=choose(n,j)-p
                if target==0:
                    continue
                seed=880000+n*10000+k*100+j
                ss,cc=columns(n,k,j,seed)
                actual=rank(cc)
                assert actual==target,(n,k,j,actual,target)
                cases+=1
                overlap+=int(n<(j-1)*k)
                for kind in range(a.random_dags+2):
                    parents=dag(n,k,random.Random(seed*100+kind),kind)
                    bb=[c for S,c in zip(ss,cc) if bad(S,parents)]
                    assert rank(bb)==len(bb),(n,k,j,kind,len(bb))
                    assert len(bb)<=target
                    if kind==0: assert len(bb)==target
                    systems+=1
                    bad_columns+=len(bb)
    print(f'PASS: {cases} nonzero rank cases ({overlap} overlapping-kernel cases), '
          f'{systems} insertion systems, {bad_columns} bad columns checked; p={P}.')
if __name__=='__main__':
    main()
