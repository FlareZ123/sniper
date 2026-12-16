#!/usr/bin/env python3
"""Finite diagnostics of the two-expander support/rank theorem.
No external dependency; ranks are exact over the prime field F_1000003.
For integer matrices a full-rank minor modulo the prime proves a real minor
is nonzero, but equality of computed modular ranks alone is NOT claimed to
prove the universal real-rank statement. That statement is analytic.
"""
from itertools import combinations, permutations, product
from math import ceil, log2
from random import Random

PRIME = 1000003
RNG = Random(811211)

def masks_support(d, p, q, row_deg, layers):
    row = [0] * d
    for i in range(d):
        for _ in range(row_deg):
            row[i] |= 1 << RNG.randrange(q)
    c = ceil(p/d)
    for _ in range(layers):
        a = list(range(d*c))
        RNG.shuffle(a)
        for j, v in enumerate(a):
            if v < p:
                row[j//c] |= 1 << v
    return row

def subsets(n, cap):
    for s in range(1,cap+1):
        yield from combinations(range(n),s)

def support_gate(row, p, q, tau):
    d = len(row)
    for T in subsets(d,tau):
        u=0
        for i in T: u |= row[i]
        if (u & ((1<<q)-1)).bit_count() < len(T):
            return False
    cols=[sum(1<<i for i in range(d) if row[i]>>j&1) for j in range(p)]
    for J in subsets(p,d-tau):
        u=0
        for j in J: u |= cols[j]
        if u.bit_count() < len(J): return False
    return True

def rank(mat, width=None):
    if not mat: return 0
    a = [[x % PRIME for x in r] for r in mat]
    h=0
    for j in range(width or len(a[0])):
        i=next((i for i in range(h,len(a)) if a[i][j]),None)
        if i is None: continue
        a[h],a[i]=a[i],a[h]
        iv=pow(a[h][j],-1,PRIME)
        a[h]=[(v*iv)%PRIME for v in a[h]]
        for i in range(h+1,len(a)):
            if a[i][j]:
                c=a[i][j];a[i]=[(v-c*w)%PRIME for v,w in zip(a[i],a[h])]
        h+=1
        if h==len(a): break
    return h

def differences(n,k,D,orders):
    m=len(D); result=[]
    for j, dj in enumerate(D):
        s,t=orders[2*j:2*j+2]
        for i in range(n):
            a=[0]*(2*n*k)
            for z in range(k):
                a[s[i]*k+z]=dj[z]
                a[(n+t[i])*k+z]=-dj[z]
            result.append(a)
    return result

def random_compressor(rows, p):
    return [[RNG.randrange(1,PRIME) if support>>j&1 else 0 for j in range(p)]
            for support in rows]

def multiply(L,A):
    cols=list(zip(*A))
    return [[sum(x*y for x,y in zip(row,c))%PRIME for c in cols] for row in L]

def run(n,k,m,patterns,all_patterns=False):
    p=n*m; d=(2*n-1)*k;q=n*k;tau=q//2
    for _ in range(500):
        rows=masks_support(d,p,q,3,3)
        if support_gate(rows,p,q,tau): break
    else: raise RuntimeError('failed to find diagnostic support')
    D=[[int(j==i) for i in range(k)] for j in range(k)]
    D += [[RNG.randrange(1,100) for _ in range(k)] for j in range(k,m)]
    L=random_compressor(rows,p)
    perms=list(permutations(range(n)))
    if all_patterns:
        source=product(perms,repeat=2*m)
    else:
        source=(tuple(RNG.choice(perms) for _ in range(2*m)) for _ in range(patterns))
    count=0; ranks={}
    for orders in source:
        A=differences(n,k,D,orders)
        r=rank(A);rL=rank(multiply(L,A))
        assert rank(A[:q])==q
        assert q<=r<=d
        assert rL==r,(n,k,m,orders,r,rL)
        ranks[r]=ranks.get(r,0)+1
        count+=1
    print(f'{n=}, {k=}, {m=}, support size={sum(r.bit_count() for r in rows)}/{d*p}, checked {count} patterns, ranks {ranks}')
    return count

if __name__=='__main__':
    total=0
    total+=run(2,2,4,0,True)
    total+=run(2,3,5,0,True)
    total+=run(3,2,4,3000)
    total+=run(3,2,5,3000)
    total+=run(4,2,4,1500)
    # The theorem's row-degree cap (not an exhaustive gate check for large d).
    for n,k,m in [(16,2,16),(50,20,400),(100,3,60),(2,30,200)]:
        p=n*m;d=(2*n-1)*k;q=n*k
        h=ceil(log2(36*p/d));layers=2+4*h;c=ceil(p/d)
        rows=masks_support(d,p,q,10,layers)
        assert max(r.bit_count() for r in rows)<=10+layers*c
    print('PASS:',total,'difference patterns; exact modular ranks and exhaustive small support gates')
