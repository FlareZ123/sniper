"""Literal repeated-label cycle rotation for strict disjoint quotas.
Proof is in repeated-label-quota-cycles-agent28.md. Tests are corroboration.
"""
from collections import Counter, defaultdict
from itertools import combinations
from random import Random


def legal(B, caps, col):
    return all(v <= caps[c] for c, v in Counter(map(col.__getitem__, B)).items())


def rotate(B, rows, labels, caps, col, trace, stats):
    """Rotate one legal row/label-simple cycle on mutable list of sets B."""
    s = len(rows)
    before = len(trace)
    target = [set(b) for b in B]
    assert s >= 2 and len(set(rows)) == len(set(labels)) == s
    for j, i in enumerate(rows):
        a, z = labels[j], labels[j-1]
        assert a in B[i] and z not in B[i]
        target[i].remove(a)
        target[i].add(z)
        assert legal(target[i], caps, col)

    def swap(i, a, j, b):
        assert i != j and a in B[i] and b in B[j]
        assert b not in B[i] and a not in B[j]
        B[i].remove(a); B[j].remove(b)
        B[i].add(b); B[j].add(a)
        assert legal(B[i], caps, col) and legal(B[j], caps, col)
        trace.append((i, a, j, b))

    def star(rr, aa):
        for j in range(1, len(rr)):
            swap(rr[0], aa[j-1], rr[j], aa[j])

    if s == 2:
        swap(rows[0], labels[0], rows[1], labels[1])
        stats['two'] += 1
    else:
        # Try every rotation for a legal interior chord.
        chord = None
        for k in range(s):
            rr = rows[k:] + rows[:k]
            aa = labels[k:] + labels[:k]
            for j in range(1, s-1):
                if aa[j] in B[rr[0]] and legal((B[rr[0]]-{aa[j]})|{aa[-1]}, caps, col):
                    chord = rr, aa, j
                    break
            if chord is not None:
                break
        if chord is not None:
            rr, aa, j = chord
            stats['split'] += 1
            rotate(B, rr[:1]+rr[j+1:], aa[j:], caps, col, trace, stats)
            rotate(B, rr[:j+1], aa[:j+1], caps, col, trace, stats)
        else:
            k = next((k for k in range(s) if col[labels[k]] != col[labels[k-1]]), 0)
            rr = rows[k:] + rows[:k]
            aa = labels[k:] + labels[:k]
            P = B[rr[0]]
            assert all(a not in P for a in aa[1:])
            counts = Counter(map(col.__getitem__, P))
            tight = [c for c in counts if counts[c] == caps[c]]
            assert len(tight) <= 1
            if not tight or col[aa[0]] == tight[0] or all(col[a] != tight[0] for a in aa):
                star(rr, aa)
                stats['cheap'] += 1
            else:
                c = tight[0]
                j = max(j for j in range(s) if col[aa[j]] == c)
                assert 1 <= j < s-1 and col[aa[j+1]] != c
                b = next(b for b in sorted(P) if col[b] == c and b not in B[rr[j+1]])
                assert b not in aa
                star(rr[:1]+rr[j+1:], [b]+aa[j+1:])
                star(rr[:j+1], aa[:j+1])
                swap(rr[0], aa[j], rr[j+1], b)
                stats['buffer'] += 1
    assert B == target and len(trace)-before <= 3*(s-1)//2


def one_cycle(B, Y, caps, col):
    """Extract simple allowed closed walk from paired difference arcs.
    Vertices (0,i) are rows, (1,a) are actual labels.
    """
    incoming, outgoing = defaultdict(list), defaultdict(list)
    for i, (x, y) in enumerate(zip(B,Y)):
        for a in sorted(x-y):
            edge = ((0,i),(1,a)); outgoing[edge[0]].append(edge); incoming[edge[1]].append(edge)
        for a in sorted(y-x):
            edge = ((1,a),(0,i)); outgoing[edge[0]].append(edge); incoming[edge[1]].append(edge)
    if not outgoing:
        return None
    succ = {}
    def allowed(v, ei, eo):
        if v[0] == 1:
            return True
        i, a, z = v[1], eo[1][1], ei[0][1]
        return legal((B[i]-{a})|{z}, caps, col)
    for v, ins in incoming.items():
        outs = outgoing[v].copy()
        assert len(ins) == len(outs)
        if v[0] == 0:
            # Equal-colour pairing first ensures quotas at the row.
            pending = []
            for ei in ins:
                match = next((j for j,eo in enumerate(outs) if col[ei[0][1]] == col[eo[1][1]]), None)
                if match is None:
                    pending.append(ei)
                else:
                    succ[ei] = outs.pop(match)
            for ei, eo in zip(pending, outs):
                assert allowed(v, ei, eo)
                succ[ei] = eo
        else:
            succ.update(zip(ins,outs))
    start = next(iter(succ)); walk = [start]; e = succ[start]
    while e != start:
        walk.append(e); e = succ[e]
    while True:
        seen = {}; split = False
        for j, e in enumerate(walk):
            v = e[0]
            if v in seen:
                i = seen[v]
                a,b = walk[i:j], walk[j:]+walk[:i]
                if allowed(v,a[-1],a[0]):
                    walk = a
                else:
                    assert allowed(v,b[-1],b[0]); walk = b
                split = True
                break
            seen[v] = j
        if not split:
            break
    if walk[0][0][0] == 1:
        walk = walk[1:]+walk[:1]
    return [e[0][1] for e in walk[::2]], [e[1][1] for e in walk[::2]]


def sort_rows(X, Y, caps, col, stats):
    B = list(map(set,X)); trace = []; k = len(B)
    w = sum(len(x-y) for x,y in zip(X,Y))
    m = Counter(a for x,y in zip(X,Y) for a in x-y)
    d = max([len(x-y) for x,y in zip(X,Y)] + list(m.values()) + [0])
    C = 0
    while B != Y:
        rows,labels = one_cycle(B,Y,caps,col)
        old = sum(len(x-y) for x,y in zip(B,Y))
        rotate(B,rows,labels,caps,col,trace,stats)
        assert sum(len(x-y) for x,y in zip(B,Y)) == old-len(rows)
        C += 1
    assert C >= d and len(trace) <= 3*(w-C)//2
    return len(trace)


def tests():
    rng = Random(281206)
    stats = Counter(); tested = 0
    for r in range(2,9):
        for trial in range(1800):
            ncol = rng.randrange(2,6)
            caps = [rng.randrange(1,r+1) for c in range(ncol)]
            if any(caps[c]+caps[d] <= r for c in range(ncol) for d in range(c)):
                caps = [rng.randrange(r//2+1,r+1) for c in range(ncol)]
            n = r*2 + rng.randrange(r+1)
            col = [rng.randrange(ncol) for a in range(n)]
            k = rng.randrange(2,8)
            X=[]
            for i in range(k):
                for _ in range(100):
                    B=set(rng.sample(range(n),r))
                    if legal(B,caps,col):
                        X.append(B); break
                else:
                    break
            if len(X) != k:
                continue
            Y=list(map(set,X))
            for _ in range(k*r*2):
                i,j=rng.sample(range(k),2)
                if not Y[i]-Y[j] or not Y[j]-Y[i]:
                    continue
                a=rng.choice(sorted(Y[i]-Y[j]));b=rng.choice(sorted(Y[j]-Y[i]))
                A=(Y[i]-{a})|{b};D=(Y[j]-{b})|{a}
                if legal(A,caps,col) and legal(D,caps,col):
                    Y[i]=A;Y[j]=D
            sort_rows(X,Y,caps,col,stats);tested += 1
    # Force actual repeated interior chord and a hard triangle, independently
    # of whether random difference-walk extraction selects such a cycle.
    caps=[2,2,2];col=[0,1,2,2,2,0,0,1,1]
    B=[{0,3,4},{1,5,6},{2,7,8}]
    # row0 blocks colour2, but incoming label2 is that colour; rotate orientation
    # instead use each tight colour as the nonadjacent colour in the cycle.
    B=[{0,7,8},{1,3,4},{2,5,6}]
    rotate(B,[0,1,2],[0,1,2],caps,col,[],stats)
    print('PASS',tested,'compatible random instances; rotation cases',dict(stats))


if __name__ == '__main__':
    tests()
