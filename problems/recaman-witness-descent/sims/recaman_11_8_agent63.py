#!/usr/bin/env python3
"""Exact all-length 11/8 witness-descent certificate.

No third-party packages. A forbidden height profile is independently checked by
exhausting clipped paths; an integer potential is computed and checked on every
reachable finite-state transition. No bounded-walk-length inference.
"""
from collections import deque

CAP = 6
NUM, DEN = 11, 8
S = 2 * (CAP + 1)
PATTERNS = """
36393 363b3 37393 38393 39393 3a373 3b373 3b393 56373 56393 57373 57393 58373 77373 324455 326393 332633 332635 332637 332639 334453 334455 334655 334657 334673 334675 344533 344553 346373 354455 354533 354535 354553 364553 364555 364757 374553 374555 374757 394555 523633 523635 523637 525453 525455 525655 533633 533635 533637 533639 533833 535453 535455 535653 535655 535657 535659 535673 535675 535677 535855 535857 544553 545453 545533 545535 553633 554533 554535 555533 555535 565553 565555 565757 565759 567373 575553 575555 575757 585553 585555 585757 595553 733633 733635 733637 735657 745535 745553 747373 755533 755535 755553 765553 775757 933633 945553 955533 955535 3363747 3364737 3423633 3425453 3425655 3443363 3443525 3443545 3443565 3443567 3543363 3543383 3543523 3543525 3543545 3543565 3543567 3543585 3565533 3565535 3565753 3565755 3565775 3567553 3567575 3585533 3633633 3633635 3633637 3635655 3635657 3637475 3647373 3747553 3833633 5433633 5433635 5433637 5433833 5435455 5435655 5435657 5435675 5435855 5453363 5553363 5553523 5553525 5565533 5565535 5633633 5633635 5633637 5657533 5657553 5657757 5675535 5675757 5757553 5775755 7453363 7453525 7475535 7553363 7553525 7575533 7575535 7575755 7757553 35435435 35435633 53543563 55535435
""".split()


def possible_up(path, prefix, q, top):
    """Necessary condition for a witnessed upcrossing from interior q>=2."""
    t = len(path) - 1
    low = high = below = False
    r = q - 1
    for s in range(t - 1, -1, -1):
        a = path[s]
        low |= a == 0
        high |= a == top
        below |= a < r
        if a != r or not below:
            continue
        area = prefix[t] - prefix[s] - r * (t - s)
        if (area == -1 or (low and area >= -1)
                or (high and area <= -1) or (low and high)):
            return True
    return False


def projected_path_exists(profile):
    """Return whether the conservative clipped-path relaxation is feasible."""
    d = [x // 2 for x in profile]
    good = [x % 2 for x in profile]
    k = len(d)
    if not (good[0] and good[-1] and max(d) < CAP):
        raise ValueError("profile must have exact counts and good endpoints")
    up = [0] * k
    down = [0] * k
    path = [0]
    prefix = [0, 0]
    goal = sum(2 * x + 1 for x in d)
    nodes = 0

    def search(h):
        nonlocal nodes
        nodes += 1
        if len(path) == goal + 1:
            return h == k
        if h < k and up[h] < d[h] + 1:
            if h < 2 or not good[h] or possible_up(path, prefix, h, k):
                up[h] += 1
                path.append(h + 1)
                prefix.append(prefix[-1] + h + 1)
                ok = search(h + 1)
                prefix.pop()
                path.pop()
                up[h] -= 1
                if ok:
                    return True
        if h > 0 and down[h - 1] < d[h - 1]:
            down[h - 1] += 1
            path.append(h - 1)
            prefix.append(prefix[-1] + h - 1)
            ok = search(h - 1)
            prefix.pop()
            path.pop()
            down[h - 1] -= 1
            if ok:
                return True
        return False

    return search(0), nodes


def allowed(last, x):
    # a,b,c,d are at q-4,q-3,q-2,q-1.
    a, b, c, d = last
    da, db, dc, dd, de = (v // 2 for v in (a, b, c, d, x))
    ga, gb, gc, gd, ge = (v % 2 for v in (a, b, c, d, x))
    if ge and dc == 0:
        return False
    if ge and de >= 1 and dc == 1 and db == 0:
        return False
    if ge and dc == 1 and dd < min(3 * de, CAP):
        return False
    if ge and dd == 0 and dc < min(de + 1, CAP):
        return False
    if ge and de >= 1 and dc == 1 and gd and dd >= 1 and db == 1 and gc and da == 1:
        return False
    # E/G (Agent45), T/N and tight equality credit (Agent14).
    if ge and de >= 1 and dc == 1 and gd and db < 2:
        return False
    if ge and de >= 2 and dc == 1 and db == 1 and da == 0:
        return False
    if ge and de >= 2 and dc == 2 and dd <= 2 and (de != 2 or dd == 0 or db == 0):
        return False
    if ge and de >= 2 and da == db == dc == dd == 2 and gc and gd:
        return False
    if ge and de == 1 and dc == 1 and dd == 3 and gd:
        if db < 3 or (da < CAP and db < CAP and db + 2 * da < 7):
            return False
    return True


def weight(last, x):
    da, db, dc, dd = (v // 2 for v in last)
    d, g = divmod(x, 2)
    w = d + 1 if g else (d if dc else 0)
    if not g:
        if dc == 1 and db == 0:
            w = min(w, 1)
        if dd == 0 and dc < CAP:
            w = min(w, dc)
        if dc == db == 1 and da == 0:
            w = min(w, 2)
    # The discarded counts at q-1 pay for the uncapped B1 constraint.
    credit = max(0, 3 * d - CAP) if g and dc == 1 and dd == CAP else 0
    return DEN * w - NUM * d - (NUM - DEN) * credit


def automaton(patterns):
    """Aho-Corasick trie includes every length-four word as a prefix."""
    go = [[-1] * S]
    fail = [0]
    bad = [False]
    word = [()]

    def add(u, x):
        if go[u][x] < 0:
            go[u][x] = len(go)
            go.append([-1] * S)
            fail.append(0)
            bad.append(False)
            word.append(word[u] + (x,))
        return go[u][x]

    i = 0
    while i < len(go) and len(word[i]) < 4:
        for x in range(S):
            add(i, x)
        i += 1
    for p in patterns:
        u = 0
        for x in p:
            u = add(u, x)
        bad[u] = True
    queue = deque()
    for x in range(S):
        u = go[0][x]
        if u < 0:
            go[0][x] = 0
        else:
            queue.append(u)
    while queue:
        u = queue.popleft()
        f = fail[u]
        bad[u] |= bad[f]
        for x in range(S):
            v = go[u][x]
            if v < 0:
                go[u][x] = go[f][x]
            else:
                fail[v] = go[f][x]
                queue.append(v)
    return go, bad, word


def check_potential(patterns):
    go, bad, word = automaton(patterns)
    start = 0
    for _ in range(4):
        start = go[start][0]
    states = [start]
    index = {start: 0}
    edges = []
    for u in states:
        last = word[u][-4:]
        if len(last) != 4:
            raise AssertionError("lost last-four context")
        out = []
        for x in range(S):
            v = go[u][x]
            if bad[v] or not allowed(last, x):
                continue
            if v not in index:
                index[v] = len(states)
                states.append(v)
            out.append((index[v], weight(last, x)))
        edges.append(out)

    # Construct integer h; the final independent universal check is decisive.
    n = len(states)
    h = [0] * n
    queue = deque(range(n))
    queued = [True] * n
    updates = 0
    while queue:
        u = queue.popleft()
        queued[u] = False
        for v, w in edges[u]:
            if h[v] < h[u] + w:
                h[v] = h[u] + w
                updates += 1
                if updates > n * 100:
                    raise RuntimeError("potential construction did not converge")
                if not queued[v]:
                    queued[v] = True
                    queue.append(v)
    for u, out in enumerate(edges):
        for v, w in out:
            if h[v] < h[u] + w:
                raise AssertionError("violated potential inequality")
    # After sufficiently many zero symbols, every state returns to start.
    for u in states:
        v = u
        for _ in range(max(4, max(map(len, patterns)))):
            v = go[v][0]
        if v != start:
            raise AssertionError("padding did not reset the automaton")
    return n, sum(map(len, edges)), max(h), updates


def main():
    patterns = [tuple(int(x, 16) for x in p) for p in PATTERNS]
    if len(set(patterns)) != len(patterns):
        raise AssertionError("duplicate pattern")
    nodes = 0
    for p in patterns:
        feasible, n = projected_path_exists(p)
        nodes += n
        if feasible:
            raise AssertionError("not a forbidden profile: " + str(p))
    print("verified", len(patterns), "forbidden profiles;", nodes, "projection nodes")
    n, m, mx, upd = check_potential(patterns)
    print("verified", n, "states,", m, "edges; max h", mx, "; updates", upd)
    print("All checks passed: 8 W <= 11 D")


if __name__ == "__main__":
    main()
