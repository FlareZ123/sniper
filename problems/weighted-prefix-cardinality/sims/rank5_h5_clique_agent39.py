"""Exact weighted-clique / incremental Sardinas-Patterson search for sparse H5 roots.

A feasible extension is a clique in the pairwise-compatibility graph. A proper
coloring of that graph partitions candidates into classes containing at most
one member of any clique, so the sum of class maximum weights is an exact
integer upper bound. Branching on include/exclude is exhaustive; included
words are additionally checked by incremental Sardinas-Patterson, which
removes higher-order non-UD sets. No floating-point optimization is used.
"""
from __future__ import annotations
import argparse, json, subprocess, tempfile, time
from collections import Counter
from pathlib import Path
import rank5_singleton_dual_agent26 as dual
from rank5_singleton_dual_agent26 import cost, sp_add

FRONTIER = [
    ([3, 34, 65, 72, 80], 253),
    ([3, 65, 66, 68, 72, 80], 239),
    ([3, 65, 68, 72, 80], 266),
    ([3, 65, 66, 72, 80], 266),
    ([3, 65, 66, 68, 80], 266),
    ([3, 65, 68, 80], 293),
    ([3, 65, 66, 80], 293),
    ([3, 65, 66, 68, 72], 266),
    ([3, 65, 68, 72], 293),
    ([3, 65, 66, 72], 293),
]

def bit_indices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit

def full_sp_ud(code):
    """Independent full Sardinas-Patterson check, used on any found witness."""
    seen, queue = set(), []
    def add(x):
        if x == "":
            return False
        if x is not None and x not in seen:
            seen.add(x)
            queue.append(x)
        return True
    for i, x in enumerate(code):
        for j, y in enumerate(code):
            if i != j and not add(dual.cmp(x, y)):
                return False
    pos = 0
    while pos < len(queue):
        r = queue[pos]
        pos += 1
        for w in code:
            if not add(dual.cmp(r, w)):
                return False
    return True

def greedy_classes(mask, edges, weights, mode):
    """Proper coloring of the induced compatibility graph by independent sets."""
    remaining, classes = mask, []
    while remaining:
        available, cls = remaining, []
        while available:
            vertices = list(bit_indices(available))
            def priority(v):
                degree = (edges[v] & mask).bit_count()
                if mode == 0: return (weights[v], degree, -v)
                if mode == 1: return (weights[v] * (degree + 1), weights[v], degree, -v)
                if mode == 2: return (degree, weights[v], -v)
                return (weights[v], -degree, -v)
            v = max(vertices, key=priority)
            bit = 1 << v
            cls.append(v)
            remaining &= ~bit
            available &= ~bit
            available &= ~edges[v]
        classes.append(cls)
    classes.sort(key=lambda cls: (max(weights[v] for v in cls), len(cls)), reverse=True)
    return classes

def coloring_bound(mask, edges, weights):
    best = None
    for mode in range(4):
        classes = greedy_classes(mask, edges, weights, mode)
        bound = sum(max(weights[v] for v in cls) for cls in classes)
        if best is None or bound < best:
            best = bound
    return best

def search_case(case, process, node_limit):
    ids, j, s, budget = case
    base, words, edges, partitions = dual.getgraph(case, process)
    weights = [cost(w.count("a"), j, s - w.count("b")) for w in words]
    n = len(words)
    all_vertices = (1 << n) - 1
    static_bounds = [
        sum(max(weights[v] for v in cls) for cls in part if cls)
        for part in partitions
    ]
    static_bound = min(static_bounds, default=0)

    residual, selected_base = set(), []
    for w in base:
        residual = sp_add(selected_base, residual, w)
        if residual is None:
            raise RuntimeError("base is not UD under incremental SP")
        selected_base.append(w)

    stats, witness = Counter(), None
    started = time.monotonic()
    def rec(mask, score, selected, code, sp_state, depth):
        nonlocal witness
        stats["nodes"] += 1
        stats["max_depth"] = max(stats["max_depth"], depth)
        if score > budget:
            witness = list(selected)
            return True
        if not mask:
            return False
        if node_limit and stats["nodes"] > node_limit:
            stats["node_limit"] = 1
            return None
        bound = coloring_bound(mask, edges, weights)
        if score + bound <= budget:
            stats["color_prunes"] += 1
            return False
        vertices = list(bit_indices(mask))
        v = max(vertices, key=lambda u: (
            weights[u] * (1 + (edges[u] & mask).bit_count()),
            weights[u], (edges[u] & mask).bit_count(), -u))
        bit = 1 << v
        next_sp = sp_add(code, sp_state, words[v])
        unknown = False
        if next_sp is None:
            stats["sp_rejects"] += 1
        else:
            stats["include_branches"] += 1
            answer = rec(mask & edges[v], score + weights[v], selected + [v],
                         code + [words[v]], next_sp, depth + 1)
            if answer is True: return True
            if answer is None: unknown = True
        stats["exclude_branches"] += 1
        answer = rec(mask & ~bit, score, selected, code, sp_state, depth + 1)
        if answer is True: return True
        if answer is None: unknown = True
        return None if unknown else False

    answer = rec(all_vertices, 0, [], selected_base, residual, 0)
    elapsed = time.monotonic() - started
    witness_words = [words[v] for v in witness] if witness is not None else []
    if answer is True:
        valid = full_sp_ud(base + witness_words)
        witness_score = sum(weights[v] for v in witness)
        if not valid or witness_score <= budget:
            raise RuntimeError("invalid negative-tail witness")
    else:
        valid, witness_score = None, None
    return {
        "case": case, "vertices": n, "static_color_bound": static_bound,
        "result": "negative-witness" if answer is True else ("closed" if answer is False else "unresolved"),
        "witness_words": witness_words, "witness_score": witness_score,
        "independent_full_sp_check": valid, "stats": dict(stats),
        "seconds": round(elapsed, 6),
    }

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--case", help="JSON [base IDs, rank, S, budget]; omit for ten roots")
    parser.add_argument("--node-limit", type=int, default=1000000)
    parser.add_argument("--log", default="rank5_h5_clique_agent39.jsonl")
    args = parser.parse_args()
    cases = [json.loads(args.case)] if args.case else [[ids, 5, 4, budget] for ids, budget in FRONTIER]
    dual.SPARSE = True
    with tempfile.TemporaryDirectory() as td:
        exe = str(Path(td) / "rank5")
        source = Path(__file__).with_name("rank5_singleton_graph_agent26.cpp")
        subprocess.run(["g++", "-std=c++17", "-O2", str(source), "-o", exe], check=True)
        process = subprocess.Popen([exe], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True, bufsize=1)
        try:
            with open(args.log, "w", encoding="utf-8") as output:
                for case in cases:
                    result = search_case(case, process, args.node_limit)
                    output.write(json.dumps(result, sort_keys=True) + "\n")
                    output.flush()
                    print(json.dumps(result, sort_keys=True), flush=True)
        finally:
            process.stdin.close()
            if process.wait() != 0:
                raise RuntimeError("candidate graph generator exited unsuccessfully")

if __name__ == "__main__":
    main()
