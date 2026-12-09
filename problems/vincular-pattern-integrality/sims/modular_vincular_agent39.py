#!/usr/bin/env python3
"""Exact diagnostics for the modular quartic transfer (not a proof premise)."""
from collections import Counter, deque
from itertools import product
from math import factorial
from random import Random

RNG = Random(391605)
ARCS = [(0, 1, 0, 0), (1, 2, 0, 1), (2, 3, 0, 2), (3, 0, 0, 3),
        (0, 4, 1, 0), (4, 5, 1, 1), (5, 6, 1, 2), (6, 0, 1, 3)]
PATH = {}
for u in range(7):
    seen = {u: ()}
    todo = deque([u])
    while todo:
        v = todo.popleft()
        for a, b, side, i in ARCS:
            if a == v and b not in seen:
                seen[b] = seen[v] + ((side, i),)
                todo.append(b)
    for v, path in seen.items():
        PATH[u, v] = path


def ell(m):
    k = 1
    while factorial(k) < m:
        k += 1
    return k


def ranktype(w):
    rank = {v: i for i, v in enumerate(sorted(w))}
    return tuple(rank[v] for v in w)


def lehmer(w):
    return sum(sum(y < x for y in w[i+1:]) * factorial(len(w)-1-i)
               for i, x in enumerate(w))


def unrank(k, r):
    vals, out = list(range(k)), []
    for t in range(k-1, -1, -1):
        i, r = divmod(r, factorial(t))
        out.append(vals.pop(i))
    return out


def knum(i, j, a, b, m):
    if i//2 != j//2:
        return 0
    u, v = i % 2, j % 2
    if (u, v) in ((0, 0), (1, 1)):
        return (b-a) % m
    if (u, v) == (1, 0):
        return (a-b) % m
    holonomy = 1 if i < 2 else -1
    return (a-b-holonomy) % m


def core(x, y, m):
    return sum(knum(i, j, a, b, m) for i, a in enumerate(x)
               for j, b in enumerate(y))


def cat(x, anchors):
    return sum(a < x for a in anchors)


def eligible(w, m):
    k = ell(m)
    B = max(7, k)
    return len(w) >= B+1 and all(w[i] < w[i+1] for i in range(5)) \
        and w[B-1] < w[0] and w[-1] < w[0]


def event(w, s, m):
    k = ell(m)
    anchors = w[:6]
    u, v = cat(w[s+k-1], anchors), cat(w[s+k], anchors)
    return PATH[u, v], lehmer(w[s:s+k]) % m


def span_num(w, m):
    if not eligible(w, m):
        return 0
    k = ell(m)
    B = max(7, k)
    counts = [[Counter() for _ in range(4)] for _ in range(2)]
    for source in range(B-1, len(w)-1):
        path, label = event(w, source-k+1, m)
        for side, i in path:
            counts[side][i][label] += 1
    for side in range(2):
        assert len({sum(c.values()) for c in counts[side]}) == 1
    return sum(ca*cb*knum(i, j, a, b, m)
               for i, C in enumerate(counts[0]) for a, ca in C.items()
               for j, D in enumerate(counts[1]) for b, cb in D.items())


def configurations(m):
    k, B = ell(m), max(7, ell(m))
    out = []
    for q in range(B+1, B+2*k+4):
        fixed = set(range(B)) | {q-1}
        for s in range(max(0, B-k), q-k):
            for t in range(max(0, B-k), q-k):
                if fixed | set(range(s,s+k+1)) | set(range(t,t+k+1)) != set(range(q)):
                    continue
                flags = set(range(B-1)) | set(range(s,s+k)) | set(range(t,t+k))
                lengths, prev = [], 0
                for i in range(q-1):
                    if i not in flags:
                        lengths.append(i+1-prev)
                        prev = i+1
                lengths.append(q-prev)
                assert len(lengths) <= 4
                out.append((tuple(lengths), s, t))
    return out


def compositions(n, k):
    if k == 0:
        if n == 0:
            yield ()
    elif k == 1:
        yield (n,)
    else:
        for a in range(n+1):
            for tail in compositions(n-a,k-1):
                yield (a,)+tail


def literal_span_num(w, m, conf):
    if not eligible(w, m):
        return 0
    ans = 0
    for shape, s, t in conf:
        n = len(w)-sum(shape)
        if n < 0:
            continue
        for gaps in compositions(n, len(shape)-1):
            z, pos = [], 0
            for i, k in enumerate(shape):
                z.extend(w[pos:pos+k])
                pos += k+(gaps[i] if i < len(gaps) else 0)
            if not eligible(z,m):
                continue
            P,a = event(z,s,m)
            Q,b = event(z,t,m)
            ans += sum(knum(i,j,a,b,m) for side,i in P if side==0
                       for side2,j in Q if side2==1)
    return ans


def realize(cats, marks, m):
    """Integer ranks in disjoint categories; permute only adjacent rank blocks."""
    counters = [0]*7
    step = len(cats)+20
    vals = []
    for c in cats:
        counters[c] += 1
        vals.append(c*step+counters[c])
    k = ell(m)
    for end, label in marks:
        start = end-k
        old = vals[start:end]
        assert old == sorted(old) and len({cats[i] for i in range(start,end)})==1
        vals[start:end] = [old[z] for z in unrank(k,label)]
    return vals, [i*step for i in range(1,7)]


def fixture(x, y, m, N, L=1, R=1):
    cats, marks = [0]*(N+max(0,ell(m)-7)), []
    left_start = len(cats)
    for labels, classes, count in ((x,(0,1,2,3),L),(y,(0,4,5,6),R)):
        for _ in range(count):
            for c, label in zip(classes,labels):
                cats += [c]*N
                marks.append((len(cats),label))
    right_start = left_start+4*N*L
    end = len(cats)
    cats += [0]*N
    vals, anchors = realize(cats,marks,m)
    return anchors+vals, (6+left_start,6+right_start,6+end)


def random_word(m):
    n=RNG.randrange(max(7,ell(m))+1,28)
    B=max(7,ell(m))
    cats=[0]+[RNG.randrange(7) for _ in range(n-7-1)]+[0]
    # First six are anchors, so exactly n-6 ordinary letters.
    assert len(cats)==n-6
    cats[B-7]=0
    vals, anchors=realize(cats,[],m)
    # Shuffle ranks separately within each category.
    for c in range(7):
        idx=[i for i,z in enumerate(cats) if z==c]
        v=[vals[i] for i in idx]
        RNG.shuffle(v)
        for i,z in zip(idx,v):vals[i]=z
    w=anchors+vals
    if RNG.randrange(5)==0:
        w[0],w[1]=w[1],w[0]
    return w


def per_run_counts(labels,m,N,d,side):
    classes=(0,1,2,3) if side==0 else (0,4,5,6)
    cats,marks=[],[]
    for c,label in zip(classes*2,labels*2):
        cats += [c]*N
        marks.append((len(cats),label))
    vals,_=realize(cats,marks,m)
    return [Counter((tuple(cats[s:s+d]),ranktype(vals[s:s+d]))
                    for s in range(i*N,(i+1)*N)) for i in range(4)]


def main():
    nc=nspan=nfix=ndelete=nwindow=0
    for m in (2,3,4):
        for a in product(range(m),repeat=8):
            z=core(a[:4],a[4:],m)
            assert z>=0 and z%m==0
            nc+=1
    for m in (2,3,4,5,6,7,11,24,25,120,121):
        conf=configurations(m)
        assert max(sum(s) for s,_,_ in conf)==max(7,ell(m))+2*ell(m)+3
        assert max(len(s) for s,_,_ in conf)==4
        for _ in range(32):
            w=random_word(m)
            z=span_num(w,m)
            assert z%m==0 and z==literal_span_num(w,m,conf),(m,w,z)
            nspan+=1
        for _ in range(18):
            x,y=[RNG.randrange(m) for _ in range(4)],[RNG.randrange(m) for _ in range(4)]
            N=ell(m)+8
            L,R=RNG.randrange(3),RNG.randrange(3)
            w,(a,b,c)=fixture(x,y,m,N,L,R)
            assert span_num(w,m)==L*R*core(x,y,m)
            assert core(x,y,m)%m==0
            nfix+=1
            assert ranktype(w[:a]+w[b:])==ranktype(fixture(x,y,m,N,0,R)[0])
            assert ranktype(w[:b]+w[c:])==ranktype(fixture(x,y,m,N,L,0)[0])
            ndelete+=2
            for side in (0,1):
                labels=x if side==0 else y
                for d in (1,ell(m),ell(m)+3):
                    z=per_run_counts(labels,m,N,d,side)
                    for i in range(4):
                        other=[RNG.randrange(m) for _ in range(4)]
                        other[i]=labels[i]
                        assert z[i]==per_run_counts(other,m,N,d,side)[i]
                        nwindow+=1
    print(f'PASS {nc} exhaustive modular kernels; {nspan} literal spans; {nfix} repeated fixtures; {ndelete} deletions; {nwindow} local-window independence checks')

if __name__=='__main__':
    main()
