"""Reproduce the exact D=7 q=9 template certificate. Python 3, NetworkX, g++.
Usage: python nb_d7_nine36.py [working-directory]
No graph catalog beyond NetworkX's complete seven-vertex atlas is needed.
"""
import networkx as nx
from itertools import combinations
from collections import defaultdict
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
import sys

def gen8():
    buckets=defaultdict(list); n=0
    for g in nx.graph_atlas_g():
        if len(g)!=7:continue
        dg=[g.degree(v) for v in range(7)]
        for p in range(min(dg)+2):
            for S in combinations(range(7),p):
                if any(dg[v]<p-(v in S) for v in g):continue
                h=g.copy();h.add_node(7);h.add_edges_from((7,u) for u in S)
                key=nx.weisfeiler_lehman_graph_hash(h)
                if any(nx.is_isomorphic(h,g0) for g0 in buckets[key]):continue
                buckets[key].append(h);n+=1
                yield h
    assert n==12346,n

def main(work):
    work=Path(work).resolve();work.mkdir(parents=True,exist_ok=True)
    src=Path(__file__).resolve().parent
    with (work/'g8.txt').open('w') as f:
        for g in gen8():
            masks=[sum(1<<j for j in g[i]) for i in range(8)]
            f.write(' '.join(map(str,masks))+'\n')
    for stage in ['filter','refine']:
        binary=work/stage
        run(['g++','-std=c++20','-O3',str(src/f'nb_d7_nine36_{stage}.cpp'),'-o',str(binary)],check=True)
        run([str(binary),str(work)+'/'],check=True)
    assert (work/'uncertain9.txt').stat().st_size==0
    print('PASS: all simple bridgeless q=9 topologies, all unbounded stub profiles')

if __name__=='__main__':
    if len(sys.argv)>1: main(sys.argv[1])
    else:
        with TemporaryDirectory() as work: main(work)
