"""Exact rational-polynomial certificate for the three-bit two-level Penney race."""
from itertools import combinations, product
from math import comb
from functools import lru_cache
from sympy import QQ, Poly, Rational as R, fraction
from sympy.polys.fields import field

K, p = field('p', QQ)
q = 1 - p
x = p.as_expr()
words = tuple(''.join(w) for w in product('HT', repeat=3))
pairs = tuple(combinations(words, 2))
A1 = ('TTH', 'TTT')
A2 = ('HTT', 'TTH')
B1 = ('HTT', 'THT')
B2 = ('THT', 'TTT')
B3 = ('HHT', 'THH')
F1 = q / (1 + p - p*p)
F2 = p*(p*p-2*p+3)/(1+p)
F3 = q

def graph(a, b):
    targets = a + b
    assert len(set(targets)) == 4
    states = [('', 0)]
    index = {states[0]: 0}
    edges = []
    for suffix, mask in states:
        row = []
        for c in 'HT':
            z = suffix + c
            m = mask
            if len(z) == 3 and z in targets:
                m |= 1 << targets.index(z)
            if m & 3 == 3:
                row.append(-1)
            elif m & 12 == 12:
                row.append(-2)
            else:
                s = (z[-2:], m)
                if s not in index:
                    index[s] = len(states)
                    states.append(s)
                row.append(index[s])
        edges.append(row)
    return edges

@lru_cache(None)
def probability(a, b):
    if a > b:
        return 1 - probability(b, a)
    g = graph(a, b)
    n = len(g)
    E, r = [], []
    for row in g:
        d, z = {}, K.zero
        for t, w in zip(row, (p, q)):
            if t == -1:
                z += w
            elif t >= 0:
                d[t] = d.get(t, K.zero) + w
        E.append(d)
        r.append(z)
    left = set(range(1, n))
    while left:
        i = min(left, key=lambda j: (len(E[j]), sum(j in E[h] for h in left), j))
        left.remove(i)
        d = E[i]
        fac = 1-d.pop(i, K.zero)
        assert fac != 0
        r[i] /= fac
        for j in d:
            d[j] /= fac
        for h in left | {0}:
            z = E[h].pop(i, K.zero)
            if z:
                r[h] += z*r[i]
                for j, v in d.items():
                    E[h][j] = E[h].get(j, K.zero) + z*v
    fac = 1-E[0].get(0, K.zero)
    assert fac != 0
    return r[0]/fac

def coeff(poly, l, u):
    """Coefficients of (1+t)^degree P((l+u*t)/(1+t))."""
    if poly.is_zero:
        return [0]
    n = poly.degree()
    c = [sum(poly.nth(k)*comb(k, j)*l**(k-j) for k in range(j, n+1))*(u-l)**j
         for j in range(n+1)]
    return [sum(c[j]*comb(n-j, i-j) for j in range(i+1)) for i in range(n+1)]

def sign_cert(f, l, u, strict=False):
    n, d = fraction(f.as_expr())
    P, D = Poly(n, x), Poly(d, x)
    if D.eval((l+u)/2) < 0:
        P, D = -P, -D
    nc, dc = coeff(P, l, u), coeff(D, l, u)
    return min(nc) >= 0 and min(dc) >= 0 and max(dc) > 0 and (not strict or max(nc) > 0)

def main():
    replies = {a: tuple(b for b in pairs if not set(a) & set(b)) for a in pairs}
    assert len(pairs) == 28 and all(len(v) == 15 for v in replies.values())
    assert probability(A1, B1) == F1
    assert probability(A2, B2) == F2
    assert probability(A2, B3) == F3
    g = p**5-3*p**4+4*p**3-2*p*p-3*p+1
    h = p**3-p*p+3*p-1
    assert F1-F2 == g/((p+1)*(1+p-p*p))
    assert F2-F3 == h/(1+p)
    assert F3-F1 == p*q*q/(1+p-p*p)
    gp = 5*p**4-12*p**3+12*p*p-4*p-3
    hp = 3*p*p-2*p+3
    assert sign_cert(-gp, R(0), R(1,2), True)
    assert sign_cert(hp, R(0), R(1,2), True)
    assert g.as_expr().subs(x, R(301,1000)) > 0 > g.as_expr().subs(x,R(303,1000))
    assert h.as_expr().subs(x, R(361,1000)) < 0 < h.as_expr().subs(x,R(363,1000))
    regions = ((R(0),R(303,1000),A1,F1,None,B1),
               (R(301,1000),R(363,1000),A2,F2,B3,B2),
               (R(361,1000),R(1,2),A2,F3,B2,B3))
    for i,(l,u,a,f,exception,best) in enumerate(regions,1):
        lower=0
        for b in replies[a]:
            if b == exception:
                continue
            assert sign_cert(probability(a,b)-f,l,u,b!=best), (i,'lower',a,b)
            lower += 1
        upper=0
        for aa in pairs:
            if aa in (A1,A2):
                continue
            witnesses=[b for b in replies[aa] if sign_cert(f-probability(aa,b),l,u,True)]
            assert witnesses, (i,'upper',aa)
            print('upper',i,aa,witnesses[0])
            upper += 1
        print('region',i,'lower',lower,'upper',upper)
    half=R(1,2)
    fair=[]
    for a in pairs:
        v=[(probability(a,b).as_expr().subs(x,half),b) for b in replies[a]]
        z=min(s for s,_ in v)
        assert z <= half
        if z == half:
            fair.append((a,tuple(b for s,b in v if s==z)))
    assert fair == [(('HHT','THH'),(('HTT','TTH'),)),
                    (('HTT','THH'),(('HTH','THT'),)),
                    (('HTT','TTH'),(('HHT','THH'),))]
    print('fair optimal choices',fair)
    print('PASS: all-bias minimax; 43 lower and 78 upper interval certificates')

if __name__ == '__main__':
    main()
