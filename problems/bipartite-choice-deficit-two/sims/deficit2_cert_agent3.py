#!/usr/bin/env python3
"""Exact coefficient certificates for Gamma_2. SciPy only proposes multipliers.
Use --generate CERT.json to obtain a rational certificate, then --verify CERT.json
uses only Python's standard library and unbounded integer arithmetic.
"""
import argparse
import itertools as it
import json
from collections import Counter

D = 5
ES = [(), (3,), (3, 5), (3, 5, 9), (3, 5, 9, 17), (3, 5, 6)]


def poly(ms, target, exclude=()):
    """Minimal-support cover polynomial of target (bit mask)."""
    idx = [j for j, s in enumerate(ms) if s & target and j not in exclude]
    result = {}
    for k in range(1, target.bit_count()+1):
        for a in it.combinations(idx, k):
            union = 0
            for j in a:
                union |= ms[j]
            if union & target != target:
                continue
            for j in a:
                rest = 0
                for l in a:
                    if l != j:
                        rest |= ms[l]
                if rest & target == target:
                    break
            else:
                result[a] = 1
    return result


def add(*ps):
    out = Counter()
    for p in ps:
        out.update(p)
    return {t: c for t, c in out.items() if c}


def scale(p, a):
    return {t: c*a for t, c in p.items() if c*a}


def mul(p, q):
    out = Counter()
    for t, c in p.items():
        for u, d in q.items():
            out[tuple(sorted(t+u))] += c*d
    return {t: c for t, c in out.items() if c}


def setup(kind, E=()):
    one = {(): 1}
    if kind == 'S':
        r = 5
        ms = [s for s in range(1, 32) if s.bit_count() == 1 or
              (s.bit_count() == 2 and s not in E) or
              (s.bit_count() == 3 and 31 ^ s in E)]
        obj, fac = poly(ms, 31), 1
        ineq = []
        for J in range(1, 32):
            if J.bit_count() == 2:
                ineq.append(add(scale(poly(ms, J), 4), {(): -3}))
            if J.bit_count() == 3 and not any(s & J == J for s in ms):
                ineq.append(add(scale(poly(ms, J), 16), {(): -11}))
    else:
        assert kind == 'T'
        r = 4
        ms = [s for s in range(1, 16) if s & 7 != 7]
        zi = ms.index(8)
        z = {(zi,): 1}
        v, w = poly(ms, 15, (zi,)), poly(ms, 7, (zi,))
        ep = {(zi,): 2, (zi, zi): 1}  # 2(z+z^2/2)
        # Objective is G = v+w*(z+z^2/2)-(2/5)*(1+z+z^2/2).
        obj = add(scale(v, 10), scale(mul(w, ep), 5),
                  scale(add({(): 2}, ep), -2))
        fac = 10
        ineq = [add(scale(w, 16), {(): -11}),
                add(mul(add({(): 2}, scale(z, -1)), v),
                    scale(mul(add(one, scale(z, -1)), w), -1)),
                add(w, scale(v, -1)), add(one, scale(w, -1))]

    index = {s: j for j, s in enumerate(ms)}
    group = []
    for p in it.permutations(range(r)):
        if kind == 'T' and p[3] != 3:
            continue
        mapped = [sum(1 << p[i] for i in range(r) if s >> i & 1) for s in ms]
        if all(s in index for s in mapped):
            group.append(tuple(index[s] for s in mapped))
    reps, oid = [], {}
    for d in range(D+1):
        for a in it.combinations_with_replacement(range(len(ms)), d):
            if a in oid:
                continue
            j = len(reps)
            reps.append(a)
            for g in group:
                oid[tuple(sorted(g[i] for i in a))] = j
    assert reps[0] == ()
    assert len(oid) == sum(__import__('math').comb(len(ms)+d-1,d) for d in range(D+1))

    def row(p, a=()):
        out = Counter()
        for t, c in p.items():
            out[oid[tuple(sorted(a+t))]] += c
        return tuple(sorted((j, c) for j, c in out.items() if c))

    eq = [((0, 1),)]  # constant orbit average = 1
    seen = set(eq)
    for a in reps:
        if len(a) == D:
            break
        for i in range(r):
            p = {(): -1, **{(j,): 1 for j, s in enumerate(ms) if s >> i & 1}}
            q = row(p, a)
            if q and q not in seen:
                eq.append(q)
                seen.add(q)
    iq = []
    seen = set()
    for p in ineq:
        deg = max(map(len, p))
        for a in reps:
            if len(a)+deg > D:
                break
            q = row(p, a)
            if q and q not in seen:
                iq.append(q)
                seen.add(q)
    c = [0]*len(reps)
    for j, k in row(obj):
        c[j] = k
    return c, fac, eq, iq


def verify(data, cert, kind):
    c, fac, eq, iq = data
    den = cert['den']
    assert type(den) is int and den > 0 and den % fac == 0
    q, h = cert['q'], cert['h']
    assert len(q) == len(eq) and len(h) == len(iq)
    assert all(type(v) is int for v in q+h)
    assert all(v >= 0 for v in h)
    residual = [v*(den//fac) for v in c]
    for rows, coeff in ((eq,q),(iq,h)):
        for a, v in zip(rows, coeff):
            if v:
                for j, k in a:
                    residual[j] -= v*k
    lower = q[0] + sum(min(0, v) for v in residual)
    # S: W >= 2/5 (in fact at least 0.402). T: G >= 0.0175.
    if kind == 'S':
        assert lower*500 >= 201*den, (lower, den)
    else:
        assert lower*400 >= 7*den, (lower, den)
    return lower, den


def generate(data):
    import numpy as np
    from scipy.sparse import coo_matrix
    from scipy.optimize import linprog
    c,fac,eq,iq=data
    def matrix(rows):
        i,j,v=[],[],[]
        for k,a in enumerate(rows):
            for l,w in a:
                i.append(k);j.append(l);v.append(w)
        return coo_matrix((np.array(v,dtype=float),(i,j)),shape=(len(rows),len(c))).tocsc()
    A,B=matrix(eq),matrix(iq)
    b=np.zeros(len(eq));b[0]=1
    res=linprog(np.array(c,dtype=float)/fac,A_eq=A,b_eq=b,A_ub=-B,b_ub=np.zeros(len(iq)),
                bounds=(0,None),method='highs-ipm',options={'dual_feasibility_tolerance':1e-8,
                                                            'primal_feasibility_tolerance':1e-8})
    assert res.status==0,res.message
    den=10**8*fac
    return {'den':den,'q':[round(float(v)*den) for v in res.eqlin.marginals],
            'h':[max(0,round(-float(v)*den)) for v in res.ineqlin.marginals]}


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    mode=ap.add_mutually_exclusive_group(required=True)
    mode.add_argument('--generate',metavar='FILE')
    mode.add_argument('--verify',metavar='FILE')
    args=ap.parse_args()
    if args.verify:
        with open(args.verify) as f:
            certs=json.load(f)
    else:
        certs={}
    cases=[('S',E) for E in ES]+[('T',())]
    for kind,E in cases:
        name=kind+':'+','.join(map(str,E))
        data=setup(kind,E)
        if args.generate:
            certs[name]=generate(data)
        lo,den=verify(data,certs[name],kind)
        print('PASS',name,'orbits',len(data[0]),'equalities',len(data[2]),'inequalities',len(data[3]),
              'exact_lower',str(lo)+'/'+str(den),flush=True)
    if args.generate:
        with open(args.generate,'w') as f:
            json.dump(certs,f,separators=(',',':'),sort_keys=True)
    print('PASS all seven certificates; Omega_S >= 201/500; Omega_T >= 2/5+(7/400)/(5/2)=407/1000')


if __name__=='__main__':
    main()
