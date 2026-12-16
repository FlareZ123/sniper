"""Literal finite subgroup-fiber checks for restricted-residue interpolation."""
from collections import Counter, defaultdict
from itertools import product
from math import gcd, lcm, prod


def phi(n):
    return sum(gcd(n, x) == 1 for x in range(n))


def vp(n, p):
    v = 0
    while n % p == 0:
        v += 1
        n //= p
    return v


def elems(moduli):
    return product(*(range(n) for n in moduli))


def ord_ab(x, mods):
    return lcm(*(m // gcd(a, m) for a, m in zip(x, mods)))


def canonical(x, mods):
    n = ord_ab(x, mods)
    return min(tuple(a * u % m for a, m in zip(x, mods))
               for u in range(n) if gcd(u, n) == 1)


def rank_mod(rows, p):
    a = [[x % p for x in row] for row in rows]
    r = 0
    for col in range(len(a[0])):
        k = next((k for k in range(r, len(a)) if a[k][col]), None)
        if k is None:
            continue
        a[r], a[k] = a[k], a[r]
        v = pow(a[r][col], -1, p)
        a[r] = [x * v % p for x in a[r]]
        for k in range(len(a)):
            if k != r:
                v = a[k][col]
                a[k] = [(x-v*y) % p for x, y in zip(a[k], a[r])]
        r += 1
        if r == len(a):
            break
    return r


def char_matrix(mods):
    """Rows are nontrivial cyclic groups, columns nonzero characters."""
    xs = sorted({canonical(x, mods) for x in elems(mods)} - {tuple(0 for _ in mods)})
    chars = list(elems(mods))[1:]
    l = lcm(*mods)
    mat = [[int(sum(a*b*(l//m) for a,b,m in zip(x, chi, mods)) % l != 0)
            for chi in chars] for x in xs]
    return xs, mat


def check_characters():
    n = 0
    for mods in [(2, 2), (4, 2), (3, 3), (9, 3), (2, 3, 3), (4, 3), (2, 3, 5)]:
        xs, mat = char_matrix(mods)
        for ell in [2,3,5,7,11,13,17,19]:
            if gcd(ell, prod(mods)) == 1:
                assert rank_mod(mat, ell) == len(xs), (mods, ell)
                n += 1
    return n


def base_orders(qpow, m, g):
    # (a,b) in C_qpow semidirect C_m, action a -> g^b a.
    out = []
    for a,b in product(range(qpow), range(m)):
        k = m // gcd(b,m)
        s = a*sum(pow(g,b*t,qpow) for t in range(k)) % qpow
        out.append((a,b,k*qpow//gcd(qpow,s)))
    return out


def check_fibers(qpow, m, g, p, L, d0):
    """Pad the abelian quotient with C_{p^L} and two C_{d0} copies."""
    pm = p**vp(m,p)
    pmods = (pm, p**L)
    omods = (m//pm, d0, d0)
    cps = {canonical(x,pmods) for x in elems(pmods)}
    zeros = canonical((0,0),pmods)
    selected = [canonical((0,1,0),omods), canonical((0,0,1),omods)]
    counts = Counter()
    prof = Counter()
    for a,b,o in base_orders(qpow,m,g):
        for z,u,v in product(range(p**L),range(d0),range(d0)):
            d = lcm(o,ord_ab((z,u,v),(p**L,d0,d0)))
            cp = canonical((b%pm,z),pmods)
            co = canonical((b%(m//pm),u,v),omods)
            prof[d] += 1
            if co in selected:
                counts[cp,co,d] += 1
    for key in counts:
        assert counts[key] % phi(key[-1]) == 0
    for d in prof:
        assert prof[d] % phi(d) == 0
    for cp in cps:
        for d in prof:
            assert counts[cp,selected[0],d] == counts[cp,selected[1],d]
    # Exact same-order dummy fibers: |D[d]| where D=C_qpow.
    diag = []
    for j in range(L+1):
        cp = canonical((0,0 if j==0 else p**(L-j)),pmods)
        d = p**j*d0
        val = counts[cp,selected[0],d]//phi(d)
        assert val == gcd(qpow,d), (qpow,m,p,j,val)
        diag.append(val)
        for i in range(j):
            dd = p**i*d0
            assert counts[cp,selected[0],dd] == 0
    # Constant and character-toggle columns span every vector at d0.
    chars = list(elems(pmods))[1:]
    l = lcm(*pmods)
    rows = []
    for j in range(L+1):
        d = p**j*d0
        c = {cp: counts[cp,selected[0],d]//phi(d) for cp in cps}
        rows.append([sum(c.values())]+[
            sum(c[cp] for cp in cps if sum(a*b*(l//mod) for a,b,mod in zip(cp,chi,pmods))%l)
            for chi in chars])
    nr=0
    for ell in [2,3,5,7,11,13,17,19]:
        if gcd(ell, qpow*m*p*d0)==1:
            assert rank_mod(rows,ell)==L+1, (qpow,m,p,L,d0,ell,rows)
            nr+=1
    return len(base_orders(qpow,m,g))*p**L*d0*d0, len(cps), diag, nr


def check_algebra():
    # Count cyclic subgroups directly in G and G x C_t, compare raw product.
    n=0
    for qpow,m,g,t in [(3,2,2,3),(7,3,2,7),(9,2,8,2),(7,6,3,6)]:
        e=Counter(o for a,b,o in base_orders(qpow,m,g))
        c={d:v//phi(d) for d,v in e.items()}
        f=Counter(lcm(o,t//gcd(t,x)) for a,b,o in base_orders(qpow,m,g) for x in range(t))
        expected=Counter()
        for d,a in c.items():
            for b in range(1,t+1):
                if t%b==0:
                    expected[lcm(d,b)]+=a*phi(gcd(d,b))
        assert dict(expected)=={d:v//phi(d) for d,v in f.items()}
        n+=1
    return n


if __name__ == '__main__':
    print('character incidence ranks:',check_characters())
    for args in [(3,2,2,3,2,2),(9,2,8,3,2,2),(7,3,2,3,2,7),(7,6,3,3,2,14),(7,3,2,7,1,3)]:
        print('fiber check',args,check_fibers(*args))
    print('raw algebra direct products:',check_algebra())
    print('PASS')
