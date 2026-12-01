#!/usr/bin/env python3
"""Finite coefficient/exclusion checks and high-precision critical-scale sanity checks.
Analytic proof: ../im-results/critical-repetition-parabolic-agent45.md.
Requires mpmath for the final (non-proof) numerical section.
"""
from itertools import combinations, product
from math import comb
import mpmath as mp


def poly_power(n):
    return [comb(n, j) for j in range(n + 1)]


def add(*ps):
    out = [0] * max(map(len, ps))
    for p in ps:
        for i, a in enumerate(p):
            out[i] += a
    return out


def mul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i+j] += a*b
    return out


def graph():
    return []


def layer(g, n):
    old = len(g)
    g.extend(set() for _ in range(n))
    return list(range(old, old+n))


def edge(g, a, b):
    g[a].add(b)
    g[b].add(a)


def join(g, a, b):
    for i, j in product(a, b):
        edge(g, i, j)


def sparse_cell(g, q, a, entropy):
    left, right, central = layer(g, q), layer(g, q), layer(g, q-1)
    join(g, central, left+right)
    if entropy:
        x = layer(g, 2)
        edge(g, *x)
        join(g, [x[0]], left[:a]+right[:a])
        join(g, [x[1]], left[a:]+right[a:])
    return left, right


def sparse_cycle(q, a, L=2, r=2):
    g = graph()
    seq = [True]*L+[False]
    cells = [sparse_cell(g,q,a,e) for e in seq*r]
    for i, (_, R) in enumerate(cells):
        D = layer(g, q)
        join(g, D, R+cells[(i+1)%len(cells)][0])
    assert len(g) == r*((4*q+1)*L+4*q-1)
    return g


def join_cycle(q, L=2, r=2):
    g = graph()
    seq = ([('A','B'),('A','A')]*L+[('C','A')])*r
    layers = []
    for t in (t for pair in seq for t in pair):
        v = layer(g, q+(t != 'A'))
        if t == 'B':
            edge(g, v[0], v[1])
        layers.append(v)
    for i,v in enumerate(layers):
        join(g, v, layers[(i+1)%len(layers)])
    assert len(g) == r*((4*q+1)*L+2*q+1)
    return g


def induced_subdivided_claw(g, t):
    # t=2 for S122 (two arms extend), t=3 for S222.
    for center, N in enumerate(g):
        for first in combinations(N, 3):
            if any(y in g[x] for x,y in combinations(first,2)):
                continue
            private = [g[x] - ({center} | N | g[y] | g[z])
                       for x,y,z in [(first[0],first[1],first[2]),
                                     (first[1],first[0],first[2]),
                                     (first[2],first[0],first[1])]]
            for extend in combinations(range(3),t):
                for second in product(*(private[i] for i in extend)):
                    if len(set(second)) == t and all(y not in g[x] for x,y in combinations(second,2)):
                        return center, first, second
    return None


def independent_poly(g, forbidden):
    # Exact recursion over available vertex masks, no floating point.
    nbr = [sum(1<<j for j in N) for N in g]
    from functools import lru_cache
    @lru_cache(None)
    def visit(mask):
        if not mask:
            return [1]
        v = (mask & -mask).bit_length()-1
        rest = mask ^ (1<<v)
        return add(visit(rest), [0]+visit(rest & ~nbr[v]))
    return visit(((1<<len(g))-1) & ~sum(1<<i for i in forbidden))


def predicted(q,a,entropy,u,v):
    k = q*(2-u-v)
    if not entropy:
        return add(poly_power(k),poly_power(q-1),[-1])
    common = poly_power(q-1)
    common[0] -= 1
    return add(poly_power(k), [0]+poly_power(a*(2-u-v)),
               [0]+poly_power((q-a)*(2-u-v)),mul(common,[1,2]))


def exact_checks():
    count=0
    for q in range(2,7):
        g=join_cycle(q)
        assert max(map(len,g))==2*q+1
        assert induced_subdivided_claw(g,2) is None
        for a in range(1,q):
            g=sparse_cycle(q,a)
            assert max(map(len,g))==2*q
            assert induced_subdivided_claw(g,3) is None
            for entropy in (False,True):
                g=graph(); left,right=sparse_cell(g,q,a,entropy)
                for u,v in product((0,1),repeat=2):
                    forbidden=(left if u else [])+(right if v else [])
                    actual=independent_poly(g,forbidden)
                    want=predicted(q,a,entropy,u,v)
                    while len(want)>1 and want[-1]==0:want.pop()
                    assert actual==want,(q,a,entropy,u,v,actual,want)
                    count+=1
    print('Exact cell polynomial identities:',count)
    print('E-free degree and S222-free degree finite checks q=2..6: PASS')


def transfer(q,a,L,z,kind):
    g=z**(mp.mpf(q)/2)
    A=(1+z)**q-1
    if kind=='join':
        B=(1+2*z)*(1+z)**(q-1)-1
        C=(1+z)**(q+1)-1
        def pair(x,y):
            return mp.matrix([[(1+x)/y,1/g],[g/y,1]])
        return (pair(A,B)*pair(A,A))**L*pair(C,A)
    def mat(entropy):
        def Q(k):
            if not entropy:
                return (1+z)**(q-1)+(1+z)**(q*k)-1
            return ((1+z)**(q*k)+z*((1+z)**(a*k)+(1+z)**((q-a)*k))
                    +((1+z)**(q-1)-1)*(1+2*z))
        return mp.matrix([[Q(2),Q(1)*A/g],[Q(1)*g,Q(0)*A]])/z**(2*q)
    return mat(True)**L*mat(False)


def numeric_checks():
    mp.mp.dps=100
    u=mp.mpc('0.2','1.1');c=mp.mpf('1.25')
    for kind in ('join','sparse'):
        for q in (2,3,4,5):
            a=q//2; K=3 if kind=='join' else 4+(a==1)+(q-a==1)
            sign=1 if kind=='join' else -1
            target=2*mp.exp(sign*u/2)*mp.cosh(mp.sqrt(u*u/4+K*K*c*c))
            errors=[]
            for L in (12,20,28):
                def ratio(z):
                    P=transfer(q,a,L,z,kind)
                    return P[0,0]/P[1,1] if kind=='join' else P[1,1]/P[0,0]
                lam=mp.findroot(lambda x:ratio(x)-1,(mp.mpf(2)**L*mp.mpf('.99'),mp.mpf(2)**L*mp.mpf('1.01')))
                r=int(c*lam**(mp.mpf(q-1)/2));z=lam*mp.exp(u/r)
                P=transfer(q,a,L,z,kind)
                P=P/(P[1,1] if kind=='join' else P[0,0])
                D=mp.diag([1,mp.sqrt(lam)]);P=D**-1*P*D
                power=P**r
                value=power[0,0]+power[1,1]
                err=abs(value-target)/abs(target)
                errors.append(err)
            assert errors[-1]<errors[0] and errors[-1]<mp.mpf('0.02'),(kind,q,errors)
            print(kind,'q=',q,'relative limit errors:',*(mp.nstr(e,5) for e in errors))
    print('Numerical critical-scale regressions PASS (not proof)')

if __name__=='__main__':
    exact_checks()
    numeric_checks()
