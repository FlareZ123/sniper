#!/usr/bin/env python3
"""Exact rational PBW/PSD criterion and optional finite shuffle witness search.

Input: JSON object mapping words over single-character alphabet to rational
coefficients (integer or rational string). The empty word must have zero
coefficient. The criterion is mathematical, conditional on the general theorem
in shuffle-positive-classification-agent48.md; every returned finite negative
shuffle-square certificate can also be checked without that theorem.
"""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
import argparse
import json


def clean(a):
    return {w: Q(c) for w, c in a.items() if c}


def add(a, b, scale=Q(1)):
    out = dict(a)
    for w, c in b.items():
        out[w] = out.get(w, Q(0)) + scale*c
        if not out[w]:
            del out[w]
    return out


def mul(a, b):
    out = {}
    for u, c in a.items():
        for v, d in b.items():
            w = u+v
            out[w] = out.get(w, Q(0)) + c*d
    return clean(out)


@lru_cache(None)
def lyndon(w):
    return bool(w) and all(w < w[i:] for i in range(1, len(w)))


@lru_cache(None)
def lie(w):
    """Standard Lyndon bracket (lexicographically least word w, coefficient 1)."""
    assert lyndon(w)
    if len(w) == 1:
        return {w: Q(1)}
    i = next(i for i in range(1, len(w)) if lyndon(w[i:]))
    u, v = w[:i], w[i:]
    assert lyndon(u)
    x, y = lie(u), lie(v)
    return add(mul(x, y), mul(y, x), Q(-1))


@lru_cache(None)
def factor(w):
    """Chen-Fox-Lyndon factorization via Duval's linear-time algorithm."""
    n, i, out = len(w), 0, []
    while i < n:
        j, k = i+1, i
        while j < n and w[k] <= w[j]:
            k = i if w[k] < w[j] else k+1
            j += 1
        while i <= k:
            out.append(w[i:i+j-k])
            i += j-k
    assert ''.join(out) == w
    assert all(lyndon(v) for v in out)
    assert all(a >= b for a,b in zip(out,out[1:]))
    return tuple(out)


@lru_cache(None)
def ordered_product(fs):
    z = {'': Q(1)}
    for w in fs:
        z = mul(z, lie(w))
    return z


def pbw(a):
    """Exact triangular ordered-PBW expansion. No floating point."""
    a = clean(a)
    out = {}
    while a:
        w = min(a, key=lambda x: (len(x), x))
        fs = factor(w)
        z = ordered_product(fs)
        assert min(z) == w and z[w] == 1
        c = a[w]
        out[fs] = c
        a = add(a, z, -c)
        assert w not in a
    return out


def dot(x,y):
    return sum((a*b for a,b in zip(x,y)), Q(0))


def quad(g,x):
    return sum((x[i]*dot(g[i],x) for i in range(len(x))), Q(0))


def psd_witness(g):
    """Return rational x with x^T g x < 0, or None iff symmetric g is PSD.

    Induction: negative diagonal, zero diagonal/nonzero off-diagonal, or
    positive pivot and Schur complement. All comparisons are exact.
    """
    n = len(g)
    if n == 0:
        return None
    assert all(len(row) == n for row in g)
    assert all(g[i][j] == g[j][i] for i in range(n) for j in range(n))
    for i in range(n):
        if g[i][i] < 0:
            return [Q(k == i) for k in range(n)]
    for i in range(n):
        if not g[i][i]:
            for j in range(n):
                if g[i][j]:
                    x = [Q(0)]*n
                    x[i], x[j] = Q(1), -g[i][j]/(1+abs(g[j][j]))
                    assert quad(g,x) < 0
                    return x
    pivot = next((i for i in range(n) if g[i][i] > 0), None)
    if pivot is None:
        assert all(not c for row in g for c in row)
        return None
    ids = [i for i in range(n) if i != pivot]
    a = g[pivot][pivot]
    h = [[g[i][j]-g[i][pivot]*g[pivot][j]/a for j in ids] for i in ids]
    y = psd_witness(h)
    if y is None:
        return None
    x = [Q(0)]*n
    for i,v in zip(ids,y):
        x[i]=v
    x[pivot] = -sum((g[pivot][j]*x[j] for j in ids),Q(0))/a
    assert quad(g,x)==quad(h,y)<0
    return x


def classify(a):
    assert not a.get('',0), 'A must have zero constant coefficient'
    p = pbw(a)
    r = max(map(len,p),default=0)
    if r>2:
        return {'admissible':False,'pbw_degree':r,'obstruction':'higher PBW degree',
                'top_terms':[[list(fs),str(c)] for fs,c in p.items() if len(fs)==r]}
    bs = sorted({w for fs in p if len(fs)==2 for w in fs})
    g = [[Q(0) for _ in bs] for _ in bs]
    idx = {w:i for i,w in enumerate(bs)}
    for fs,c in p.items():
        if len(fs)==2:
            i,j = map(idx.__getitem__,fs)
            if i==j:
                g[i][i]+=c
            else:
                g[i][j]+=c/2
                g[j][i]+=c/2
    x = psd_witness(g)
    ans = {'admissible':x is None,'pbw_degree':r,'quadratic_basis':bs,
           'quadratic_matrix':[[str(c) for c in row] for row in g]}
    if x is not None:
        ans.update(obstruction='negative PBW quadratic form',
                   dual_vector=[str(c) for c in x],dual_value=str(quad(g,x)))
    return ans


@lru_cache(None)
def shuffles(u,v):
    """Dictionary of interleaving multiplicities."""
    if not u:
        return {v:1}
    if not v:
        return {u:1}
    out=Counter()
    for w,c in shuffles(u[1:],v).items():
        out[u[0]+w]+=c
    for w,c in shuffles(u,v[1:]).items():
        out[v[0]+w]+=c
    return dict(out)


def exp_coefficient(a):
    """Return exact coefficient oracle for exp_concat A; augmentation zero."""
    a=clean(a)
    assert '' not in a
    @lru_cache(None)
    def ak(w,k):
        if k==0:
            return Q(not w)
        if k>len(w):
            return Q(0)
        return sum((c*ak(w[len(u):],k-1) for u,c in a.items() if w.startswith(u)),Q(0))
    @lru_cache(None)
    def f(w):
        fact, ans=1,Q(not w)
        for k in range(1,len(w)+1):
            fact*=k
            ans+=ak(w,k)/fact
        return ans
    return f


def witness(a,alphabet,n):
    ws=[''.join(w) for k in range(n+1) for w in product(alphabet,repeat=k)]
    f=exp_coefficient(a)
    g=[[Q(0) for _ in ws] for _ in ws]
    for i,u in enumerate(ws):
        for j in range(i+1):
            v=ws[j]
            g[i][j]=g[j][i]=sum((c*f(w) for w,c in shuffles(u,v).items()),Q(0))
    x=psd_witness(g)
    if x is None:
        return None
    return {'degree':n,'shuffle_polynomial':{w:str(c) for w,c in zip(ws,x) if c},
            'expected_square':str(quad(g,x))}


def verify_certificate(a,cert):
    f=exp_coefficient(a)
    p={w:Q(c) for w,c in cert['shuffle_polynomial'].items()}
    value=sum((c*d*m*f(w) for u,c in p.items() for v,d in p.items()
               for w,m in shuffles(u,v).items()),Q(0))
    assert value==Q(cert['expected_square'])<0
    return value


def self_test():
    import random
    random.seed(48)
    # Full binary words through length 7: factor and triangular expansion.
    for n in range(8):
        for w in map(''.join,product('xy',repeat=n)):
            fs=factor(w)
            assert min(ordered_product(fs))==w
    for _ in range(100):
        a={''.join(random.choices('xy',k=random.randrange(1,7))):Q(random.randrange(-4,5),3)
           for j in range(10)}
        p=pbw(a)
        reconstructed={}
        for fs,c in p.items():
            reconstructed=add(reconstructed,ordered_product(fs),c)
        assert reconstructed==clean(a)
    h=lie('xy')
    # PSD mixed weights, non-PSD pure/indefinite cross, and cubic.
    u=add({'x':Q(1)},h,Q(2))
    positive=add({'y':Q(3)},mul(u,u),Q(1,2))
    negative=add({},mul(h,h),Q(-1))
    indefinite=add(mul({'x':Q(1)},h),mul(h,{'x':Q(1)}))
    cubic={'xxx':Q(1)}
    assert classify(positive)['admissible']
    for a in [negative,indefinite,cubic]:
        assert not classify(a)['admissible']
        for n in range(1,5):
            c=witness(a,'xy',n)
            if c is not None:
                verify_certificate(a,c)
                print(c)
                break
        else:
            raise AssertionError('missing expected small witness')
    print('self-test passed: 255 binary words, 100 exact random PBW roundtrips, 4 classifications, 3 finite certificates')


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--A',help='JSON file mapping word to rational coefficient')
    ap.add_argument('--alphabet',default='xy')
    ap.add_argument('--witness-degree',type=int,default=0,
                    help='search all Gram degrees up to this limit')
    ap.add_argument('--self-test',action='store_true')
    args=ap.parse_args()
    if args.self_test:
        self_test()
        return
    if not args.A:
        ap.error('provide --A or --self-test')
    with open(args.A) as fh:
        a={w:Q(c) for w,c in json.load(fh).items()}
    assert len(set(args.alphabet))==len(args.alphabet) and all(set(w)<=set(args.alphabet) for w in a)
    result=classify(a)
    if not result['admissible'] and args.witness_degree:
        for n in range(args.witness_degree+1):
            c=witness(a,args.alphabet,n)
            if c is not None:
                verify_certificate(a,c)
                result['finite_certificate']=c
                break
    print(json.dumps(result,indent=2))

if __name__=='__main__':
    main()
