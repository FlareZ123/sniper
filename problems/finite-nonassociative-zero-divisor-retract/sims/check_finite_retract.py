#!/usr/bin/env python3
"""Exact finite diagnostics for the path-tensor lemmas (not the general proof)."""
from itertools import product
import random


def rank(rows, q):
    a = [list(r) for r in rows]
    if not a:
        return 0
    m, n = len(a), len(a[0])
    r = 0
    for j in range(n):
        p = next((i for i in range(r, m) if a[i][j] % q), None)
        if p is None:
            continue
        a[r], a[p] = a[p], a[r]
        inv = pow(a[r][j] % q, -1, q)
        a[r] = [x * inv % q for x in a[r]]
        for i in range(r + 1, m):
            c = a[i][j] % q
            if c:
                a[i] = [(x-c*y) % q for x, y in zip(a[i], a[r])]
        r += 1
        if r == m:
            break
    return r


def add(a,b,q):
    return tuple((x+y)%q for x,y in zip(a,b))


def lincomb(c, vs, q):
    return tuple(sum(a*v[j] for a,v in zip(c,vs))%q for j in range(len(vs[0])))


def basis(N,j):
    return tuple(int(i==j) for i in range(N))


def normal(v,q):
    x = next((x%q for x in v if x%q), None)
    if x is None:
        return None
    u = pow(x,-1,q)
    return tuple(a*u%q for a in v)


def monomials(N):
    return [(i,j) for i in range(N) for j in range(i,N)]


def tensor(a,b,q):
    # Coefficients in symmetric-monomial basis; no factors 1/2 here.
    return tuple((a[i]*b[j]+(a[j]*b[i] if i!=j else 0))%q for i,j in monomials(len(a)))


def matrix(t,N,q):
    a = [[0]*N for _ in range(N)]
    half = pow(2,-1,q)
    for (i,j),c in zip(monomials(N),t):
        a[i][j] = a[j][i] = c if i==j else c*half%q
    return a


def quotient(ts,E,N):
    return [[c for ij,c in zip(monomials(N),t) if ij not in E] for t in ts]


def coeff_solution(cols, target, q):
    """Solve sum x_i cols[i] = target for independent columns."""
    k = len(cols)
    a = [[c[i] for c in cols]+[target[i]] for i in range(len(target))]
    for j in range(k):
        p = next(i for i in range(j,len(a)) if a[i][j]%q)
        a[j],a[p] = a[p],a[j]
        v = pow(a[j][j]%q,-1,q)
        a[j] = [x*v%q for x in a[j]]
        for i in range(len(a)):
            if i!=j and a[i][j]%q:
                v = a[i][j]%q
                a[i] = [(x-v*y)%q for x,y in zip(a[i],a[j])]
    assert all(not row[-1]%q for row in a[k:])
    return [a[i][-1] for i in range(k)]


def path_check(vs, n, E, q):
    N = len(vs[0]); k = len(vs)-1
    ts = [tensor(vs[i],vs[i+1],q) for i in range(k)]
    qs = quotient(ts,E,N)
    assert rank(ts,q)==k
    assert rank(qs[:-1],q)==k-1
    rquot = rank(qs,q)
    assert rquot in (k-1,k)
    if rquot==k-1:
        b = coeff_solution(qs[:-1],tuple(-x%q for x in qs[-1]),q)
        S = lincomb(b+[1],ts,q)
        assert any(S)
        assert all(not c or ij in E for ij,c in zip(monomials(N),S))
        r = rank(matrix(S,N,q),q)
        m = sum(x!=0 for x in b[:-1])
        assert r>=max(2,m)
        assert N+m-max(2,m)*(N-n)<=-1 if N>=2*n+3 else True
        return True
    return False


def tests():
    weights_checked = 0
    for q, maxd in [(3,9),(5,7),(7,6)]:
        for d in range(1,maxd+1):
            for weights in product(range(q),repeat=d-1):
                a = [[0]*d for _ in range(d)]
                for i,w in enumerate(weights):
                    a[i][i+1]=a[i+1][i]=w
                assert rank(a,q)>=sum(w!=0 for w in weights)
                weights_checked += 1
    rng = random.Random(20261210)
    outside = deficient = attachments = 0
    for q in (3,5,7):
        for n in (2,3,4):
            N = 2*n+3
            E = {(i,j) for i in range(1,n+1) for j in range(i+1,n+1) if rng.randrange(2)}
            E.add((1,2))
            def in_core(v):
                return v[0]==0 and not any(v[n+1:])
            def rv():
                return tuple(rng.randrange(q) for _ in range(N))
            for _ in range(120):
                k = rng.randint(2,N)
                vs=[]
                while len(vs)<k:
                    v=rv()
                    if not in_core(v) and rank(vs+[v],q)==len(vs)+1:
                        vs.append(v)
                while True:
                    v=lincomb([rng.randrange(q) for _ in range(k)],vs,q)
                    nv=normal(v,q)
                    if nv and nv!=normal(vs[-1],q) and nv!=normal(vs[-2],q) and not in_core(v):
                        break
                deficient+=path_check(vs+[v],n,E,q)
                outside+=1
            # Deliberate genuinely rank-deficient example: S=e_1*e_2.
            w=basis(N,n+1); a=add(basis(N,1),w,q); b=add(basis(N,2),w,q)
            z=lincomb([-1,-1,1],[a,b,w],q)
            assert path_check([a,b,w,z],n,E,q)
            deficient+=1; outside+=1
            # First dependence modulo core, including last point in core.
            core=[basis(N,i) for i in range(1,n+1)]
            all_core={(i,j) for i in range(1,n+1) for j in range(i,n+1)}
            for _ in range(120):
                i=rng.randint(2,N-n+1)
                while True:
                    x0=lincomb([rng.randrange(q) for _ in range(n)],core,q)
                    if any(x0): break
                ext=[]
                while len(ext)<i-1:
                    v=rv()
                    if rank(core+ext+[v],q)==n+len(ext)+1:
                        ext.append(v)
                vs=[x0]+ext
                while True:
                    last=lincomb([rng.randrange(q) for _ in range(n+i-1)],core+ext,q)
                    nl=normal(last,q)
                    if nl and nl!=normal(vs[-2],q) and nl!=normal(vs[-1],q): break
                vs.append(last)
                ts=[tensor(vs[j],vs[j+1],q) for j in range(i)]
                assert rank(quotient(ts,all_core,N),q)==i
                attachments+=1
    for n in range(2,101):
        N=2*n+3
        assert 2*n-2-N==-5
        for m in range(N):
            r=max(2,m)
            assert N+m-r*(N-n)<=-1
        C=6+sum(2**(i+1) for i in range(2,N-n+2))+sum(2**(k+1)*(1+2**(k-2)) for k in range(2,N+1))
        assert C<2**(2*N+5)
    print(f'PASS weighted paths {weights_checked}; outside tensor paths {outside} ({deficient} dependent modulo E); core attachment paths {attachments}; 99 size bounds')

if __name__=='__main__':
    tests()
