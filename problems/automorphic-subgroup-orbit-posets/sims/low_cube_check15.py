#!/usr/bin/env python3
"""Exact rank-wise orbit-mass check of the 29 primitives at b=d=3.

This solves literal finite-group endomorphism congruences, independently of
the marked-pair classification used in the proof.  Orbit masses are compared
with the Gaussian subgroup-count formula at every rank.  No ambient group or
automorphism group is enumerated.  Usage: python low_cube_check15.py p r s.
"""
from collections import Counter
from itertools import product, combinations
from math import prod
from time import perf_counter
import json
import sys

def rank(rows, p):
    a = [[x % p for x in r] for r in rows if any(x % p for x in r)]
    if not a:
        return 0
    k = 0
    for j in range(len(a[0])):
        q = next((i for i in range(k, len(a)) if a[i][j]), None)
        if q is None:
            continue
        a[k], a[q] = a[q], a[k]
        inv = pow(a[k][j], -1, p)
        a[k] = [x * inv % p for x in a[k]]
        for i in range(k + 1, len(a)):
            c = a[i][j]
            if c:
                a[i] = [(x-c*y) % p for x, y in zip(a[i], a[k])]
        k += 1
        if k == len(a):
            break
    return k


def gaussian(n, k, p):
    v = den = 1
    for i in range(k):
        v *= p ** (n - i) - 1
        den *= p ** (k - i) - 1
    return v // den


def subgroup_rank_counts(exps, p):
    lam = [sum(a >= i for a in exps) for i in range(1, max(exps) + 1)]
    by = Counter()
    for mu in product(*(range(k + 1) for k in lam)):
        if any(mu[i] < mu[i + 1] for i in range(len(mu) - 1)):
            continue
        v = 1
        for i, k in enumerate(lam):
            nxt = mu[i + 1] if i + 1 < len(mu) else 0
            v *= p ** (nxt * (k - mu[i])) * gaussian(k - nxt, mu[i] - nxt, p)
        by[sum(mu)] += v
    return by


def kernel_data(rows, nvars, p, exponent, selected):
    modulus = p ** exponent
    a = [[x % modulus for x in row] for row in rows]
    track = [[int(i == j) for j in range(nvars)] for i in selected]
    def valuation(x):
        if not x:
            return exponent
        n = 0
        while x % p == 0:
            x //= p
            n += 1
        return n
    k = 0
    vals = []
    while k < min(len(a), nvars):
        pivot = None
        best = exponent
        for i in range(k, len(a)):
            for j in range(k, nvars):
                v = valuation(a[i][j])
                if v < best:
                    best, pivot = v, (i, j)
                    if v == 0:
                        break
            if best == 0:
                break
        if pivot is None:
            break
        i, j = pivot
        a[k], a[i] = a[i], a[k]
        if j != k:
            for row in a:
                row[k], row[j] = row[j], row[k]
            for row in track:
                row[k], row[j] = row[j], row[k]
        divisor = p ** best
        inv = pow(a[k][k] // divisor, -1, modulus)
        a[k] = [x * inv % modulus for x in a[k]]
        assert a[k][k] == divisor
        for i in range(k + 1, len(a)):
            c = a[i][k] // divisor
            if c:
                a[i] = [(x - c * y) % modulus for x, y in zip(a[i], a[k])]
        for j in range(k + 1, nvars):
            c = a[k][j] // divisor
            if c:
                a[k][j] = 0
                for row in track:
                    row[j] = (row[j] - c * row[k]) % p
        vals.append(best)
        k += 1
    return (sum(vals) + exponent * (nvars - k),
            [[track[i][j] % p for i in range(len(selected))]
             for j in range(k, nvars)])


def independent(rows, p):
    basis = []
    for row in rows:
        if rank(basis + [row], p) > len(basis):
            basis.append(row)
    return basis


def diag_good(v, blocks, p):
    offset = 0
    for n in blocks:
        m = [v[offset + i*n:offset + (i+1)*n] for i in range(n)]
        if rank(m, p) < n:
            return False
        offset += n * n
    return True


def stabilizer(exps, gs, hs, p, blocks):
    n, k = len(exps), len(gs)
    a = max(exps)
    variables = n*n + k*k
    def tid(i, j): return i*n+j
    def sid(i, j): return n*n+i*k+j
    rows = []
    for i, ei in enumerate(exps):
        for c in range(k):
            row = [0] * variables
            for j, ej in enumerate(exps):
                row[tid(i,j)] += p ** (a-ei + max(ei-ej,0)) * gs[c][j]
            for out in range(k):
                row[sid(out,c)] -= p ** (a-ei + max(hs[out]-hs[c],0)) * gs[out][i]
            rows.append(row)
    selected = []
    off = 0
    for b in blocks:
        selected.extend(tid(off+i,off+j) for i in range(b) for j in range(b))
        off += b
    power, projection = kernel_data(rows, variables, p, a, selected)
    redundancy = sum(a-min(i,j) for i in exps for j in exps)
    redundancy += sum(a-min(i,j) for i in hs for j in hs)
    power -= redundancy
    basis = independent(projection, p)
    good = 0
    for coeff in product(range(p), repeat=len(basis)):
        v = [sum(c*b[j] for c,b in zip(coeff,basis)) % p for j in range(len(selected))]
        good += diag_good(v,blocks,p)
    assert power >= len(basis)
    return p ** (power-len(basis)) * good


def auto_count(exps, p, blocks):
    e = sum(min(i,j) for i in exps for j in exps) - sum(b*b for b in blocks)
    return p**e * prod(prod(p**b-p**i for i in range(b)) for b in blocks)


def primitive_list(a=6,b=3):
    d=a-b
    out=[]
    for u in range(a+1): out.append((('P',u),1,0))
    for v in range(b+1): out.append((('Q',v),0,1))
    for v in range(b):
        for w in range(v+1,b+1):
            for t in range(1,d):
                out.append((('E',v,w+t,w),1,1))
    for v in range(b):
        for ws in combinations(range(v+1,b+1),2):
            for ts in combinations(range(1,d),2):
                out.append((('F',v,ws[0]+ts[0],ws[0],ws[1]+ts[1],ws[1]),2,1))
    assert a==6 and b==3
    out.append((('U',4,0,2,2,3),1,2))
    out.append((('Z',),2,2))
    return out


def all_labels(ps,r,s):
    def rec(i,rr,ss,acc):
        if i==len(ps):
            if rr==ss==0: yield tuple(acc)
            return
        _,h,l=ps[i]
        mx=min(rr//h if h else rr+ss,ss//l if l else rr+ss)
        for k in range(mx+1):
            yield from rec(i+1,rr-k*h,ss-k*l,acc+[i]*k)
    return list(rec(0,r,s,[]))


def generators(ps,label,r,s,p,a=6,b=3):
    n=r+s; hi=0; lo=r; gs=[]; hs=[]
    def add(terms,h):
        if h==0: return
        v=[0]*n
        for i,c in terms: v[i]=c
        gs.append(v); hs.append(h)
    for idx in label:
        typ,h,l=ps[idx]
        if typ[0]=='P':
            add([(hi,p**(a-typ[1]))],typ[1])
        elif typ[0]=='Q':
            add([(lo,p**(b-typ[1]))],typ[1])
        elif typ[0]=='E':
            _,v,u,w=typ
            add([(lo,p**(b-v))],v)
            add([(hi,p**(a-u)),(lo,p**(b-w))],u)
        elif typ[0]=='F':
            _,v,u,w,U,W=typ
            add([(lo,p**(b-v))],v)
            add([(hi,p**(a-u)),(lo,p**(b-w))],u)
            add([(hi+1,p**(a-U)),(lo,p**(b-W))],U)
        elif typ[0]=='U':
            _,u,v,w,V,W=typ
            add([(lo,p**(b-v))],v)
            add([(lo+1,p**(b-V))],V)
            add([(hi,p**(a-u)),(lo,p**(b-w)),(lo+1,p**(b-W))],u)
        elif typ[0]=='Z':
            add([(hi,p**2),(hi+1,-p),(lo,1)],5)
            add([(hi,p**3),(lo+1,p)],3)
            add([(lo,p**2),(lo+1,-p**2)],1)
        hi+=h;lo+=l
    assert hi==r and lo==r+s
    return gs,hs


def census(p,r,s):
    start=perf_counter(); a,b=6,3
    ps=primitive_list(a,b);ls=all_labels(ps,r,s)
    exps=[a]*r+[b]*s
    aut=auto_count(exps,p,[r,s])
    covered=Counter(); orbit_ranks=Counter()
    for j,label in enumerate(ls):
        gs,hs=generators(ps,label,r,s,p,a,b)
        stab=stabilizer(exps,gs,hs,p,[r,s])
        assert stab and aut%stab==0,(p,label,aut,stab)
        covered[sum(hs)]+=aut//stab
        orbit_ranks[sum(hs)]+=1
    actual=subgroup_rank_counts(exps,p)
    print(json.dumps({'p':p,'a':a,'b':b,'r':r,'s':s,'types':len(ps),'labels':len(ls),
       'covered':dict(sorted(covered.items())),'actual':dict(sorted(actual.items())),
       'orbit_rank_numbers':dict(sorted(orbit_ranks.items())),
       'total_subgroups':sum(actual.values()),
       'deficit':{h:actual[h]-covered[h] for h in actual if actual[h]!=covered[h]},
       'seconds':round(perf_counter()-start,3)},sort_keys=True),flush=True)


if __name__=='__main__':
    if len(sys.argv)>1: census(*map(int,sys.argv[1:]))
    else:
        census(2,2,1)
        census(2,1,2)
        census(2,2,2)
