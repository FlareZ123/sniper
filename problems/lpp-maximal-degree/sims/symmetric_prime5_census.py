#!/usr/bin/env python3
"""Exact cover census of normalized symmetric 4-ary quasigroups of order 5."""
from itertools import combinations_with_replacement, permutations
from collections import Counter
from math import factorial, prod

Q, N = 5, 4
vertices = list(combinations_with_replacement(range(Q), N))
faces = list(combinations_with_replacement(range(Q), N-1))
vid = {v: i for i,v in enumerate(vertices)}
fid = {v: i for i,v in enumerate(faces)}
# A row is one (multiset, output) assignment. It covers the vertex and
# every incident (face, output) constraint. Only diagonal-normalized rows.
rows, labels = [], []
cols = [0]*(len(vertices)+Q*len(faces))
for v in vertices:
    for s in range(Q):
        if len(set(v)) == 1 and s != v[0]:
            continue
        covered = [vid[v]]
        for a in set(v):
            k = v.index(a)
            covered.append(len(vertices)+Q*fid[v[:k]+v[k+1:]]+s)
        rid = len(rows)
        rows.append(sum(1 << c for c in covered))
        labels.append((vid[v],s))
        for c in covered:
            cols[c] |= 1 << rid
conflicts = []
for mask in rows:
    r = 0
    while mask:
        b = mask & -mask; mask ^= b
        r |= cols[b.bit_length()-1]
    conflicts.append(r)
weights = [(factorial(N)//prod(factorial(k) for k in Counter(v).values())*prod(v))%Q for v in vertices]

# All normalized cyclic group isotopes. This independent set is a check
# on the full enumeration, not a search restriction.
group_tables = set()
for sigma in permutations(range(Q)):
    inv = {s:i for i,s in enumerate(sigma)}
    group_tables.add(tuple(inv[(4*sum(sigma[a] for a in v))%Q] for v in vertices))
assert len(group_tables)==6
found, W_hist = set(), Counter()
state = [-1]*len(vertices)
nodes = 0

def search(C,R):
    global nodes
    nodes += 1
    if not C:
        t=tuple(state)
        assert -1 not in t and t not in found
        found.add(t)
        w=tuple(sum(weights[i] for i,s in enumerate(t) if s==c)%Q for c in range(Q))
        W_hist[w]+=1
        return
    # Select any unsatisfied constraint with a minimum number of live rows.
    D=C; best=None
    while D:
        b=D & -D; D^=b
        options=cols[b.bit_length()-1] & R
        if not options:
            return
        if best is None or options.bit_count()<best.bit_count():
            best=options
        if best.bit_count()==1:
            break
    # Every exact cover chooses exactly one of these rows, and rows with
    # any overlapping column are forbidden thereafter.
    while best:
        b=best & -best; best^=b; r=b.bit_length()-1
        i,s=labels[r]
        assert state[i]==-1
        state[i]=s
        search(C & ~rows[r], R & ~conflicts[r])
        state[i]=-1

search((1<<len(cols))-1,(1<<len(rows))-1)
assert found==group_tables
assert all(len(set(w))==1 for w in W_hist)
print('vertices',len(vertices),'faces',len(faces),'rows',len(rows),'nodes',nodes)
print('normalized operations',len(found),'cyclic group isotopes',len(group_tables))
print('moment distributions',dict(sorted(W_hist.items())))
