"""Finite pair-order encodings -> exact weighted permutation counts.

A word letter represents one point (or an inflated block of positive length).
Two fixed deterministic finite automata read the alphabet with optional A/B
marks, accepting exactly when A precedes B in position/value order.

No numerical approximations or external dependencies.  Run this file to replay
independent enumeration checks.  Code takes a finite language DFA and two order
DFAs.  It also supports noncanonical word families, in which case each word is
counted separately (only the theorem's permutation application requires a
canonical bijection).
"""
from collections import defaultdict
from itertools import product, permutations
from random import Random


class DFA:
    def __init__(self, letters, start, step, accept):
        """Compile a finite reachable state graph from explicit transitions."""
        states = [start]
        idx = {start: 0}
        T = {}
        for s in states:
            for a in letters:
                t = step(s, a)
                if t not in idx:
                    idx[t] = len(states)
                    states.append(t)
                T[(idx[s], a)] = idx[t]
        self.q = len(states)
        self.start = 0
        self.F = tuple(bool(accept(s)) for s in states)
        self.T = T


class PairOrder:
    def __init__(self, alphabet, dfa):
        self.q = dfa.q
        self.start = dfa.start
        self.F = dfa.F
        self.T = {a: tuple(tuple(dfa.T[(q, (a, mark))]
                                for q in range(self.q))
                           for mark in range(3)) for a in alphabet}

    def prefix_empty(self):
        return self.start, (0,) * self.q

    def suffix_empty(self):
        return tuple(range(self.q)), (0,) * self.q

    def append_prefix(self, prefix, a, ell):
        s, P = prefix
        t, A, _ = self.T[a]
        out = [0] * self.q
        for q, x in enumerate(P):
            out[t[q]] += x
        out[A[s]] += ell
        return t[s], tuple(out)

    def prepend_suffix(self, suffix, a, ell):
        U, S = suffix
        t, A, _ = self.T[a]
        return (tuple(U[t[q]] for q in range(self.q)),
                tuple(S[t[q]] + ell * self.F[U[A[q]]]
                      for q in range(self.q)))

    def coordinate(self, prefix, suffix_after, a):
        s, P = prefix
        U, S = suffix_after
        B = self.T[a][2]
        return sum(x * self.F[U[B[q]]] for q, x in enumerate(P)) + S[B[s]]


def evaluate(N, alphabet, lang, orders, weight, *, max_length=1,
             compare=None, derivative=False):
    """Return exact sum over accepted annotated words of total length N.

    weight(i,j,ell,a) is a ring element attached to a block in half-open
    row and value intervals starting at i,j (zero based).  max_length=1
    yields ordinary cell weights.  A compare function can return -1,0,1
    for the block's word compared with the target at those rows; then
    return the three comparison sums in order (<,=,>).  The reverse pass
    gives the derivatives of the total (or the < component when compare
    is given) with respect to each edge-weight variable (i,j,ell,a).

    For a proper total-order encoding coordinates are valid on accepting
    words.  Reject geometrically invalid edges early; they could not be
    on an accepting path.  Nonaccepting words need not define orders.
    """
    if N < 0:
        raise ValueError('negative size')
    max_length = min(N, max_length)
    empty_suf = tuple(o.suffix_empty() for o in orders)
    empty_pre = tuple(o.prefix_empty() for o in orders)
    # Exact suffix sets, grouped by the summary before a letter.  This
    # avoids a cross-product of old and new summaries in the forward DP.
    suffix = [{empty_suf}]
    transitions = [{}]
    for u in range(1, N + 1):
        by = defaultdict(list)
        for ell in range(1, min(max_length, u) + 1):
            for nxt in suffix[u - ell]:
                for a in alphabet:
                    cur = tuple(o.prepend_suffix(s, a, ell)
                                for o, s in zip(orders, nxt))
                    by[cur].append((a, ell, nxt))
        suffix.append(set(by))
        transitions.append(dict(by))
    # State: language DFA, two prefix summaries, two suffix summaries,
    # first mismatch (N means equality so far), mismatch sign.
    current = {(lang.start, empty_pre, suf, N, 0): 1 for suf in suffix[N]}
    forward = [defaultdict(int) for _ in range(N + 1)] if derivative else None
    if derivative:
        forward[N].update(current)
    else:
        # For unit lengths this is a rolling DP.  Variable-length edges
        # may jump over layers, so retain all not-yet-consumed layers.
        layers = {N: current}

    def edges(u, state):
        q, pre, suf, earliest, sign = state
        for a, ell, nxt in transitions[u].get(suf, ()):
            xy = tuple(o.coordinate(p, z, a)
                       for o, p, z in zip(orders, pre, nxt))
            i, j = xy
            if not (0 <= i <= N - ell and 0 <= j <= N - ell):
                continue
            q1 = lang.T[(q, a)]
            pre1 = tuple(o.append_prefix(p, a, ell) for o, p in zip(orders, pre))
            e1, s1 = earliest, sign
            if compare is not None and i < earliest:
                c = compare(i, j, ell, a)
                if c:
                    e1, s1 = i, c
            yield u - ell, (q1, pre1, nxt, e1, s1), (i, j, ell, a)

    for u in range(N, 0, -1):
        layer = forward[u] if derivative else layers.pop(u, {})
        for state, f in layer.items():
            for v, target, key in edges(u, state):
                out = forward[v] if derivative else layers.setdefault(v, defaultdict(int))
                out[target] += f * weight(*key)
    final = forward[0] if derivative else layers.get(0, {})
    totals = [0, 0, 0]
    for (q, pre, suf, e, s), f in final.items():
        if lang.F[q] and suf == empty_suf:
            totals[s + 1] += f
    result = tuple(totals) if compare is not None else sum(totals)
    if not derivative:
        return result
    # Exact derivative, including weights equal to zero.  Forward tables
    # retain all reachable states, regardless of their numerical value.
    back = [{} for _ in range(N + 1)]
    back[0] = {state: 1 for state in final
               if lang.F[state[0]] and state[2] == empty_suf
               and (compare is None or state[-1] == -1)}
    grad = defaultdict(int)
    for u in range(1, N + 1):
        for state, f in forward[u].items():
            g = 0
            for v, target, key in edges(u, state):
                b = back[v].get(target, 0)
                g += weight(*key) * b
                grad[key] += f * b
            back[u][state] = g
    return result, dict(grad)


def order_dfa(alphabet, key, *, flip_last=False):
    """Example order: sort points by letter key, ties by word index;
    optionally reverse the entire order iff the last letter is 'b'.

    The latter tests dependence on unmarked suffixes beyond either mark.
    """
    def step(state, marked):
        markstate, last = state
        a, mark = marked
        if mark == 0:
            return markstate, a if flip_last else None
        if markstate[0] == 0:
            ms = (1, mark, a)
        elif markstate[0] == 1 and markstate[1] != mark:
            _, first, x = markstate
            first_before_second = key(x) <= key(a)
            before = first_before_second if first == 1 else not first_before_second
            ms = (2, before)
        else:
            ms = (3,)
        return ms, a if flip_last else None

    def accept(state):
        ms, last = state
        return ms[0] == 2 and (ms[1] ^ (flip_last and last == 'b'))

    return PairOrder(alphabet, DFA(tuple(product(alphabet, range(3))),
                                    ((0,), None), step, accept))


def one_descent_language(alphabet):
    # In value order a denotes the first ascending run.  The identity is
    # encoded by all a's; nonidentity encodings contain b followed by a.
    def step(q, a):
        seen_b, descent = q
        return seen_b or a == 'b', descent or (seen_b and a == 'a')
    return DFA(alphabet, (False, False), step, lambda q: not q[0] or q[1])


def brute_blocks(word, lengths, keys, flips=(False, False)):
    n = len(word)
    coords = []
    for key, flip in zip(keys, flips):
        perm = sorted(range(n), key=lambda t: (key(word[t]), t), reverse=flip)
        pos = [0] * n
        k = 0
        for i in perm:
            pos[i] = k
            k += lengths[i]
        coords.append(pos)
    return tuple((coords[0][i], coords[1][i], lengths[i], word[i]) for i in range(n))


def compositions(n, k):
    if k == 0:
        if n == 0:
            yield ()
    elif k == 1:
        if n > 0:
            yield (n,)
    else:
        for a in range(1, n - k + 2):
            for tail in compositions(n - a, k - 1):
                yield (a,) + tail


def brute_eval(block_lists, weight, compare=None):
    total = [0, 0, 0]
    grad = defaultdict(int)
    for blocks in block_lists:
        sg = 0
        if compare is not None:
            for b in sorted(blocks):
                sg = compare(*b)
                if sg:
                    break
        ws = [weight(*b) for b in blocks]
        x = 1
        for w in ws:
            x *= w
        total[sg+1] += x
        if compare is None or sg == -1:
            for j, b in enumerate(blocks):
                x = 1
                for i, w in enumerate(ws):
                    if i != j:
                        x *= w
                grad[b] += x
    return (tuple(total) if compare is not None else sum(total)), dict(grad)


def check_grad(g, h):
    assert all(g.get(k, 0) == h.get(k, 0) for k in g.keys() | h.keys())


def run_tests():
    rng = Random(19640625)
    A = ('a', 'b')
    key1 = lambda a: a
    key2 = lambda a: 0
    orders = (order_dfa(A, key1), order_dfa(A, key2))
    L = one_descent_language(A)
    count_cases = grad_cases = rank_cases = block_cases = offset_cases = 0
    for n in range(8):
        words = [w for w in product(A, repeat=n)
                 if 'b' not in w or any(x == 'b' and y == 'a' for i, x in enumerate(w) for y in w[i+1:])]
        lists = [brute_blocks(w, (1,) * n, (key1, key2)) for w in words]
        perms = sorted(tuple(b[1] for b in sorted(bs)) for bs in lists)
        direct = [p for p in permutations(range(n)) if sum(x>y for x,y in zip(p,p[1:])) <= 1]
        assert perms == direct
        assert evaluate(n, A, L, orders, lambda *b: 1) == len(direct)
        count_cases += 1
        for rep in range(4):
            W = [[rng.randrange(-2, 4) for j in range(n)] for i in range(n)]
            wt = lambda i, j, ell, a: W[i][j]
            v, g = evaluate(n, A, L, orders, wt, derivative=True)
            w, h = brute_eval(lists, wt)
            assert v == w
            check_grad(g, h)
            grad_cases += 1
            target = list(range(n)); rng.shuffle(target)
            cp = lambda i, j, ell, a: (j > target[i]) - (j < target[i])
            v, g = evaluate(n, A, L, orders, wt, compare=cp, derivative=True)
            w, h = brute_eval(lists, wt, cp)
            assert v == w
            check_grad(g,h)
            rank_cases += 1
        if n <= 5:
            W0 = [[rng.randrange(4) for j in range(n)] for i in range(n)]
            expanded = []
            for p in direct:
                mass = 1
                for i,j in enumerate(p): mass *= W0[i][j]
                expanded.extend([p]*mass)
            for idx in sorted(set([0, len(expanded)//2, len(expanded)-1])):
                if not 0 <= idx < len(expanded): continue
                W = [row[:] for row in W0]
                r = idx; p = []
                for i in range(n):
                    wt = lambda x,y,ell,a: W[x][y]
                    _, g = evaluate(n,A,L,orders,wt,derivative=True)
                    for j in range(n):
                        mass = W[i][j] * sum(g.get((i,j,1,a),0) for a in A)
                        if r < mass:
                            p.append(j)
                            W[i] = [v if k==j else 0 for k,v in enumerate(W[i])]
                            break
                        r -= mass
                    else: raise AssertionError('no completion')
                assert tuple(p) == expanded[idx]
                offset_cases += 1
    # Suffix-sensitive and variable-block encodings.  All words accepted
    # (not required to be injective for this arithmetic identity test).
    L2 = DFA(A,0,lambda q,a:0,lambda q:True)
    O2 = (order_dfa(A,key1,flip_last=True), order_dfa(A,key2))
    for N in range(6):
        lists=[]
        for k in range(N+1):
            for w in product(A,repeat=k):
                for lengths in compositions(N,k):
                    lists.append(brute_blocks(w,lengths,(key1,key2),(bool(w and w[-1]=='b'),False)))
        for rep in range(3):
            table={(i,j,l,a):rng.randrange(-2,4)
                   for l in range(1,N+1) for i in range(N-l+1)
                   for j in range(N-l+1) for a in A}
            wt=lambda *b:table[b]
            target=list(range(N)); rng.shuffle(target)
            def cp(i,j,l,a):
                x=tuple(range(j,j+l)); y=tuple(target[i:i+l])
                return (x>y)-(x<y)
            for c in (None,cp):
                v,g=evaluate(N,A,L2,O2,wt,max_length=N,compare=c,derivative=True)
                w,h=brute_eval(lists,wt,c)
                assert v==w
                check_grad(g,h)
                block_cases+=1
    print('PASS:',count_cases,'direct count cases,',grad_cases,'signed gradient cases,',
          rank_cases,'signed rank triple/gradient cases,',block_cases,
          'variable block/suffix-sensitive cases,',offset_cases,'weighted unrank offsets')

if __name__ == '__main__':
    run_tests()
