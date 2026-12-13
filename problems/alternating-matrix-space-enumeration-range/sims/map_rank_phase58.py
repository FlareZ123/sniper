#!/usr/bin/env python3
"""Exact small-field regression of the rank-conditioning mean formula.

Route A: enumerate invariant subspaces in the dual representation and sum
rank probabilities times the number of codomain automorphism extensions.
Route B: independently apply Burnside to all pairs (g,h), counting fixed
linear maps by the rank of the intertwiner linear system hF-FR(g)=0.
Prime fields only for this regression; theorem holds over all finite fields.
"""
from itertools import product, combinations
from functools import lru_cache
from fractions import Fraction
def rank(rows, q, n):
    a = [list(r) for r in rows]
    r = 0
    for j in range(n):
        i = next((i for i in range(r, len(a)) if a[i][j]), None)
        if i is None:
            continue
        a[r], a[i] = a[i], a[r]
        v = pow(a[r][j], -1, q)
        a[r] = [(v * x) % q for x in a[r]]
        for k in range(r + 1, len(a)):
            v = a[k][j]
            if v:
                a[k] = [(x-v*y) % q for x, y in zip(a[k], a[r])]
        r += 1
    return r


def rref_spaces(n, k, q):
    for piv in combinations(range(n), k):
        positions = [(i,j) for i in range(k) for j in range(piv[i]+1,n)
                     if j not in piv]
        for values in product(range(q), repeat=len(positions)):
            a = [[0]*n for _ in range(k)]
            for i,j in enumerate(piv):
                a[i][j] = 1
            for (i,j),v in zip(positions, values):
                a[i][j] = v
            yield tuple(tuple(r) for r in a)


@lru_cache(None)
def gaussian(n, k, q):
    if k < 0 or k > n:
        return 0
    if k == 0:
        return 1
    return gaussian(n-1,k,q) + q**(n-k)*gaussian(n-1,k-1,q)





@lru_cache(None)
def gl(n,q):
    mats=[]
    for flat in product(range(q),repeat=n*n):
        A=tuple(tuple(flat[i*n:(i+1)*n]) for i in range(n))
        if rank(A,q,n)==n:
            mats.append(A)
    return mats


def gl_size(n,q):
    out=1
    for i in range(n): out*=q**n-q**i
    return out


def rep(g,q,kind):
    n=len(g)
    if kind=='full':
        pairs=list(product(range(n),repeat=2))
        return tuple(tuple(g[a][i]*g[b][j]%q for i,j in pairs) for a,b in pairs)
    pairs=[(i,j) for i in range(n) for j in range(i+(kind!='symmetric'),n)]
    k=len(pairs)
    A=[]
    for a,b in pairs:
        row=[]
        for i,j in pairs:
            if kind=='symmetric':
                x=g[a][i]*g[b][j]
                if a!=b: x+=g[b][i]*g[a][j]
            else:
                x=g[a][i]*g[b][j]-g[b][i]*g[a][j]
            row.append(x%q)
        if kind in ('mixed','frattini2'):
            row += [g[a][i]*g[b][i]%q if kind=='frattini2' else 0 for i in range(n)]
        A.append(tuple(row))
    if kind in ('mixed','frattini2'):
        A.extend(tuple([0]*k+list(g[i])) for i in range(n))
    return tuple(A)


def preserved(A,R,q):
    M=len(R)
    piv=[next(i for i,x in enumerate(row) if x) for row in A]
    for row in A:
        v=[sum(row[k]*R[k][j] for k in range(M))%q for j in range(M)]
        for a,p in zip(A,piv):
            c=v[p]
            if c:
                v=[(x-c*y)%q for x,y in zip(v,a)]
        if any(v):return False
    return True


def mean_stab(Rs,q,e):
    M=len(Rs[0]); total=0; num=0
    for A in rref_spaces(M,e,q):
        total+=sum(preserved(A,R,q) for R in Rs)
        num+=1
    assert num==gaussian(M,e,q)
    return Fraction(total,num)


def rank2bit(rows):
    piv={}
    for v in rows:
        while v:
            i=v.bit_length()-1
            if i in piv: v^=piv[i]
            else:
                piv[i]=v;break
    return len(piv)


def fixed_dim(R,h,q):
    d=len(h); M=len(R); rows=[]
    for i in range(d):
        for j in range(M):
            row=[0]*(d*M)
            for k in range(d): row[k*M+j]+=h[i][k]
            for l in range(M): row[i*M+l]-=R[l][j]
            if q==2: rows.append(sum((x&1)<<k for k,x in enumerate(row)))
            else: rows.append(tuple(x%q for x in row))
    return d*M-(rank2bit(rows) if q==2 else rank(rows,q,d*M))


def check(n,q,kind,maxd):
    Rs=[rep(g,q,kind) for g in gl(n,q)]
    M=len(Rs[0]); means=[mean_stab(Rs,q,e) for e in range(min(M,maxd)+1)]
    for d in range(maxd+1):
        A=Fraction(0); B=Fraction(0)
        for e in range(min(M,d)+1):
            t=d-e
            count=gaussian(M,e,q)*gaussian(d,e,q)*gl_size(e,q)
            A+=Fraction(count,q**(M*d))*means[e]*q**(e*t)*gl_size(t,q)
            C=lambda k:Fraction(gl_size(k,q),q**(k*k))
            B+=means[e]*Fraction(q)**(-t*(M-d-e))*C(M)*C(d)/(C(M-e)*C(e))
        assert A==B
        direct=Fraction(sum(q**fixed_dim(R,h,q) for R in Rs for h in gl(d,q)),q**(M*d))
        assert direct==A,(n,q,kind,d,direct,A)
        print(f'n={n}, q={q}, {kind}, M={M}, d={d}: mean={A} PASS',flush=True)
    return maxd+1

if __name__=='__main__':
    total=0
    for q in (2,3,5):
        for kind in ('alternating','symmetric','full','mixed'):
            total+=check(2,q,kind,3 if q==2 else 2)
        if q==2:total+=check(2,q,'frattini2',3)
    for kind in ('alternating','symmetric','mixed','frattini2'):
        total+=check(3,2,kind,2)
    total+=check(3,2,'full',1)
    print(f'Total {total} exact mean automorphism comparisons: PASS')
