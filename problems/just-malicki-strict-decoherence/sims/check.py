#!/usr/bin/env python3
"""Replay the loopless strictly biquadratic decoherence construction.
Pure Python; packed integer lanes test many paired trajectories simultaneously.
"""
import argparse
import random
from collections import Counter


def tree_widths(leaves):
    assert leaves >= 2
    d = (leaves - 1).bit_length()
    return [(leaves + (1 << k) - 1) >> k for k in range(d, -1, -1)]


def build(n, leaves, sp, sm):
    assert n >= 2 and leaves >= 2 and sp >= 5 and sm >= 5
    names, rules = [], {}
    def node(name):
        assert name not in names
        names.append(name)
        return name
    def rule(v, op, x, y):
        assert v not in rules and x != y and v not in (x, y)
        rules[v] = (op, x, y)
    a = [node(f'a{i}') for i in range(n)]
    b = [node(f'b{i}') for i in range(n)]
    u = [node(f'u{i}') for i in range(sp)]
    w = [node(f'w{i}') for i in range(sm)]
    # All pairs rotate through comparators, except the seeded neutral readout.
    for i in range(n):
        j = (i + 1) % n
        rule(a[j], '&', a[i], u[0] if i == 0 else b[i])
        rule(b[j], '|', b[i], w[0] if i == 0 else a[i])
    widths = tree_widths(leaves)
    trees = [[[node(f't{side}_{d}_{i}') for i in range(width)]
              for d, width in enumerate(widths)] for side in range(2)]
    all_tree_nodes = [v for tree in trees for layer in tree for v in layer]
    g = [node(f'g{i}') for i in range(len(all_tree_nodes))]
    g_for = dict(zip(all_tree_nodes, g))
    spare = []
    for side, tree in enumerate(trees):
        rule(tree[0][0], '&', (a[0], b[0])[side], g_for[tree[0][0]])
        for layer, nxt in zip(tree, tree[1:]):
            children = Counter()
            for i, v in enumerate(nxt):
                parent = layer[i // 2]
                children[parent] += 1
                rule(v, '&', parent, g_for[v])
            for parent in layer:
                spare.extend([parent] * (2 - children[parent]))
        for v in tree[-1]:
            spare.extend([v, v])
    # Every external input slot is distinct: one output cannot be used twice
    # by the same gate. There are exactly G+2 tree-output deficits.
    slots = g[1:] + [u[2], u[3], w[2]]
    assert len(spare) == len(slots) == len(g) + 2
    incoming = dict(zip(slots, spare))
    rule(g[0], '|', g[-1], u[1])
    for j in range(1, len(g)):
        rule(g[j], '|', g[j-1], incoming[g[j]])
    for seed, op, removed_targets in ((u, '|', {2, 3}), (w, '&', {2})):
        for j, v in enumerate(seed):
            rule(v, op, seed[(j-1) % len(seed)],
                 incoming[v] if j in removed_targets else seed[(j-2) % len(seed)])
    assert set(rules) == set(names)
    out = Counter(x for _, x, y in rules.values()) + Counter(y for _, x, y in rules.values())
    assert set(out) == set(names) and set(out.values()) == {2}
    index = {v: i for i, v in enumerate(names)}
    compiled = [(op, index[x], index[y]) for op, x, y in (rules[v] for v in names)]
    info = dict(a=[index[v] for v in a], b=[index[v] for v in b],
                u=[index[v] for v in u], w=[index[v] for v in w],
                g=[index[v] for v in g], leaves=[[index[v] for v in tree[-1]] for tree in trees],
                depth=len(widths)-1, T=max(sp, sm)**2+2*max(sp, sm))
    assert len(names) == 2*n + 4*sum(widths) + sp + sm
    return compiled, info


def tick(rules, state):
    return [state[x] & state[y] if op == '&' else state[x] | state[y] for op,x,y in rules]


def pack(states):
    return [sum(state[j] << i for i,state in enumerate(states)) for j in range(len(states[0]))]


def replay(n, leaves, sp, sm, trials=256, seed=16):
    rules, info = build(n, leaves, sp, sm)
    N = len(rules)
    T = info['T']
    assert n > T
    rng = random.Random(seed)
    before, after = [], []
    # All lanes meet the proved event, including worst-case sparse seeds.
    for lane in range(trials):
        x = [rng.randrange(2) for _ in range(N)]
        if lane % 2 == 0:
            for v in info['u']: x[v] = 0
            for v in info['w']: x[v] = 1
            x[info['u'][lane % sp]] = 1
            x[info['w'][(lane//2) % sm]] = 0
        else:
            if not any(x[v] for v in info['u']): x[info['u'][0]]=1
            if all(x[v] for v in info['w']): x[info['w'][0]]=0
        # First arrival at readout pair 0 is in [T,n-1].
        i = 1 + (lane % (n-T))
        assert (-i) % n >= T
        bit = info['a' if (lane//(n-T))%2 == 0 else 'b'][i]
        y = x.copy(); y[bit] ^= 1
        before.append(x); after.append(y)
    x, y = pack(before), pack(after)
    mask = (1 << trials)-1
    stable = T + len(info['g'])
    start = stable + info['depth'] + 1
    observed = [0,0]
    for t in range(start+2*n):
        if t >= T:
            assert all(x[v] == y[v] == mask for v in info['u'])
            assert all(x[v] == y[v] == 0 for v in info['w'])
        if t >= stable:
            assert all(x[v] == y[v] == mask for v in info['g'])
        if t >= start:
            hit = 0
            for layer in info['leaves']:
                all_diff = mask
                for v in layer: all_diff &= x[v] ^ y[v]
                hit |= all_diff
            observed[(t-start)//n] |= hit
        x, y = tick(rules,x), tick(rules,y)
    assert observed == [mask,mask], (N, observed)
    print(f'N={N} n={n} leaves={leaves} seed_sizes={sp},{sm} T={T} '
          f'lanes={trials} two_windows=PASS indegree_outdegree=2 loopless')


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--trials',type=int,default=256); ap.add_argument('--large',action='store_true'); a=ap.parse_args()
    for n,L,sp,sm in [(50,2,5,5),(100,7,5,6),(137,17,6,6),(180,65,7,8),(301,101,9,10)]:
        replay(n,L,sp,sm,a.trials)
    if a.large: replay(1001,257,12,13,a.trials)
    print('all replay cases passed; analytic proof covers every state satisfying its event')

if __name__ == '__main__': main()
