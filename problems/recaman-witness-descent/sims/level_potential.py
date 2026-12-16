"""Exact finite certificate for W <= 7D/4; no enumeration of walks."""
A = [(d, w) for d in range(3) for w in range(d + 2)]
Z = (0, 0)


def valid(s, e):
    a, b, c, d, e = (*s, e)
    if e[1] > 0 and c[0] == 0:
        return False
    if e[1] >= 2 and c[0] == 1 and b[0] == 0:
        return False
    if (e[1] >= 2 and c[0] == 1 and d[1] >= 2 and b[0] == 1
            and c[1] == c[0] + 1 and a[0] == 1):
        return False
    return True


def main():
    states = [(Z,) * 4]
    ids = {states[0]: 0}
    edges = []
    for s in states:
        for e in A:
            if valid(s, e):
                t = s[1:] + (e,)
                if t not in ids:
                    ids[t] = len(states)
                    states.append(t)
                edges.append((ids[s], ids[t], 4 * e[1] - 7 * e[0]))
    h = [0] * len(states)
    for sweep in range(1, len(states) + 1):
        changed = False
        for i, j, wt in edges:
            if h[j] < h[i] + wt:
                h[j] = h[i] + wt
                changed = True
        if not changed:
            break
    else:
        raise AssertionError('Potential construction failed')
    assert len(states) == 4707 and len(edges) == 35352
    assert all(h[j] >= h[i] + wt for i, j, wt in edges)
    print(f'{len(states)} states, {len(edges)} edges, {sweep} sweeps, max potential {max(h)}; verified')


if __name__ == '__main__':
    main()
