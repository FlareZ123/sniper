#!/usr/bin/env python3
"""Exact shared-dual-lift feasibility test, binary AU(3,7), width eight.

Input JSON: B (five 16-bit column-packed basis matrices), R (three
16-bit basis matrices), J (seven lists of four 8-bit quotient-basis
vectors, indexed by x=1..7), top (three 16-bit matrices I,A,D).
F=B^perp. Quotient coordinates use R followed by the least elements
of F extending its span. For other values of a=dim R, use dim B=8-a.
A feasible result constructs ONLY the dual subcode with bottom in J;
it is not a full AU representation. An infeasible result has an
exact XOR-branch certificate. Python 3 standard library only.
"""
import argparse
import json
from functools import reduce
from operator import xor


def dot(a, b):
    return (a & b).bit_count() & 1


def combine(xs, mask):
    return reduce(xor, (x for i, x in enumerate(xs) if mask >> i & 1), 0)


def span(xs):
    out = [0]
    for x in xs:
        out += [x ^ y for y in out]
    return out


def basis(xs):
    b = {}
    result = []
    for x in xs:
        y = x
        while y:
            h = y.bit_length() - 1
            if h in b:
                y ^= b[h]
            else:
                b[h] = y
                result.append(x)
                break
    return result


def columns(m, n):
    return [(m >> (4*i)) & 15 for i in range(n)]


def matvec(m, x, n=4):
    return combine(columns(m, n), x)


def outer(x, v):
    return sum((v if x >> i & 1 else 0) << (4*i) for i in range(3))


def tensor_mask(m, l):
    return sum(l << (8*i) for i in range(m.bit_length()) if m >> i & 1)


def build(instance):
    B, R, J, top = (instance[k] for k in ('B', 'R', 'J', 'top'))
    a = len(R)
    assert 0 <= a <= 4 and len(B) == 8-a
    assert len(basis(B)) == len(B) and len(basis(R)) == a
    assert all(0 <= z < 65536 for z in B+R+top)
    assert all(len(basis(columns(r, 4))) == 4 for r in span(R)[1:])
    assert all(dot(b, r) == 0 for b in B for r in R)
    assert len(top) == 3 and top[0] == 33825
    assert all(len(basis(columns(t, 4))) == 4 for t in span(top)[1:])
    # Surjective evaluations of B imply F has no rank-one words.
    F = [r for r in range(65536) if all(not dot(r, b) for b in B)]
    assert len(F) == 1 << (8+a)
    assert all(len(basis(columns(r, 4))) >= 2 for r in F if r)
    FB = basis(R+F)
    assert FB[:a] == R and len(FB) == a+8
    coords = {r:i for i,r in enumerate(span(FB))}
    assert len(coords) == len(F)
    # Recover all coherent evaluation maps from three graph identifications.
    assert len(J) == 7
    JS = [set(span(j)) for j in J]
    assert all(len(j) == 4 and all(0 <= z < 256 for z in j) for j in J)
    assert all(len(s) == 16 for s in JS)
    assert all(JS[i] & JS[j] == {0} for i in range(7) for j in range(i))
    e1 = span(J[0])
    e2, e4 = [], []
    for z in e1:
        s = [w for w in JS[1] if z ^ w in JS[2]]
        t = [w for w in JS[3] if z ^ w in JS[4]]
        assert len(s) == len(t) == 1
        e2.append(s[0]); e4.append(t[0])
    es = [e1,e2,e4]
    def ell(x,v):
        return combine([e[v] for e in es], x)
    assert all({ell(x,v) for v in range(16)} == JS[x-1] for x in range(1,8)), 'Fano gluing fails'
    rank1 = {ell(x,v):(x,v) for x in range(1,8) for v in range(1,16)}
    assert len(rank1) == 105 and 0 not in rank1
    # Annihilator of the rank-three top subcode on J (4D).
    TJ = [sum(matvec(t, 1<<i) << (4*j) for j,t in enumerate(top)) for i in range(4)]
    L = basis([l for l in range(4096) if all(not dot(l,t) for t in TJ)])
    assert len(L) == 8
    Lwords = span(L)
    # For rank-2 r with class in J_x, unique rank-1 representative x tensor v.
    # The fiber product is parametrized by (r_R, t), of dimension a+12.
    # Each linear functional on the quotient top J space is a word of TJ^perp.
    # Identify its coefficients using the basis L.
    lcache = {}
    clauses, labels = [], []
    for r in F:
        E = basis(columns(r,4))
        z = coords[r] >> a
        if len(E) != 2 or z not in rank1:
            continue
        x,v = rank1[z]
        key = (x,tuple(sorted(span(E))))
        if key not in lcache:
            ls = [i for i,l in enumerate(Lwords) if matvec(l,x,3)==0 and all(not dot(w,e) for w in columns(l,3) for e in E)]
            lcache[key] = basis(ls)
            assert len(lcache[key]) <= 2
        m = (coords[r] & ((1<<a)-1)) | (outer(x,v)<<a)
        forms = [tensor_mask(m,l) for l in lcache[key]]
        assert all(forms) and len(forms)==len(set(forms))
        clauses.append(forms)
        labels.append({'r':r,'x':x,'v':v,'carrier':key[1]})
    return (a+12)*8, clauses, labels


def solve(n, clauses):
    """Return SAT assignment or an UNSAT branch certificate.
    Each literal is an equation mask dot unknown = 1.
    Row provenance uses one bit per (clause,alternative) occurrence.
    A certificate leaf is a list of occurrence indices whose XOR gives 0=1.
    A certificate node [c, children] branches on ALL alternatives of clause c.
    """
    offset = []
    atoms = []
    for c in clauses:
        offset.append(len(atoms)); atoms += c
    nodes = 0
    def reduce_row(mask, rhs, prov, rows):
        # Descending-pivot reduction; continue past unoccupied pivot bits.
        for p,(m,b,q) in sorted(rows.items(), reverse=True):
            if mask >> p & 1:
                mask ^= m; rhs ^= b; prov ^= q
        return mask,rhs,prov
    def leaf(prov):
        return {'xor':[i for i in range(len(atoms)) if prov>>i&1]}
    def rec(rows):
        nonlocal nodes
        nodes += 1
        best = None
        for i,c in enumerate(clauses):
            reduced = [reduce_row(m,1,1<<(offset[i]+j),rows) for j,m in enumerate(c)]
            if any(not m and not b for m,b,p in reduced):
                continue
            score = sum(bool(m) for m,b,p in reduced)
            if best is None or score < best[0]:
                best=(score,i,reduced)
                if score==0:
                    break
        if best is None:
            value=0
            for p,(m,b,q) in sorted(rows.items()):
                if dot(m,value)!=b:
                    value |= 1<<p
            assert all(any(dot(m,value) for m in c) for c in clauses)
            return value,None
        _,i,reduced=best
        children=[]
        for m,b,q in reduced:
            if m==0:
                assert b==1
                children.append(leaf(q))
            else:
                rr=rows.copy(); rr[m.bit_length()-1]=(m,b,q)
                value,cert=rec(rr)
                if value is not None:
                    return value,None
                children.append(cert)
        return None,{'clause':i,'children':children}
    ans,cert=rec({})
    return ans,cert,nodes


def check_certificate(clauses, cert):
    offsets=[]; atoms=[]
    for c in clauses:
        offsets.append(len(atoms)); atoms += c
    def check(c, path):
        if 'xor' in c:
            indices=c['xor']
            return len(indices)%2==1 and all(i in path for i in indices) and reduce(xor,(atoms[i] for i in indices),0)==0
        i=c['clause']; children=c['children']
        return 0<=i<len(clauses) and len(children)==len(clauses[i]) and all(check(child,path|{offsets[i]+j}) for j,child in enumerate(children))
    return check(cert,set())


def run(instance):
    n,clauses,labels=build(instance)
    value,cert,nodes=solve(n,clauses)
    out={'variables':n,'clauses':len(clauses),'clause_sizes':{str(k):sum(len(c)==k for c in clauses) for k in range(3)},'nodes':nodes,'labels':labels}
    if value is None:
        assert check_certificate(clauses,cert)
        out.update(status='UNSAT',certificate=cert)
    else:
        assert 0 <= value < 1<<n
        out.update(status='SAT',assignment=value)
    return out


def selftest():
    import random
    random.seed(99)
    # Independent exhaustive truth table, including empty and duplicate clauses.
    for n in range(1,9):
        for _ in range(100):
            clauses=[[random.randrange(1<<n) for j in range(random.randrange(4))] for i in range(random.randrange(13))]
            a,c,_=solve(n,clauses)
            truth=any(all(any(dot(m,v) for m in cl) for cl in clauses) for v in range(1<<n))
            assert (a is not None)==truth
            if not truth:
                assert check_certificate(clauses,c)
            else:
                assert all(any(dot(m,a) for m in cl) for cl in clauses)
    print('800 exact truth-table cross-checks passed')


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('input',nargs='?');p.add_argument('--selftest',action='store_true');args=p.parse_args()
    if args.selftest:
        selftest()
    if args.input:
        with open(args.input) as f:
            print(json.dumps(run(json.load(f)),sort_keys=True))
