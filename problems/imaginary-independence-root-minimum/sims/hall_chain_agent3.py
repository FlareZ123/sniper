#!/usr/bin/env python3
"""Exact all-order (forced count, top count, missing edges) Hall-star spectrum.
Only the Python standard library is needed. See the accompanying proof.
"""
from collections import defaultdict
from itertools import product
import argparse


def shapes(v):
    """b bottom leaves, s spine vertices, t top leaves, l isolates.
    The all-isolate shape has s=0. Nontrivial fans have >=2 leaves.
    """
    yield 0, 0, 0, v
    for s in range(1, v+1):
        for b in range(v-s+1):
            if b == 1:
                continue
            for t in range(v-s-b+1):
                if t == 1 or b+s+t < 2:
                    continue
                yield b, s, t, v-b-s-t


def forced_positions(shape, f):
    b, s, t, l = shape
    if f == 0:
        yield None
    else:
        if b:
            yield 0              # a bottom leaf
        elif s:
            yield b              # first spine element
        if l:
            yield b+s+t          # an isolate


def top_count(shape, force):
    b, s, t, l = shape
    if s == 0:
        return 2**(l-(force is not None))
    if force is None:
        return 2**l*(2**b+2**t+s-1)
    if force >= b+s+t:
        return 2**(l-1)*(2**b+2**t+s-1)
    if b:
        return 2**l*(2**(b-1)+2**t+s-1)
    return 2**l*(2**t+s-1)


def cross_cap(shape, w):
    b, s, t, l = shape
    if s == 0:
        return 0
    spine = w[b:b+s]
    value = sum(w[:b])+sum(w[b+s:b+s+t])
    value += sum(max(a, c) for a, c in zip(spine, spine[1:]))
    # Positive length-two shortcut gains are exactly local maxima. Adjacent
    # middle vertices overlap a cover edge; earliest-first is optimal.
    i = 1
    while i+1 < s:
        if spine[i] >= max(spine[i-1], spine[i+1]):
            value += 1
            i += 2
        else:
            i += 1
    return value


def interval(r, q, f, k, shape, force):
    m = q-f
    b,s,t,l=shape
    v=b+s+t+l
    free = [i for i in range(v) if i != force]
    assert len(free)==k
    h = b+t+s-1 if s else 0
    low = 2*f+m+(m-k+1 if m>k else 0)+h
    high = -1
    for j in free or [None]:
        w=[1]*v
        if force is not None:
            w[force]=f
        if j is not None:
            w[j]=m-k+1
        value = f*(r-m)+sum(w[i]**2 for i in free)+cross_cap(shape,w)
        high=max(high,value)
    assert low<=high
    return low,high


def merge(intervals):
    res=[]
    for lo,hi in sorted(intervals):
        if res and lo<=res[-1][1]+1:
            res[-1]=(res[-1][0],max(hi,res[-1][1]))
        else:
            res.append((lo,hi))
    return res


def spectrum(r,q):
    assert r>q>=0
    out=defaultdict(list)
    for f in range(q+1):
        m=q-f
        for k in (range(1,m+1) if m else [0]):
            v=k+(f>0)
            for shape in shapes(v):
                for force in forced_positions(shape,f):
                    T=top_count(shape,force)
                    out[f,T].append(interval(r,q,f,k,shape,force))
    return {key:merge(vals) for key,vals in out.items()}


def direct(r,q):
    """Independent literal cover census; fixed matching on first q columns."""
    off=[(i,j) for i in range(q) for j in range(r) if i!=j]
    masks=1<<len(off)
    found=defaultdict(set)
    for bits in range(masks):
        rows=[1<<i for i in range(q)]
        for h,(i,j) in enumerate(off):
            if bits>>h&1: rows[i]|=1<<j
        allowed=[]
        bad=False
        for S in range(1<<q):
            if any(S>>i&1 and row&~S for i,row in enumerate(rows)):
                continue
            allowed.append(S)
            crosses=[(i,row&S) for i,row in enumerate(rows) if not(S>>i&1) and row&S]
            # Two nonempty rows and two distinct columns imply a 2-matching.
            if len(crosses)>=2:
                cols=0
                for _,row in crosses: cols|=row
                if cols.bit_count()>=2:
                    bad=True
                    break
        if bad: continue
        union=0
        for S in allowed: union|=S
        f=q-union.bit_count()
        found[f,len(allowed)].add(sum(x.bit_count() for x in rows))
    return found


def tests():
    for q in range(1,5):
        r=q+1
        actual=direct(r,q)
        expected={key:{M for lo,hi in vals for M in range(lo,hi+1)}
                  for key,vals in spectrum(r,q).items()}
        assert expected==actual,(r,q,set(expected)^set(actual),[(k,expected[k],actual[k]) for k in expected.keys()&actual.keys() if expected[k]!=actual[k]])
        print('exact',r,q,'patterns',2**(q*(r-1)),'keys',len(actual),'triples',sum(map(len,actual.values())))
    caps=spectrum(13,8)
    old={3:75,4:74,5:60,8:58,9:47,16:44,17:36,32:34,33:27,64:26,65:20}
    for T,v in old.items():
        assert max(hi for (f,t),xs in caps.items() if t>=T for _,hi in xs)==v
    print('q=8 threshold caps: all 11 published values match')
    print('q=8 keys',len(caps),'triples',sum(hi-lo+1 for xs in caps.values() for lo,hi in xs))
    for (f,t),xs in sorted(caps.items()):
        print(f,t,','.join(f'{lo}-{hi}' for lo,hi in xs))


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--r',type=int);ap.add_argument('--q',type=int);a=ap.parse_args()
    if a.r is None: tests()
    else:
        for (f,t),xs in sorted(spectrum(a.r,a.q).items()):
            print(f,t,','.join(f'{lo}-{hi}' for lo,hi in xs))
