#!/usr/bin/env python3
"""Independent actual-subset and structural certificates for the two cores.

Pure Python standard library. No count-tuple reduction is used: every vertex
subset of F20 and F16 is visited. Output is deterministic JSON.
"""
import argparse
from array import array
from collections import Counter, deque
from itertools import combinations
import json


def build_core(q, clique_multiplicity, matching_multiplicity):
    n = 4*q
    copies = []
    for arm in range(3):
        vs = list(range(q*(arm+1), q*(arm+2)))
        for u, v in combinations(vs, 2):
            for copy in range(clique_multiplicity):
                copies.append((u, v, "clique", arm, copy))
        for i, v in enumerate(vs):
            for copy in range(matching_multiplicity):
                copies.append((i, v, "matching", arm, copy))
    return n, copies


def all_subset_cuts(n, copies):
    # Encode neighbors by exact multiplicity, then use the elementary
    # recurrence delta(S+v)=delta(S)+deg(v)-2*w(v,S).
    weights = [[0]*n for _ in range(n)]
    for u, v, *_ in copies:
        weights[u][v] += 1
        weights[v][u] += 1
    degrees = [sum(row) for row in weights]
    masks = []
    for row in weights:
        classes = {}
        for u, w in enumerate(row):
            if w:
                classes[w] = classes.get(w, 0) | (1 << u)
        masks.append(tuple(classes.items()))
    cuts = array('H', [0]) * (1 << n)
    minima = [10**9]*(n+1)
    minimizers = [[] for _ in range(n+1)]
    minima[0] = 0
    minimizers[0] = [0]
    for subset in range(1, 1 << n):
        bit = subset & -subset
        v = bit.bit_length()-1
        previous = subset ^ bit
        crossing_to_previous = sum(w*(previous & neighbors).bit_count()
                                   for w, neighbors in masks[v])
        cut = cuts[previous] + degrees[v] - 2*crossing_to_previous
        cuts[subset] = cut
        size = subset.bit_count()
        if cut < minima[size]:
            minima[size] = cut
            minimizers[size] = [subset]
        elif cut == minima[size]:
            minimizers[size].append(subset)
    full = (1 << n)-1
    assert all(cuts[s] == cuts[full ^ s] for s in range(1 << n))
    # Recompute every retained minimum witness directly from the edge list.
    for size, ss in enumerate(minimizers):
        for s in ss:
            direct = sum(((s >> u) ^ (s >> v)) & 1 for u, v, *_ in copies)
            assert s.bit_count() == size and direct == minima[size] == cuts[s]
    return cuts, minima, minimizers, degrees


def size_triples(n, minima):
    ans = []
    for a in range(1, n//2+1):
        for b in range(a, n//2+1):
            c = n-a-b
            if b <= c <= n//2:
                ans.append({"sizes": [a,b,c], "profile_sum": minima[a]+minima[b]+minima[c]})
    return ans


def connected(vertices, edges):
    vertices = set(vertices)
    if not vertices:
        return False
    adjacency = {v: [] for v in vertices}
    for u, v in edges:
        if u in vertices and v in vertices:
            adjacency[u].append(v)
            adjacency[v].append(u)
    seen = {next(iter(vertices))}
    queue = list(seen)
    for u in queue:
        for v in adjacency[u]:
            if v not in seen:
                seen.add(v)
                queue.append(v)
    return seen == vertices


def verify_tree_decomposition(n, graph_edges, bags, tree_edges):
    k = len(bags)
    assert len(tree_edges) == k-1
    assert connected(range(k), tree_edges)
    assert all(0 <= v < n for bag in bags for v in bag)
    sets = list(map(set, bags))
    assert set().union(*sets) == set(range(n))
    assert all(any(u in bag and v in bag for bag in sets) for u, v in graph_edges)
    for v in range(n):
        occurrence = [i for i, bag in enumerate(sets) if v in bag]
        assert connected(occurrence, tree_edges)
    return {"bags": k, "tree_edges": len(tree_edges),
            "max_bag_size": max(map(len, bags)),
            "width": max(map(len, bags))-1,
            "vertices_covered": n, "edges_covered": len(graph_edges),
            "running_intersection_vertices_checked": n,
            "all_axioms_pass": True}


def verify_minor(source_n, source_edges, branchsets, target_edges, exact=False):
    used = set()
    for branch in branchsets:
        assert set(branch).isdisjoint(used)
        assert all(0 <= x < source_n for x in branch)
        assert connected(branch, source_edges)
        used.update(branch)
    edge_set = {tuple(sorted(e)) for e in source_edges}
    actual = set()
    for i, j in combinations(range(len(branchsets)), 2):
        if any(tuple(sorted((u,v))) in edge_set for u in branchsets[i] for v in branchsets[j]):
            actual.add((i,j))
    required = {tuple(sorted(e)) for e in target_edges}
    assert required <= actual
    if exact:
        assert required == actual
    return {"branchsets": len(branchsets), "used_vertices": len(used),
            "required_adjacencies": len(required), "actual_adjacencies": len(actual),
            "pairwise_disjoint": True, "each_connected": True,
            "all_required_adjacencies": True, "exact_quotient": exact}


def simple_model(q, copies, subdivide_everything=False):
    original_n = 4*q
    n = original_n
    edges = []
    branches = []
    subdivisions = []
    for u, v, kind, arm, copy in copies:
        subdivide = subdivide_everything or (kind == 'matching' and copy != 0)
        if subdivide:
            z = n
            n += 1
            branches.append([len(edges), len(edges)+1])
            edges.extend([(u,z),(z,v)])
            subdivisions.append((u,v,z))
        else:
            branches.append([len(edges)])
            edges.append((u,v))
    assert len({tuple(sorted(e)) for e in edges}) == len(edges)
    assert all(u != v for u,v in edges)
    assert connected(range(n), edges)
    degrees = [0]*n
    for u,v in edges:
        degrees[u] += 1
        degrees[v] += 1
    bags = [list(range(q))]
    tree = []
    attachment = {}
    for arm in range(3):
        previous = 0
        for i in range(q):
            bag = list(range(q*(arm+1), q*(arm+1)+i+1)) + list(range(i,q))
            index = len(bags)
            bags.append(bag)
            tree.append((previous,index))
            previous = index
            attachment[(arm,i)] = index
    for u,v,z in subdivisions:
        container = next(i for i, bag in enumerate(bags) if u in bag and v in bag)
        index = len(bags)
        bags.append([u,v,z])
        tree.append((container,index))
    decomposition = verify_tree_decomposition(n, edges, bags, tree)
    line_f_edges = [(i,j) for i,j in combinations(range(len(copies)),2)
                    if set(copies[i][:2]) & set(copies[j][:2])]
    line_g_edges = [(i,j) for i,j in combinations(range(len(edges)),2)
                    if set(edges[i]) & set(edges[j])]
    line_minor = verify_minor(len(edges), line_g_edges, branches, line_f_edges, exact=True)
    result = {"n": n, "m": len(edges), "degree_histogram": dict(sorted(Counter(degrees).items())),
              "maximum_degree": max(degrees), "simple": True, "connected": True,
              "edges": edges, "decomposition_bags": bags, "decomposition_tree_edges": tree,
              "decomposition_check": decomposition,
              "line_graph": {"n":len(edges), "m":len(line_g_edges)},
              "core_line_graph": {"n":len(copies), "m":len(line_f_edges)},
              "line_minor_branchsets":branches, "line_minor_check":line_minor}
    if not subdivide_everything:
        complete_branches = [list(range(2*q))] + [[2*q+i] for i in range(q)]
        target_edges = list(combinations(range(q+1),2))
        result['complete_minor_branchsets'] = complete_branches
        result['complete_minor_check'] = verify_minor(n, edges, complete_branches, target_edges)
        assert decomposition['width'] == q
        result['exact_treewidth'] = q
    return result


def main(output):
    result = {"method":"enumerate every actual vertex subset via weighted adjacency masks; no count-tuple reduction",
              "integer_arithmetic_only":True}
    n, copies = build_core(5,1,2)
    cuts, minima, minimizers, degrees = all_subset_cuts(n,copies)
    assert minima[1:11] == [6,8,10,12,10,12,14,16,16,18]
    assert set(degrees) == {6} and len(copies) == 60
    triples = size_triples(n,minima)
    profile_min = min(x['profile_sum'] for x in triples)
    assert profile_min == 38
    critical = [x['sizes'] for x in triples if x['profile_sum']==38]
    assert critical == [[5,5,10],[5,6,9]]
    arms = [sum(1<<v for v in range(5*(j+1),5*(j+2))) for j in range(3)]
    assert set(minimizers[5]) == set(arms)
    assert set(minimizers[6]) == {a | (1<<r) for a in arms for r in range(5)}
    full = (1<<n)-1
    critical_checks = []
    for a,b,c in critical:
        pairs = []
        for A in minimizers[a]:
            for B in minimizers[b]:
                if A & B or (a==b and A>=B):
                    continue
                C = full ^ (A|B)
                assert C.bit_count()==c
                pairs.append({"A":A,"B":B,"C":C,"cuts":[cuts[A],cuts[B],cuts[C]],
                              "sum":cuts[A]+cuts[B]+cuts[C]})
        assert pairs and all(p['sum']>38 for p in pairs)
        critical_checks.append({"sizes":[a,b,c],"minimum_first_two_pairs":len(pairs),
                                "minimum_sum_after_disjointness":min(p['sum'] for p in pairs),
                                "pairs":pairs})
    assert all(c % 2 == 0 for c in cuts)
    witness=[arms[0],arms[1],full^(arms[0]|arms[1])]
    assert sum(cuts[s] for s in witness)==40
    result['F20']={"n":n,"m":len(copies),"degrees":degrees,"edge_copies":copies,
                   "actual_subsets_enumerated":1<<n,"cut_minima_all_sizes":minima,
                   "minimum_cut_counts_all_sizes":list(map(len,minimizers)),
                   "minimum_cut_masks_sizes_5_6_9_10":{str(k):minimizers[k] for k in [5,6,9,10]},
                   "centroid_size_triples":triples,"profile_minimum_sum":profile_min,
                   "critical_pair_checks":critical_checks,"all_cuts_even":True,
                   "exact_balanced_centroid_minimum_sum":40,
                   "balanced_minimum_witness_masks":witness,
                   "balanced_minimum_witness_cuts":[cuts[s] for s in witness],
                   "author_lower_bound_tw_line":18,"strengthened_lower_bound_tw_line":19,
                   "strengthening_attribution":"Agent76; not attributed to the author candidate"}
    result['G35']=simple_model(5,copies)
    assert (result['G35']['n'],result['G35']['m'],result['G35']['maximum_degree'])==(35,75,6)
    n, copies=build_core(4,2,3)
    cuts, minima, minimizers, degrees=all_subset_cuts(n,copies)
    assert minima[1:9]==[9,12,15,12,15,18,21,20]
    assert set(degrees)=={9} and len(copies)==72
    arms=[sum(1<<v for v in range(4*(j+1),4*(j+2))) for j in range(3)]
    small_four=[s for s in range(1<<n) if s.bit_count()==4 and cuts[s]<18]
    assert set(small_four)==set(arms)
    foursets=[s for s in range(1<<n) if s.bit_count()==4]
    full=(1<<n)-1
    pair_count=0
    best=10**9
    witnesses=[]
    for ai,A in enumerate(foursets):
        for B in foursets[ai+1:]:
            if A&B:
                continue
            pair_count+=1
            C=full^(A|B)
            value=cuts[A]+cuts[B]+cuts[C]
            if value<best:
                best=value
                witnesses=[(A,B,C)]
            elif value==best:
                witnesses.append((A,B,C))
    assert pair_count==450450 and best==48
    triples=size_triples(n,minima)
    assert all(x['profile_sum']>=48 or x['sizes']==[4,4,8] for x in triples)
    result['F16']={"n":n,"m":len(copies),"degrees":degrees,"edge_copies":copies,
                   "actual_subsets_enumerated":1<<n,"cut_minima_all_sizes":minima,
                   "minimum_cut_counts_all_sizes":list(map(len,minimizers)),
                   "four_subsets_cut_below_18":small_four,
                   "centroid_size_triples":triples,
                   "exceptional_4_4_8_unordered_partitions_checked":pair_count,
                   "exceptional_4_4_8_minimum_sum":best,
                   "exceptional_minimum_witness_masks":witnesses,
                   "lower_bound_tw_line":23}
    result['G88']=simple_model(4,copies,True)
    assert (result['G88']['n'],result['G88']['m'],result['G88']['maximum_degree'])==(88,144,9)
    result['status']='PASS'
    with open(output,'w') as stream:
        json.dump(result,stream,indent=2,sort_keys=True)
        stream.write('\n')
    print(json.dumps({"status":"PASS","output":output,
                      "F20_actual_masks":1<<20,"F20_profile_minimum":38,
                      "F20_exact_balanced_centroid_minimum":40,
                      "G35_n_m_delta_tw":[35,75,6,5],
                      "G35_line_treewidth_lower_bound":19,
                      "F16_actual_masks":1<<16,"F16_exceptional_partitions":pair_count,
                      "F16_exceptional_minimum":48}))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',default='actual-subset-certificate-agent76.json')
    main(parser.parse_args().output)
