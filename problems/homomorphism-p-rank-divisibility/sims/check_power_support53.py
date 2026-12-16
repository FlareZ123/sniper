#!/usr/bin/env python3
"""Independent finite diagnostics for the class-two power/support theorem.
No external libraries. Exact finite field arithmetic; group cocycle and
homomorphism coordinate tests are separate from the rank-two support formula.
"""
from itertools import product, combinations
from random import Random


def basis(n, i):
    return tuple(int(i == j) for j in range(n))


def add(x, y, p):
    return tuple((a + b) % p for a, b in zip(x, y))


def scale(c, x, p):
    return tuple(c * a % p for a in x)


def lincomb(cs, vs, p):
    return tuple(sum(c * x for c, x in zip(cs, col)) % p for col in zip(*vs))


def rref(rows, p, n):
    rows = [list(row) for row in rows if any(row)]
    pivots = []
    for j in range(n):
        k = len(pivots)
        i = next((i for i in range(k, len(rows)) if rows[i][j] % p), None)
        if i is None:
            continue
        rows[k], rows[i] = rows[i], rows[k]
        rows[k] = list(scale(pow(rows[k][j] % p, -1, p), rows[k], p))
        for i in range(len(rows)):
            if i != k and rows[i][j] % p:
                rows[i] = list(add(rows[i], scale(-rows[i][j], rows[k], p), p))
        pivots.append(j)
        if len(pivots) == len(rows):
            break
    return rows[:len(pivots)], pivots


def rank(rows, p, n):
    return len(rref(rows, p, n)[1])


def nullspace(rows, p, n):
    rr, pivots = rref(rows, p, n)
    result = []
    for j in range(n):
        if j in pivots:
            continue
        v = list(basis(n, j))
        for i, k in enumerate(pivots):
            v[k] = -rr[i][j] % p
        result.append(tuple(v))
    return result


def in_span(x, rows, p):
    return rank(rows + [x], p, len(x)) == rank(rows, p, len(x))


def beta(forms, x, y, p):
    return tuple(sum(c * (x[i]*y[j]-x[j]*y[i]) for i,j,c in form) % p
                 for form in forms)


def matrix(forms, lam, p, a):
    m = [[0] * a for _ in range(a)]
    for form,c in zip(forms,lam):
        for i,j,b in form:
            m[i][j] = (m[i][j] + c*b) % p
            m[j][i] = (m[j][i] - c*b) % p
    return m


def make_example(which, p):
    if which == 'proper':
        a = 5
        forms = [[(1,2,1),(3,4,1)],[(0,1,1)]]
        qrows = [basis(a,0),(0,)*a]
        roots = [basis(a,0)]
    elif which == 'line':
        a = 6
        forms = [[(0,1,1)],[(2,3,1),(4,5,1)]]
        qrows = [basis(a,2),basis(a,0)]
        roots = [basis(a,2)]
    else:
        a = p*p
        forms, qrows = [], []
        for i in range(p):
            for j in range(p):
                if i == j:
                    continue
                z = p + len(forms)
                # l_ij = m_j - m_i if i<j, else m_j + m_i.
                forms.append([(j,z,1),(i,z,-1 if i<j else 1)])
                qrows.append(basis(a,i))
        roots = [basis(a,i) for i in range(p)]
    return a, forms, qrows, roots


def mul(x, y, forms, qrows, p):
    v,w = x; u,z = y
    carry = tuple((i+j)//p for i,j in zip(v,u))
    b = beta(forms,v,u,p)
    power_carry = tuple(sum(i*j for i,j in zip(carry,row))%p for row in qrows)
    return add(v,u,p), tuple((i+j+pow(2,-1,p)*k+l)%p
                            for i,j,k,l in zip(w,z,b,power_carry))


def group_checks(a, forms, qrows, p, rng):
    w = len(forms)
    zero = ((0,)*a,(0,)*w)
    # Generator powers, commutators and source coordinate multiplication.
    checked = 0
    for i in range(a):
        x = (basis(a,i),(0,)*w)
        y = zero
        for _ in range(p):
            y = mul(y,x,forms,qrows,p)
        assert y == ((0,)*a,tuple(row[i] for row in qrows))
        for j in range(i):
            u = (basis(a,j),(0,)*w)
            b = beta(forms,x[0],u[0],p)
            assert mul(x,u,forms,qrows,p) == mul(mul(u,x,forms,qrows,p),((0,)*a,b),forms,qrows,p)
        checked += i+1
    def randelt():
        return tuple(rng.randrange(p) for _ in range(a)), tuple(rng.randrange(p) for _ in range(w))
    for _ in range(50):
        x,y,z = randelt(),randelt(),randelt()
        assert mul(mul(x,y,forms,qrows,p),z,forms,qrows,p) == mul(x,mul(y,z,forms,qrows,p),forms,qrows,p)
        power = zero
        for _ in range(p):
            power = mul(power,x,forms,qrows,p)
        assert power == ((0,)*a,tuple(sum(u*v for u,v in zip(row,x[0]))%p for row in qrows))
        checked += 2
    return checked


def scalar_checks(a, forms, qrows, roots, p, which, rng):
    w = len(forms)
    expected_roots = {scale(c,r,p) for c in range(1,p) for r in roots}
    # Exhaust all scalar forms when feasible. For the larger complete graph,
    # use every one-axis form, all two-axis pairs at unit coefficients, and
    # 100 deterministic random multi-axis forms, not an exhaustive claim.
    if p**w <= 10000:
        lambdas = list(product(range(p),repeat=w))
        exhaustive = True
    else:
        lambdas = [(0,)*w] + [scale(c,basis(w,i),p) for i in range(w) for c in range(1,p)]
        lambdas += [add(basis(w,i),basis(w,j),p) for i,j in combinations(range(w),2)]
        lambdas += [tuple(rng.randrange(p) for _ in range(w)) for _ in range(100)]
        exhaustive = False
    entries = []
    nonzero_roots = set()
    for lam in lambdas:
        m = matrix(forms,lam,p,a)
        rr, pivots = rref(m,p,a)
        d = len(pivots)
        q = lincomb(lam,qrows,p)
        if d == 2:
            if any(q):
                assert not in_span(q,rr,p)  # no modular quotient
                nonzero_roots.add(q)
            entries.append((lam,rr,q))
        if which == 'mixed':
            nnz = sum(c!=0 for c in lam)
            assert (d==2) == (nnz==1)
    if which == 'proper':
        assert not nonzero_roots
    else:
        assert nonzero_roots == expected_roots
    for f in expected_roots:
        branches = 1  # lambda=0, g=f
        actual = {f}
        for lam,rr,q in entries:
            g = add(f,q,p)
            if any(g) and in_span(g,rr,p):
                branches += 1
                actual.add(g)
        assert branches == (p if which in ('proper','mixed') else 1)
        assert len(actual) == (p if which=='mixed' else 1)
    return len(lambdas), exhaustive, len(entries), len(expected_roots)


def transfer_checks(a, forms, qrows, roots, p, which):
    # Directly restrict beta to ker(g), not using a scalar support test.
    # For p=3 this exhausts every nonzero g in L, which suffices for f in L.
    w = len(forms)
    qb, _ = rref(qrows,p,a)
    lspace = [lincomb(cs,qb,p) for cs in product(range(p),repeat=len(qb))]
    rows_of_q = list(zip(*qrows))
    factors = []
    for g in lspace:
        if not any(g):
            continue
        kb = nullspace([g],p,a)
        wg = [beta(forms,x,y,p) for x,y in combinations(kb,2)]
        ann = nullspace(wg,p,w)
        sg = [lincomb(lam,qrows,p) for lam in ann]
        k = a-1+w-rank(wg+rows_of_q,p,w)
        factors.append((g,sg,k))
        assert not in_span(g,sg,p)
    for f in (scale(c,r,p) for r in roots for c in range(1,p)):
        coeffs = [k for g,sg,k in factors if in_span(add(g,scale(-1,f,p),p),sg,p)]
        assert sum(p**k for k in coeffs) == p**(a if which in ('proper','mixed') else a-1)
        assert len(coeffs) == (p if which=='mixed' else 1)
    return len(factors)


def main():
    rng = Random(53)
    group_total = transfer_total = 0
    for p in (3,5,7):
        for which in ('proper','line','mixed'):
            a,forms,qrows,roots = make_example(which,p)
            group_total += group_checks(a,forms,qrows,p,rng)
            n,complete,r2,rootnum = scalar_checks(a,forms,qrows,roots,p,which,rng)
            t = transfer_checks(a,forms,qrows,roots,p,which) if p==3 or which!='mixed' else 0
            transfer_total += t
            print(f'p={p} {which}: scalar={n} exhaustive={complete} rank2={r2} roots={rootnum} transfer={t}')
    print(f'PASS: group identities={group_total}, direct transfer characters={transfer_total}')

if __name__ == '__main__':
    main()
