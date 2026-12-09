"""Compile and compare the algorithm with literal zero forcing on all trees through order 13."""
import pathlib
import subprocess
import tempfile
import networkx as nx

here = pathlib.Path(__file__).resolve().parent
trees = [nx.empty_graph(1)]
for n in range(2, 14):
    trees.extend(nx.nonisomorphic_trees(n))
lines = [str(len(trees))]
for t in trees:
    lines.append(str(len(t)))
    lines.extend(f"{u} {v}" for u, v in t.edges)
with tempfile.TemporaryDirectory() as d:
    exe = str(pathlib.Path(d) / "check")
    subprocess.run(["g++", "-std=c++17", "-O3", str(here / "iso_unique_tree.cpp"), "-o", exe], check=True)
    subprocess.run([exe, "--check"], input="\n".join(lines)+"\n", text=True, check=True)
