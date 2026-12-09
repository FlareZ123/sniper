#!/usr/bin/env python3
"""Generate every small unlabelled tree and certify grid embeddings.

No graph package or numerical solver is used.  A positive certificate lists
distinct lattice vertices with unit coordinate steps on every tree edge.
"""
import json
from collections import Counter, deque
from pathlib import Path
from time import monotonic


def rooted_code(adj, v, parent=-1):
    return '(' + ''.join(sorted(rooted_code(adj, w, v)
                               for w in adj[v] if w != parent)) + ')'


def canonical(adj):
    return min(rooted_code(adj, v) for v in range(len(adj)))


def next_trees(trees):
    found = {}
    for adj in trees.values():
        n = len(adj)
        for v in range(n):
            a = [list(row) for row in adj] + [[v]]
            a[v].append(n)
            code = canonical(a)
            found.setdefault(code, a)
    return found


def grid_embedding(adj, k):
    n = len(adj)
    if n == 1:
        return [()]
    dirs = []
    for i in range(k):
        for sign in (1, -1):
            z = [0] * k
            z[i] = sign
            dirs.append(tuple(z))
    def neighbors(x):
        return [tuple(a+b for a,b in zip(x,d)) for d in dirs]
    core = [v for v in range(n) if len(adj[v]) > 1]
    if not core:
        return [(0,)*k, dirs[0]]
    root = max(core, key=lambda v: (len(adj[v]), v))
    core_set = set(core)
    parent = {root: None}
    order = [root]
    for v in order:
        children = [w for w in adj[v] if w in core_set and w != parent[v]]
        children.sort(key=lambda w: (-len(adj[w]), w))
        for w in children:
            parent[w] = v
            order.append(w)
    leaves = {v: [w for w in adj[v] if w not in core_set] for v in core}
    positions = {root: (0,)*k}
    used = {(0,)*k}
    nodes = 0

    def finish():
        options = {}
        for v in core:
            available = [p for p in neighbors(positions[v]) if p not in used]
            for leaf in leaves[v]:
                options[leaf] = available
        assigned = {}
        def augment(leaf, seen):
            for p in options[leaf]:
                if p in seen:
                    continue
                seen.add(p)
                if p not in assigned or augment(assigned[p], seen):
                    assigned[p] = leaf
                    return True
            return False
        for leaf in sorted(options, key=lambda v: len(options[v])):
            if not augment(leaf, set()):
                return None
        answer = dict(positions)
        answer.update((v,p) for p,v in assigned.items())
        return [answer[v] for v in range(n)]

    def search(at, axes):
        nonlocal nodes
        nodes += 1
        if at == len(order):
            return finish()
        v = order[at]
        old = positions[parent[v]]
        for axis in range(min(k, axes+1)):
            for sign in ((1,) if axis == axes else (1,-1)):
                point = list(old)
                point[axis] += sign
                point = tuple(point)
                if point in used:
                    continue
                positions[v] = point
                used.add(point)
                feasible = True
                for w in positions:
                    pending = len(leaves[w]) + sum(q in core_set and q not in positions for q in adj[w])
                    if pending > sum(p not in used for p in neighbors(positions[w])):
                        feasible = False
                        break
                answer = search(at+1, max(axes,axis+1)) if feasible else None
                if answer is not None:
                    return answer
                used.remove(point)
                del positions[v]
        return None
    answer = search(1,0)
    return answer


def validate(adj, coordinates, k):
    assert len(coordinates) == len(adj)
    assert len(set(map(tuple, coordinates))) == len(adj)
    assert all(len(p) == k for p in coordinates)
    for v, row in enumerate(adj):
        for w in row:
            assert sum(abs(a-b) for a,b in zip(coordinates[v], coordinates[w])) == 1


def main(max_order=12):
    started = monotonic()
    trees = {'()': [[]]}
    certificates = []
    totals = []
    failed = []
    for n in range(2,max_order+1):
        trees = next_trees(trees)
        current_failures = []
        for code, adj in sorted(trees.items()):
            delta = max(map(len,adj))
            k = (delta+1)//2
            embedding = grid_embedding(adj,k)
            if embedding is None:
                current_failures.append({'code':code,'adjacency':adj,'delta':delta,'k':k})
            else:
                validate(adj,embedding,k)
                certificates.append({'code':code,'adjacency':adj,'dimension':k,'coordinates':embedding})
        totals.append({'order':n,'trees':len(trees),'embeddings':len(trees)-len(current_failures),'failures':len(current_failures)})
        failed.extend(current_failures)
        print(json.dumps(totals[-1]),flush=True)
    result={'status':'PASS' if not failed else 'UNRESOLVED','max_order':max_order,'counts':totals,'certificates':certificates,'unresolved':failed,'seconds':round(monotonic()-started,3)}
    target=Path(__file__).with_name(f'minimal_tree_gap_certificate_{max_order}.json')
    target.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in ('certificates','unresolved')},indent=2))


if __name__ == '__main__':
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 12)
