#!/usr/bin/env python3
"""Exact all-characteristic certificate for centered moment systems.
No sampling of field elements. SymPy generates rational Bezout identities;
a separate integer convolution checker verifies the final certificates.
"""
from argparse import ArgumentParser
from functools import reduce
from itertools import product
from math import gcd, lcm, prod
from pathlib import Path
import sympy as sp
import sys
if hasattr(sys, "set_int_max_str_digits"):
    sys.set_int_max_str_digits(0)

Z = sp.Symbol('z')


def trim(a):
    a = list(a)
    while a and not a[-1]:
        a.pop()
    return a


def add(a, b):
    return trim([(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0)
                 for i in range(max(len(a), len(b)))])


def scale(a, c):
    return trim([c*x for x in a])


def shift(a, j):
    return [0]*j + list(a) if a else []


def mul(a, b):
    if not a or not b:
        return []
    c = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return trim(c)


def content(a):
    return reduce(gcd, a, 0)


def smooth_part_removed(a, E):
    a = abs(a)
    if a == 0:
        return 0
    for p in range(2, E+1):
        while a % p == 0:
            a //= p
    return a


def Q(d):
    """Normalized orientation coefficient, including cyclic closing edge."""
    n = len(d)
    A = [[1], [], [], [1]]
    for i, x in enumerate(d):
        s, h = (0, n-1) if i == n-1 else (1, 0)
        B = [shift([x], s), shift([-1], h),
             shift([x*(x-1)], s), shift([-x], h)]
        A = [add(mul(A[0], B[0]), mul(A[1], B[2])),
             add(mul(A[0], B[1]), mul(A[1], B[3])),
             add(mul(A[2], B[0]), mul(A[3], B[2])),
             add(mul(A[2], B[1]), mul(A[3], B[3]))]
    return add(A[0], A[3])


def orientation_Q(d):
    n = len(d)
    out = [0]*(2*n-1)
    for bits in product(range(2), repeat=n):
        exps = [bits[i-1]+1-bits[i] for i in range(n)]
        s = sum((1-bits[i]) for i in range(n-1)) + (n-1)*bits[-1]
        v = (-1)**sum(bits)
        for x, e in zip(d, exps):
            v *= prod(x-j for j in range(e))
        out[s] += v
    return trim(out)


def row(d, r, t):
    den = [prod(range(x+1, x+r+1)) if x+r > t else 0 for x in d]
    K = prod(x or 1 for x in den)
    B = []
    for i, D in enumerate(den):
        if D:
            e = d.copy()
            e[i] += r
            B = add(B, shift(scale(Q(e), K//D), i*r))
    return scale(Q(d), K), B


def grids(n, t, r):
    def make(i, x, j=None, y=0):
        d = [t]*n
        d[i] -= x
        if j is not None:
            d[j] -= y
        assert min(d) >= 0 and sum(d) == n*t-r
        return d
    if r <= t:
        return ([make(j, r) for j in range(min(n,4))]
                + [make(0, r-1, j, 1) for j in range(1,min(n,4))]
                + [make(j,r-1,j+1,1) for j in range(1,min(n-1,4))])
    assert r == t+1
    return ([make(0,t,j,1) for j in range(1,min(n,5))]
            + [make(j,t,0,1) for j in range(1,min(n,4))])


def pairs(n):
    order = [(0,1),(0,2),(1,2),(0,4),(1,4),(2,4),(0,3),(1,3),(2,3)]
    order += [(i,j) for i in range(n) for j in range(i+1,n)]
    return list(dict.fromkeys((i,j) for i,j in order if j<n))


def poly(a):
    return sp.Poly.from_list(list(reversed(a)), Z, domain=sp.QQ)


def int_coeffs(p, c):
    return trim([int(x*c) for x in reversed(p.all_coeffs())])


def bezout(a, b):
    u,v,h = sp.gcdex(poly(a), poly(b))
    if h.degree() != 0:
        return None
    u,v = u.mul_ground(1/h.LC()), v.mul_ground(1/h.LC())
    c = lcm(*(int(x.q) for x in u.all_coeffs()+v.all_coeffs()))
    U,V = int_coeffs(u,c), int_coeffs(v,c)
    assert add(mul(U,a),mul(V,b)) == [c]
    return c,U,V


def egcd(a,b):
    x0,x1,y0,y1=1,0,0,1
    while b:
        q,a,b=a//b,b,a%b
        x0,x1=x1,x0-q*x1
        y0,y1=y1,y0-q*y1
    if a<0:
        a,x0,y0=-a,-x0,-y0
    return a,x0,y0


def verify_profile(n,k,r,full=True):
    t,E = k-1,n*(k-2)
    top = Q([t]*n)
    g = content(top)
    assert smooth_part_removed(g,E)==1 and top[0] and top[-1]
    T = [x//g for x in top]
    ds = grids(n,t,r)
    rows = [row(d,r,t) for d in ds]
    # All factorial arguments in the coefficient conversion are < q, since q>E.
    assert max(max(d)+r for d in ds) <= E
    C,U,terms = 0,[],[]
    for i,j in pairs(len(ds)):
        A,B=rows[i]; F,G=rows[j]
        M=add(mul(A,G),scale(mul(B,F),-1))
        if not M:
            continue
        out=bezout(T,M)
        if out is None:
            continue
        c,u,v=out
        D,x,y=egcd(C,c)
        if D==C:
            continue
        U=add(scale(U,x),scale(u,y))
        terms=[(scale(a,x),b,ij) for a,b,ij in terms]+[(scale(v,y),M,(i,j))]
        C=D
        if smooth_part_removed(C,E)==1:
            break
    assert C>0 and smooth_part_removed(C,E)==1, (n,k,r,C)
    if full:
        check=mul(U,T)
        for v,M,_ in terms:
            check=add(check,mul(v,M))
        assert check==[C]
    return T,U,terms,C


def lean_list(xs):
    return '['+', '.join(str(x) for x in xs)+']'


def write_lean(path, certs):
    # The independent Lean evaluator validates the complete combined identity.
    # Large coefficient arrays are represented as literals, not native code.
    with open(path,'w') as f:
        f.write('import SunMomentCert111\nopen SunMomentCert111\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\nnamespace SunMomentGenerated111\n')
        for n,k,r,T,U,terms,C in certs:
            tag=f'c{n}_{k}_{r}'
            arr=[(U,T)]+[(v,M) for v,M,_ in terms]
            f.write(f'def {tag} : List (List Int × List Int) := [\n')
            f.write(',\n'.join('  ('+lean_list(a)+', '+lean_list(b)+')' for a,b in arr))
            f.write('\n]\n')
            f.write(f'theorem {tag}_checked : certOK {tag} {C} = true := by decide\n')
            f.write(f'theorem {tag}_identity {{F : Type}} [Lean.Grind.CommRing F] (z : F) : evalCert z {tag} = (@Int.cast F Lean.Grind.Ring.intCast {C}) := by\n  exact cert_sound z {tag} {C} {tag}_checked\n')
            f.write(f'#print axioms {tag}_identity\n')
        f.write('end SunMomentGenerated111\n')


def main():
    ap=ArgumentParser();ap.add_argument('--max-k',type=int,default=8);ap.add_argument('--lean',type=Path);ap.add_argument('--lean-max-k',type=int,default=5)
    ap.add_argument('--only-n',type=int);ap.add_argument('--min-k',type=int,default=5)
    args=ap.parse_args()
    certs=[]; profiles=cases=0
    # Independent orientation enumeration on every grid used for the small cases.
    for k in range(args.min_k,args.max_k+1):
        for n in range(4,4*k-10,2):
            if args.only_n and n!=args.only_n: continue
            t=k-1
            if n<=8:
                assert Q([t]*n)==orientation_Q([t]*n)
            profiles+=1
            for r in range(2,k+1):
                if n<=8:
                    for d in grids(n,t,r):
                        assert Q(d)==orientation_Q(d)
                        for i in range(n):
                            if d[i]+r>t:
                                e=d.copy();e[i]+=r
                                assert Q(e)==orientation_Q(e)
                T,U,terms,C=verify_profile(n,k,r)
                cases+=1
                if args.lean and k<=args.lean_max_k:
                    certs.append((n,k,r,T,U,terms,C))
                print(f'n={n} k={k} r={r} terms={len(terms)} constant={C}',flush=True)
    if args.lean:
        write_lean(args.lean,certs)
    print(f'PASS: {profiles} profiles, {cases} exact integer Bezout certificates; {len(certs)} Lean certificates generated')

if __name__=='__main__':
    main()
