from itertools import combinations, permutations
from math import ceil, log2


def components(n, edges):
    adj = [set() for _ in range(n)]
    for a, b in edges:
        adj[a].add(b)
        adj[b].add(a)
    seen = set()
    out = []
    for v in range(n):
        if v in seen:
            continue
        st = [v]
        seen.add(v)
        comp = []
        while st:
            x = st.pop()
            comp.append(x)
            for z in adj[x]:
                if z not in seen:
                    seen.add(z)
                    st.append(z)
        out.append(comp)
    return out, adj


def is_forest(vertices, edges):
    vs = set(vertices)
    parent = {v: v for v in vs}

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    for a, b in edges:
        if a not in vs or b not in vs:
            continue
        ra, rb = find(a), find(b)
        if ra == rb:
            return False
        parent[ra] = rb
    return True


def max_component_fvs(n, edges):
    comps, _ = components(n, edges)
    ans = 0
    for comp in comps:
        best = len(comp)
        for r in range(len(comp) + 1):
            for S in combinations(comp, r):
                rem = set(comp) - set(S)
                if is_forest(rem, edges):
                    best = r
                    break
            if best == r:
                break
        ans = max(ans, best)
    return ans


def directed_paths(n, edges, orient, k):
    # orient[i]=0 means lower endpoint -> higher endpoint; 1 means reverse.
    out = [set() for _ in range(n)]
    for (a, b), d in zip(edges, orient):
        if d == 0:
            out[a].add(b)
        else:
            out[b].add(a)
    paths = {(s, t): [] for s in range(n) for t in range(n)}
    for s in range(n):
        def dfs(v, path):
            for w in out[v]:
                if w in path or len(path) > k:
                    continue
                q = path + (w,)
                paths[(s, w)].append(q)
                if len(q) - 1 < k:
                    dfs(w, q)
        dfs(s, (s,))
    return paths


def params(n, edges, orient, k, orders):
    paths = directed_paths(n, edges, orient, k)
    best_plus_weak = 10**9
    best_two_weak = 10**9
    best_plus_strong = 10**9
    best_two_strong = 10**9
    for order in orders:
        rank = [0] * n
        for i, v in enumerate(order):
            rank[v] = i
        max_plus_weak = max_two_weak = 0
        max_plus_strong = max_two_strong = 0
        for y in range(n):
            plus_weak = {y}
            two_weak = {y}
            plus_strong = {y}
            two_strong = {y}
            for x in range(n):
                if x == y or rank[x] > rank[y]:
                    continue
                # (+): directed path y -> x.
                for path in paths[(y, x)]:
                    if all(rank[x] <= rank[z] for z in path):
                        plus_weak.add(x)
                        two_weak.add(x)
                        if all(rank[y] <= rank[z] for z in path[1:-1]):
                            plus_strong.add(x)
                            two_strong.add(x)
                        break
                # (-): directed path x -> y.
                for path in paths[(x, y)]:
                    if all(rank[x] <= rank[z] for z in path):
                        two_weak.add(x)
                        if all(rank[y] <= rank[z] for z in path[1:-1]):
                            two_strong.add(x)
                        break
            max_plus_weak = max(max_plus_weak, len(plus_weak))
            max_two_weak = max(max_two_weak, len(two_weak))
            max_plus_strong = max(max_plus_strong, len(plus_strong))
            max_two_strong = max(max_two_strong, len(two_strong))
        best_plus_weak = min(best_plus_weak, max_plus_weak)
        best_two_weak = min(best_two_weak, max_two_weak)
        best_plus_strong = min(best_plus_strong, max_plus_strong)
        best_two_strong = min(best_two_strong, max_two_strong)
    return best_plus_weak, best_two_weak, best_plus_strong, best_two_strong


def main():
    total_graphs = 0
    total_orientations = 0
    weak_lower_checks = 0
    for n in range(2, 5):
        all_edges = list(combinations(range(n), 2))
        orders = list(permutations(range(n)))
        for mask in range(1 << len(all_edges)):
            edges = [e for i, e in enumerate(all_edges) if (mask >> i) & 1]
            t = max_component_fvs(n, edges)
            if t > 1:
                continue
            total_graphs += 1
            comps, adj = components(n, edges)
            max_diameter = 0
            for comp in comps:
                for s in comp:
                    dist = {s: 0}
                    queue = [s]
                    for v in queue:
                        for z in adj[v]:
                            if z not in dist:
                                dist[z] = dist[v] + 1
                                queue.append(z)
                    max_diameter = max(max_diameter, max(dist.values()))
            max_two_weak_by_k = [0] * n
            for orientation_mask in range(1 << len(edges)):
                orient = [(orientation_mask >> i) & 1 for i in range(len(edges))]
                for k in range(1, n):
                    pweak, tweak, pstrong, tstrong = params(
                        n, edges, orient, k, orders
                    )
                    assert pweak <= t + 1, (n, edges, t, orient, k, pweak)
                    assert pstrong <= t + 1, (n, edges, t, orient, k, pstrong)
                    assert tstrong <= t + 2, (n, edges, t, orient, k, tstrong)
                    max_two_weak_by_k[k] = max(max_two_weak_by_k[k], tweak)
                total_orientations += 1
            for k in range(1, max_diameter + 1):
                lower = ceil(log2(k + 2))
                assert max_two_weak_by_k[k] >= lower, (
                    n, edges, t, k, max_two_weak_by_k[k], lower
                )
                weak_lower_checks += 1
        print("n", n, "graphs", total_graphs, "oriented cases", total_orientations)
    print(
        "PASS: exhaustive FVS<=1 checks through n=4:",
        total_graphs, "graphs,", total_orientations, "orientations,",
        weak_lower_checks, "radius lower bounds"
    )


if __name__ == "__main__":
    main()
