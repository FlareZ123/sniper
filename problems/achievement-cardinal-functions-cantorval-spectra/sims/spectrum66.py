#!/usr/bin/env python3
"""Exact bounded-spectrum classifier for rational multigeometric inputs.

Uses the finite transformation monoid theorem in the companion note.
The algorithm terminates in principle (at most 2*q**q monoid states),
not necessarily in a practical amount of memory for large input weights.
No finite-depth truncation of the infinite representation problem.
"""
from collections import Counter, deque
from fractions import Fraction
from math import lcm
import argparse
import json


def valuation2(a):
    assert isinstance(a, int) and a > 0
    return (a & -a).bit_length() - 1


def subsums(block):
    ds = [0]
    for a in block:
        ds += [d+a for d in ds]
    return ds


def normalize(block, prefix=()):
    """Clear denominators and strip powers of b from each block weight.
    Return normalized integer block, finite integer prefix, scaling factor.
    Caller must supply the critical ratio. Raise ValueError if not a tile.
    """
    block = tuple(map(Fraction, block))
    prefix = tuple(map(Fraction, prefix))
    if not block or any(a <= 0 for a in block+prefix):
        raise ValueError('positive weights and nonempty block required')
    scale = lcm(*(a.denominator for a in block+prefix))
    a = tuple(int(x*scale) for x in block)
    p = [int(x*scale) for x in prefix]
    m = len(a); b = 2**m
    if len({valuation2(x)%m for x in a}) != m:
        raise ValueError('not a positive-measure critical tile: repeated valuation residue')
    c = []
    for x in a:
        while x % b == 0:
            x //= b
            p.append(x)
        c.append(x)
    # Each division strips exactly one initial stream term; the appended
    # weights are x/b, x/b^2, ... in integer units.
    return tuple(c), tuple(p), scale


def topology(block):
    """For a positive-measure critical tile, finite union vs Cantorval.
    Finite positive prefix terms do not change this dichotomy.
    """
    a = tuple(map(Fraction, block))
    b = 2**len(a); low = min(a); c = []
    for x in a:
        while x >= b*low:
            x /= b
        c.append(x)
    c.sort(reverse=True)
    C = sum(c)/(b-1)
    gaps = tuple(j for j,x in enumerate(c) if x > sum(c[j+1:])+C)
    return ('Cantorval' if gaps else 'finite-union'), tuple(c), gaps


def carry_maps(block):
    b = 2**len(block); ds = subsums(block); q = sum(block)//(b-1)+1
    by_residue = {d%b:d for d in ds}
    assert len(ds) == len(by_residue) == b
    maps = []
    for c in range(b):
        row = []
        for t in range(q):
            p, r = divmod(t-c+by_residue[(c-t)%b], b)
            assert r == 0 and 0 <= p < q
            row.append(p)
        maps.append(tuple(row))
    return tuple(maps)


def compose(f,g):
    return tuple(f[t] for t in g)


def monoid(maps, cap=None):
    # Two flags: all-max word versus a word containing a nonmax digit.
    # The latter is eligible as a nonempty canonical period.
    q = len(maps[0]); I = tuple(range(q)); b = len(maps)
    witness = {(I, False): ()}; queue = deque(witness)
    while queue:
        F, flag = queue.popleft()
        for c,P in enumerate(maps):
            k = (compose(F,P), flag or c != b-1)
            if k not in witness:
                witness[k] = witness[F,flag]+(c,); queue.append(k)
                if cap is not None and len(witness)>cap:
                    raise OverflowError('monoid cap exceeded; no classification made')
    return witness


def exact_vectors(block, cap=None):
    maps = carry_maps(block); q = len(maps[0]); M = monoid(maps,cap)
    starts = {}
    for (E,flag),word in M.items():
        if flag and compose(E,E) == E:
            v = tuple(int(s in E) for s in range(q))
            starts.setdefault(v,((),word))
    # Prefix composition pushes forward count vectors, preserving distinct
    # paths even if their initial states coincide.
    vectors = starts.copy(); queue = deque(starts)
    while queue:
        v = queue.popleft(); w,cycle = vectors[v]
        for c,P in enumerate(maps):
            out = [0]*q
            for t,n in enumerate(v):
                out[P[t]] += n
            out = tuple(out)
            if out not in vectors:
                vectors[out] = ((c,)+w,cycle); queue.append(out)
                if cap is not None and len(vectors)>cap:
                    raise OverflowError('vector cap exceeded; no classification made')
    return vectors, len(M)


def range_from_vectors(vectors, prefix=()):
    coeff = Counter({0:1})
    for a in prefix:
        out = coeff.copy()
        for j,k in coeff.items():
            out[j+a] += k
        coeff = out
    result = {}
    for v,(w,cycle) in vectors.items():
        z = Counter()
        for shift,k in coeff.items():
            for i,n in enumerate(v):
                if n:
                    z[shift+i] += k*n
        for s,n in z.items():
            result.setdefault(n,(s,w,cycle))
    return result


def exact_value(s,w,v,b):
    assert v and any(c != b-1 for c in v)
    prefix = sum(Fraction(c,b**(i+1)) for i,c in enumerate(w))
    cycle = sum(c*b**(len(v)-i-1) for i,c in enumerate(v))
    return s+prefix+Fraction(cycle,b**len(w)*(b**len(v)-1))


def classify(block, prefix=(), ratio=None, cap=None):
    block = tuple(map(Fraction, block)); prefix = tuple(map(Fraction,prefix))
    if not block or any(a <= 0 for a in block+prefix):
        raise ValueError('positive weights and nonempty block required')
    b = 2**len(block)
    if ratio is not None and Fraction(ratio) != Fraction(1,b):
        return {'status':'not both bounded-spectrum and positive-measure'}
    try:
        c,p,scale = normalize(block,prefix)
    except ValueError:
        return {'status':'not positive-measure at critical ratio'}
    top,sorted_block,gaps = topology(c)
    vectors,mstates = exact_vectors(c,cap)
    result = range_from_vectors(vectors,p)
    witnesses = {str(n): str(exact_value(s,w,v,b)/scale)
                 for n,(s,w,v) in sorted(result.items())}
    return {'status':'exact', 'base':b, 'scale':scale,
            'normalized_block':c,'integer_prefix':p,
            'topology':top,'gap_positions':gaps,
            'ordered_tail_block':[str(x) for x in sorted_block],
            'monoid_flag_states':mstates,'count_vectors':len(vectors),
            'spectrum':sorted(result),'witnesses':witnesses}


def selftest():
    cases = [((2,3),(),[1,2],'Cantorval'),
             ((3,4,10),(),[1,2,3],'Cantorval'),
             ((6,7,28),(),[1,2,3,4,5],'Cantorval'),
             ((1,2),(),[1,2],'finite-union'),
             ((1,8),(),[1,2],'finite-union'),
             ((2,3),(Fraction(3,4),),[1,2,3,4],'Cantorval'),
             ((2,3),(Fraction(11,12),Fraction(11,12)),list(range(1,7)),'Cantorval')]
    for a,p,r,t in cases:
        got = classify(a,p)
        assert got['spectrum'] == r and got['topology'] == t, (a,p,got)
        print(json.dumps(got))
    assert classify([1,3])['status'] != 'exact'
    assert classify([2,3],ratio='1/5')['status'] != 'exact'


if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('block', nargs='*', help='positive rational weights, e.g. 3 4 10')
    parser.add_argument('--prefix',nargs='*',default=[])
    parser.add_argument('--ratio')
    parser.add_argument('--cap',type=int)
    args=parser.parse_args()
    if not args.block:
        selftest()
    else:
        print(json.dumps(classify(args.block,args.prefix,args.ratio,args.cap),indent=2))
