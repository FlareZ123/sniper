#!/usr/bin/env python3
"""Exact small-dimensional checker for nonnegative fixed-normal facet offsets.

Each field is a list of (normal, bound, slope) rational triples.  For t>=0
its inequalities are normal*x <= bound+t*slope.  The certificate routine
uses all extreme rays of the nonnegative dependence cone.  No numerical LP.
Only for compact nonempty polytopes supplied by the caller.  Complexity is
exponential in a missing-singleton's neighbor degree and in dimension.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product


def positive_null_vector(normals):
    """Unique positive kernel vector, if this support has nullity one."""
    k = len(normals)
    m = [[F(n[r]) for n in normals] for r in range(len(normals[0]))]
    pivot = []
    rank = 0
    for col in range(k):
        q = next((q for q in range(rank, len(m)) if m[q][col]), None)
        if q is None:
            continue
        m[rank], m[q] = m[q], m[rank]
        v = m[rank][col]
        m[rank] = [x/v for x in m[rank]]
        for q in range(len(m)):
            if q != rank and m[q][col]:
                v = m[q][col]
                m[q] = [x-v*y for x,y in zip(m[q],m[rank])]
        pivot.append(col)
        rank += 1
    if rank != k-1:
        return None
    free = next(i for i in range(k) if i not in pivot)
    z = [F(0)]*k
    z[free] = F(1)
    for r,col in enumerate(pivot):
        z[col] = -m[r][free]
    return tuple(z) if all(x>0 for x in z) else None


@lru_cache(maxsize=16384)
def circuits(normals):
    """Extreme rays of {y>=0 : sum y_i normal_i = 0}, sparse form."""
    d = len(normals[0])
    out = []
    for k in range(1, min(d+1, len(normals))+1):
        for I in combinations(range(len(normals)), k):
            v = positive_null_vector(tuple(normals[i] for i in I))
            if v is not None:
                out.append(tuple(zip(I,v)))
    return tuple(out)


def threshold(rows):
    """Find exact certificate at zero and throughout 0<t<T.

    Return None for unbounded T, positive Fraction for finite T.
    Rows are (normal, bound, slope, is_strict), with <= or <.
    Raise if either original or positive-small-t infeasibility is unproved.
    """
    old = False
    best = F(0)
    unbounded = False
    for ray in circuits(tuple(r[0] for r in rows)):
        c = sum(w*rows[i][1] for i,w in ray)
        s = sum(w*rows[i][2] for i,w in ray)
        strict = any(rows[i][3] for i,w in ray)
        if c<0 or (c==0 and strict):
            old = True
        if c<0:
            if s<=0:
                unbounded = True
            else:
                best = max(best, -c/s)
        elif c==0 and (s<0 or (s==0 and strict)):
            unbounded = True
    if not old or (not unbounded and best==0):
        raise ValueError('no certified offset interval for system')
    return None if unbounded else best


def dot(a,x):
    return sum(u*v for u,v in zip(a,x))


def weak(fields, labels):
    return [(n,b,s,False) for i in labels for n,b,s in fields[i]]


def violated(facet):
    n,b,s = facet
    return tuple(-x for x in n),-b,-s,True


def verify(fields, words, witnesses, target, p):
    """Certify exact code preservation on an explicit positive interval.

    The nonempty bounded original fields are an input assumption; test data
    are boxes or cut boxes.  Word strings use distinct one-character names.
    """
    names = sorted(fields)
    C = set(map(frozenset, words))
    assert frozenset() in C and max(map(len,C))<=3
    assert all(any(i in w for w in C) for i in names)
    assert all(s>=0 for ff in fields.values() for _,_,s in ff)
    faces = {frozenset(s) for w in C for k in range(len(w)+1)
             for s in combinations(w,k)}
    limit = F(1)
    counts = dict(nonfaces=0, singleton_systems=0, pair_systems=0,
                  witness_exclusions=0, seeded_facets=0)

    def check(rows, kind):
        nonlocal limit
        t = threshold(rows)
        if t is not None:
            limit = min(limit,t)
        counts[kind] += 1

    # Old exact words have explicit witnesses; keep each excluded field out.
    assert set(map(frozenset,witnesses))==C
    for w,x in witnesses.items():
        for i in names:
            if i in w:
                assert all(dot(n,x)<=b for n,b,s in fields[i])
            else:
                gaps = [(dot(n,x)-b,s) for n,b,s in fields[i] if dot(n,x)>b]
                assert gaps, (w,i,x)
                if not any(s==0 for _,s in gaps):
                    limit=min(limit,max(g/s for g,s in gaps))
                counts['witness_exclusions']+=1

    # All nonfaces of size <=4 stay empty, which excludes all larger faces.
    for k in range(1,min(4,len(names))+1):
        for sig in combinations(names,k):
            if frozenset(sig) not in faces:
                check(weak(fields,sig),'nonfaces')
    # Missing singleton cover: select one strict violation per neighbor.
    M = {i for i in names if frozenset([i]) not in C}
    for i in sorted(M):
        N = [j for j in names if j!=i and frozenset([i,j]) in faces]
        assert N
        for selected in product(*(fields[j] for j in N)):
            check(weak(fields,[i])+[violated(f) for f in selected],
                  'singleton_systems')
    # Every missing pair face has one third, by connectedness; verify it.
    holes = {}
    for i,j in combinations(names,2):
        pair=frozenset([i,j])
        if pair not in faces or pair in C:
            continue
        thirds = [next(iter(w-pair)) for w in C if len(w)==3 and pair<=w]
        assert len(thirds)==1
        k = thirds[0]
        holes[i+j]=k
        for f in fields[k]:
            check(weak(fields,[i,j])+[violated(f)],'pair_systems')
    a,b = target
    assert ''.join(sorted(target)) in holes
    k=holes[''.join(sorted(target))]
    assert frozenset(i for i in names if all(dot(n,p)<=r for n,r,s in fields[i])) == frozenset([a,b,k])
    seeds = set()
    if a in M and frozenset([a,k]) in C: seeds.add(b)
    if b in M and frozenset([b,k]) in C: seeds.add(a)
    for i in seeds:
        for n,r,s in fields[i]:
            if dot(n,p)==r:
                assert s>0
                counts['seeded_facets']+=1
    assert limit>0
    return limit,counts,holes,M,seeds


def box(l,r,b,t):
    return [((1,0),F(r),F(1)),((-1,0),F(-l),F(1)),
            ((0,1),F(t),F(1)),((0,-1),F(-b),F(1))]


def run():
    boxes={
        'a':(-10,0,-15,10), 'b':(0,20,0,20), 'c':(-5,30,-15,-10),
        'd':(20,40,-20,0), 'e':(10,50,0,0), 'f':(40,60,0,20),
        'h':(2,35,-18,-5),'k':(-20,2,-20,20)}
    W={'':(-21,-21),'k':(-20,-20),'ak':(-10,-15),'ack':(-5,-15),
       'abk':(0,0),'bk':(0,15),'ck':(1,-15),'hk':(2,-18),
       'chk':(2,-15),'h':(6,-18),'ch':(6,-15),'b':(6,0),'be':(10,0),
       'd':(20,-20),'dh':(20,-18),'cdh':(20,-15),'bde':(20,0),
       'de':(25,0),'def':(40,0),'f':(40,5),'ef':(45,0)}
    for cut in (False,True):
        fields={i:box(*r) for i,r in boxes.items()}
        if cut:
            fields['b'].append(((-1,1),F(15),F(2)))
        t,N,holes,M,seeds=verify(fields,W,W,'ab',(0,5))
        assert M==set('ace') and seeds=={'b'}
        assert {ij:k for ij,k in holes.items() if not set(ij)&M}=={'bd':'e','df':'e'}
        print('cut' if cut else 'boxes', 'PASS', len(W),'words',
              '0<t<'+str(t),N,'holes',holes)


if __name__=='__main__':
    run()
