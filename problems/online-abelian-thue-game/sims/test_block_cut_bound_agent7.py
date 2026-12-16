#!/usr/bin/env python3
"""Deterministic exhaustive small-component regression for block-cut path bounds.

The certificate verifier's block_path_bound must dominate every simple path
starting at every vertex of a connected induced subgraph of a small cube.
This test deliberately compares against an exact longest-simple-path DP.
"""
import importlib.util
import random
import subprocess
import tempfile
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location(
    "verify_seed_graph33", HERE / "verify_seed_graph33.py")
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)


def exact_longest(vertices, start, q):
    ordered = sorted(vertices)
    bit = {v: 1 << i for i, v in enumerate(ordered)}
    @lru_cache(None)
    def visit(u, seen):
        best = 1
        for k in range(q):
            v = u ^ (1 << k)
            if v in vertices and not (seen & bit[v]):
                best = max(best, 1 + visit(v, seen | bit[v]))
        return best
    return visit(start, bit[start])


def grow_connected(rng, q, size):
    vertices = {rng.randrange(1 << q)}
    frontier = set()
    while len(vertices) < size:
        for u in tuple(vertices):
            for k in range(q):
                v = u ^ (1 << k)
                if v not in vertices:
                    frontier.add(v)
        v = rng.choice(sorted(frontier))
        frontier.remove(v)
        vertices.add(v)
    return vertices


def check(vertices, q):
    global pair_improvements
    for start in sorted(vertices):
        actual = exact_longest(vertices, start, q)
        upper = module.block_path_bound(vertices, start, q)
        pair_upper = module.pair_block_path_bound(vertices, start, q)
        assert upper >= actual, (q, sorted(vertices), start, actual, upper)
        assert pair_upper >= actual, (q, sorted(vertices), start, actual, pair_upper)
        if pair_upper < upper:
            pair_improvements += 1


pair_improvements = 0


def main():
    rng = random.Random(7007)
    cases = 0
    for q in range(1, 5):
        full = set(range(1 << q))
        check(full, q)
        cases += 1
        for _ in range(180):
            size = rng.randint(1, min(12, 1 << q))
            vertices = grow_connected(rng, q, size)
            check(vertices, q)
            cases += 1
    # Include connected subgraphs with long articulation chains and dense blocks.
    for q in (4, 5):
        for start in range(1 << q):
            path = {start}
            for k in range(q):
                path.add(start ^ ((1 << (k + 1)) - 1))
            check(path, q)
            cases += 1
    print(f"PASS: verifier scalar and pair-specific block-cut bounds dominate exact "
          f"longest paths for {cases} connected components; pair-specific improvements "
          f"at {pair_improvements} starts")
    # Compile and execute the production C++ block_component_bound itself
    # against an independent exact longest-path oracle.
    with tempfile.TemporaryDirectory() as tmp:
        binary = Path(tmp) / "test_block_component_bound"
        source = HERE / "test_block_component_bound_agent7.cpp"
        subprocess.run(["g++", "-O2", "-std=c++17", "-Wall", "-Wextra",
                        "-Werror", "-Wno-error=return-type", str(source), "-o", str(binary)], check=True)
        subprocess.run([str(binary)], check=True)


if __name__ == "__main__":
    main()
