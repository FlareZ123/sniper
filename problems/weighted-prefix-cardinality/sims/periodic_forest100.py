"""Exact diagnostics for periodic dyadic forest attachment (Agent 100).
Synthetic profiles are complete prefix-code profiles, not a census of UD codes.
All computations use integers or dyadic Fractions.
"""
from collections import Counter
from fractions import Fraction as F
from random import Random


def mass(c):
    return sum(v * (1 << j) for j, v in c.items())


def low(c, r):
    return sum(v * (1 << j) for j, v in c.items() if j < r)


def expand(c):
    d = Counter(c)
    for j, v in c.items():
        d[j+1] += v
    return +d


def greedy(c, w):
    d = expand(c)
    for j in sorted(d, reverse=True):
        z = min(d[j], w >> j)
        d[j] -= z
        w -= z << j
    assert w == 0
    return +d


def block(C, e):
    """Fractional protected spine forest; return integer scaling and stocks."""
    M = len(C)-1
    assert C[M] == C[0] << e
    c = Counter({0: F(C[0])})
    states = [c]
    for h in range(1, M+1):
        j = max(0, e-M+h)
        d = expand(c)
        d[j] -= C[0]
        rem = C[h] - (C[0] << j)
        assert rem >= 0
        c = Counter({j: F(C[0])})
        for i in sorted(d, reverse=True):
            v = min(d[i], F(rem, 1 << i))
            c[i] += v
            rem -= v * (1 << i)
        assert rem == 0
        states.append(+c)
    assert states[-1] == {e: C[0]}
    D = max(v.denominator.bit_length()-1 for c in states for v in c.values())
    for c in states:
        assert all((v * (1 << D)).denominator == 1 for v in c.values())
    return D, states


def canonical(r):
    h = (r+1).bit_length()-2
    c = Counter({j:1 for j in range(h+1)})
    ex = r - ((1 << (h+1))-1)
    for j in range(h+1):
        c[j] += (ex >> j) & 1
    assert mass(c) == r
    return c


def synthetic(rng, M, N):
    # Prefix-complement of two pure spines and several distinct mixed spines.
    words = [('0', '0'*M), ('1','1'*M)]
    for i in range(rng.randrange(1, 7)):
        head = '01' + format(i,'03b') + '1'
        e = rng.randrange(1,M)
        cyc = list('1'*e + '0'*(M-e))
        rng.shuffle(cyc)
        words.append((head,''.join(cyc)))
    paths = [(head + cyc*((N+M)//M), cyc.count('1')) for head,cyc in words]
    slopes = sorted({e for _,e in paths})
    stock = [{s:Counter() for s in slopes} for _ in range(N+1)]
    for k in range(N+1):
        d = {w[:k]: e for w,e in paths}
        for w,e in d.items():
            stock[k][e][w.count('1')] += 1
    R = [{e:mass(d[e]) for e in slopes} for d in stock]
    return slopes,R


def trial(rng,M,N):
    slopes,R = synthetic(rng,M,N)
    # Full profile greedy, checking exact cumulative identity.
    A = [Counter({0:1})]
    carry_checks = 0
    for k in range(1,N+1):
        w = 3*sum(R[k-1].values())-sum(R[k].values())
        assert w % 2 == 0 and w >= 0
        c = greedy(A[-1],w)
        assert mass(c) == sum(R[k].values())
        H = max(c)
        assert c[0] == 1 and set(c) == set(range(H+1))
        for r in range(1,k+2):
            E = low(A[-1],r)+2*low(A[-1],r-1)
            rr = mass(c)
            assert low(c,r) == min(rr, E-(E-rr)%(1<<r))
            carry_checks += 1
        A.append(c)
    # Periodic component blocks. Choose a start phase at a joint valley.
    # At anchor >= max distinct head length, ratios repeat.
    anchor = 2*M+6
    templates = {}
    for e in slopes[1:]:
        # Finite check of record and future minimum, sufficient by periodicity.
        for j in range(anchor+M,anchor+2*M):
            if (all(R[j][e]*(1<<i) <= R[i][e]*(1<<j)
                    for i in range(j-M,j+1)) and
                all(R[j][e] <= R[j+h][e] for h in range(M+1))):
                break
        else:
            raise AssertionError('no phase')
        C = [R[j+h][e] for h in range(M+1)]
        D,S = block(C,e)
        templates[e] = j,D,S
    # Find exact attachment at some sufficiently late phase.
    found = None
    for k in range(anchor+2*M,N+1):
        B = canonical(R[k][0])
        okay = True
        for e,(j,D,S) in templates.items():
            t,h = divmod(k-j,M)
            off = e*t-D
            if off < 0:
                okay=False; break
            for i,v in S[h].items():
                B[off+i] += int(v*(1<<D))
        if not okay:
            continue
        assert mass(B) == mass(A[k])
        if all(low(A[k],r) >= low(B,r) for r in range(1,k+2)):
            found=k;break
    assert found is not None, (M,N,slopes)
    return carry_checks, found

if __name__ == '__main__':
    rng=Random(100)
    checks=0; attach=[]
    for M in (2,3,4,5,6,8):
        for _ in range(12):
            c,k=trial(rng,M,160)
            checks+=c;attach.append(k)
    print(f'PASS: {len(attach)} periodic multi-slope profiles; {checks} exact greedy carry identities; attachment depths {min(attach)}..{max(attach)}')
