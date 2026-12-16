#!/usr/bin/env python3
"""Exact certificate for the small-offset cases of the triple prime gate."""
from fractions import Fraction as F
from math import prod


def add(p, q):
    n = max(len(p), len(q))
    return tuple((p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0) for i in range(n))


def scale(a, p):
    return tuple(a*x for x in p)


def sub(p, q):
    return add(p, scale(-1, q))


def mul(p, q):
    r = [0]*(len(p)+len(q)-1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i+j] += a*b
    return tuple(r)


def pp(ps):
    r = (1,)
    for p in ps:
        r = mul(r, p)
    return r


def val(p, t):
    r = 0
    for a in reversed(p):
        r = a+t*r
    return r


def good(p):
    return p[0] > 0 and all(a >= 0 for a in p)


def bounds(e, L0, lower, stronger):
    def lin(b, c):
        return (b*L0+c, b)
    rs = []
    for j in range(1, e+4):
        a, B, D, A = lin(1,j), lin(2,e+5-j), lin(2,e+4-j), lin(1,e+3-2*j)
        if stronger and j <= 2:
            den = pp(lin(2,7-j-i) for i in range(1,13))
            def num(k):
                return pp(lin(1,j+i) if i<=k else lin(2,7-j-i) for i in range(1,13))
            w = sub(sub(sub(den,num(2)),num(4)),scale(6,num(12)))
            assert good(w) and good(den)
            rs.append((scale(2,mul(a,den)),add(scale(2,mul(B,den)),mul(lin(1,-2),w))))
        elif lower:
            rs.append((scale(e,mul(a,D)),add(scale(e,mul(B,D)),mul(lin(1,e*(3-e)),A))))
        else:
            rs.append((mul(a,D),add(mul(B,D),scale(2,A))))
    return rs


def gap(e, bs):
    a,b = zip(*bs)
    d = pp(b)
    for j, c in ((1,1),(2,2),(e,1),(e+3,1)):
        d = sub(d,scale(c,mul(pp(a[:j]),pp(b[j:]))))
    return d


def literal_ratio(e,L,j,lower,stronger):
    C = F(L,e)-e+1 if lower else 0
    a=L+j
    N=3*L+e+4
    if stronger and j<=2:
        m=lambda k: prod(F(a+i,N-a-i+1) for i in range(1,k+1))
        w=1-m(2)-m(4)-6*m(12)
        assert w>0
        return F(a,1)/(N-a+1+C*w)
    return F(a,1)/(N-a+1+(C+2)*F(N-2*a-1,N-a))


def compare(e,L0,lower,stronger,t,bs):
    L=L0+t
    r=[F(val(a,t),val(b,t)) for a,b in bs]
    assert r == [literal_ratio(e,L,j,lower,stronger) for j in range(1,e+4)]
    v=1-prod(r[:1])-2*prod(r[:2])-prod(r[:e])-prod(r)
    assert v == F(val(gap(e,bs),t),prod(val(b,t) for _,b in bs))
    assert v>0


def main():
    small=0
    for e,L0,stronger in [(2,36,True),(4,12,False),(6,30,False)]:
        bs=bounds(e,L0,True,stronger)
        g=gap(e,bs)
        assert all(good(b) for _,b in bs) and good(g)
        degree=max(i for i,a in enumerate(g) if a)
        for t in (0,1,2,10,100,10**6):
            compare(e,L0,True,stronger,t,bs)
        print(f'e={e}: shift={L0}, cleared gap degree={degree}, all coefficients nonnegative, constant positive')
        for L in range(e+5,L0):
            lower=L>=e*(e-1)
            point=bounds(e,L,lower,False)
            assert all(val(b,0)>0 for _,b in point) and val(gap(e,point),0)>0
            compare(e,L,lower,False,0,point)
            small+=1
    assert small==51
    print(f'{small} exceptional lengths and 18 literal rational transfer checks PASS')
    assert 152*(12*8+7)*3**8 <=375*5**8
    print('geometric envelope base e=8 PASS (inductive step in manuscript/Lean)')

if __name__=='__main__':
    main()
