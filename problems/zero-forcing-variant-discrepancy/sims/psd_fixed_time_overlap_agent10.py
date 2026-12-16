"""Finite diagnostics for the fixed-fast-time overlap and error theorem.

Uses the exact synchronous PSD implementation from the one-round overlap checker.
Run from this directory: python3 psd_fixed_time_overlap_agent10.py
"""
from itertools import combinations
from psd_overlap_capacity_agent10 import graph, components, run, trim


def F(m, t):
    q, r = divmod(m, t)
    return (q+1)**(t-r) * (q+2)**r


def pivots(H, t):
    H = list(H)
    if not H:
        return []
    assert t >= 1
    f = (len(H)+t-1)//t
    first, rest = H[:f], H[f:]
    child = pivots(rest, t-1)
    ans = child[:]
    for h in first:
        ans.extend([h, *child])
    assert len(ans) == F(len(H), t)-1
    return ans


def add(a, attachments, cycle=False):
    vs = []
    for H in attachments:
        v = len(a)
        a[v] = set()
        vs.append(v)
        for s in [H] if isinstance(H, int) else H:
            a[s].add(v)
            a[v].add(s)
    for u, v in zip(vs, vs[1:]):
        a[u].add(v)
        a[v].add(u)
    if cycle:
        a[vs[0]].add(vs[-1])
        a[vs[-1]].add(vs[0])
    return vs


def low(k, t):
    p = k - 2
    S = set(range(k))
    z, w = p, p+1
    a = graph(k, list(combinations(range(p), 2)) + [(z, w)])
    T, prefix = set(), []
    h = add(a, [0])
    T.add(h[0])
    prefix.append((set(h), 0))
    for i in range(p-1):
        P = add(a, [i, *pivots(range(i), t), i+1])
        T.add(P[0])
        prefix.append((set(P), i+1))
    Q = add(a, [p-1, *pivots(range(1, p-1), t), [0, z, w]])
    T.add(Q[0])
    add(a, [0, *pivots(range(2, p), t), [1, z, w]])
    Q = add(a, [[0, z, w], 1, *pivots(range(3, p), t), [2, z, w]], True)
    T.add(Q[0])
    for i in range(2, p-1):
        add(a, [i, *pivots(range(i+2, p), t), [i+1, z, w]])
    add(a, [p-1, z])
    add(a, [w])
    assert len(a) == 3*p+6+2*sum(F(m,t) for m in range(p-1))+F(p-2,t)
    return a, S, T, prefix


def high(k, t):
    S = set(range(k))
    s = k-1
    a = graph(k, list(combinations(range(k), 2)))
    P = add(a, [0, *pivots(range(1, k-1), t), s])
    add(a, [list(S)])
    return a, S, (S-{s}) | {P[0]}


def gated_high(k, t):
    assert k >= 4 and t >= 2
    q = k-2
    S = set(range(k))
    w, s = q, q+1
    # Core edges among the shared blue roots are immaterial to both
    # schedules. The proof chooses their actual support by Gram completion.
    a = graph(k, list(combinations(range(k-1), 2)) + [(w,s)])
    v = add(a, [[w,s]])[0]
    Q0 = add(a, [1, *pivots(range(2,q), t-1), [0,s]])
    a[v].add(Q0[-1])
    a[Q0[-1]].add(v)
    for i in range(1,q):
        Q = add(a, [i-1, *pivots(range(i+1,q), t-1), [i,s]])
        a[v].add(Q[-1])
        a[Q[-1]].add(v)
    Q = add(a, [q-1])
    a[v].add(Q[0])
    a[Q[0]].add(v)
    return a, S, (S-{s}) | {Q0[0]}


def equal(k, t):
    a = graph(k+t, list(combinations(range(k+1), 2)) + [(i, i+1) for i in range(k, k+t-1)])
    S = set(range(k))
    return a, S, S


def verify(a, S, T, k, c, t, n):
    assert len(a) == n and len(S) == len(T) == k and len(S&T) == c
    assert len(list(components(a, a))) == 1
    fast = run(a, S)
    slow = run(a, T)
    assert fast is not None and len(fast) <= t
    assert slow is not None and len(slow) == n-k and all(len(r) == 1 for r in slow)
    return len(fast)


def interpolation():
    # The inequalities in the proof, raised to t+1, are purely integral.
    checked = 0
    for t in range(2, 8):
        for k in range(1, 21):
            for l in range(1, 2*k+1):
                for r in range(1, 2*k+2):
                    # min(A,B) with B^t = l^t k^(t(t-1)) r.
                    At = k**(t*t)
                    Bt = l**t*k**(t*(t-1))*r
                    RHS = k**(t*t)*l**t*r
                    assert min(At, Bt)**(t+1) <= RHS**t
                    assert min(k**t, r*l**t)**(t+1) <= RHS
                    checked += 2
    return checked


def main():
    counts = [0, 0, 0, 0]
    for t in range(1, 5):
        for k in range(5, 12 if t<=2 else 9):
            a, S, T, P = low(k, t)
            for c in range(k-1):
                b, U = trim(a, T, P, c)
                n = len(a)-c-sum(F(m,t) for m in range(max(0,c-1)))
                verify(b, S, U, k, c, t, n)
                counts[0] += 1
        if t>=2:
            for k in range(4, 16):
                a,S,T = gated_high(k,t)
                q=k-2
                n=k+q+2+F(q-2,t-1)+sum(F(m,t-1) for m in range(q-1))
                verify(a,S,T,k,k-1,t,n)
                counts[3] += 1
        for k in range(2, 14):
            a, S, T = high(k,t)
            verify(a,S,T,k,k-1,t,k+F(k-2,t)+2)
            counts[1] += 1
            a,S,T = equal(k,t)
            assert verify(a,S,T,k,k,t,k+t) == t
            counts[2] += 1
    print('PASS: low-overlap, path high-overlap, identical-seed, gated high-overlap schedules:', counts)
    print('PASS: integral interpolation checks:', interpolation())


if __name__ == '__main__':
    main()
