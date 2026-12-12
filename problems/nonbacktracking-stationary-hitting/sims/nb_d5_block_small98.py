"""Exact topology and degree-box replay for D=5, q=3..9.
Requires NetworkX and g++ with signed 128-bit integer support.
Adapted from A36's D=7 block certificate. Do not compile with -DNDEBUG.
"""
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
from fractions import Fraction as F
from collections import defaultdict
from itertools import combinations
import networkx as nx
import re,sys

def write_graphs(gs,path):
    with path.open('w') as f:
        for g in gs:
            f.write(' '.join(str(sum(1<<j for j in g[i])) for i in range(len(g)))+'\n')

def gen8(atlas):
    buckets=defaultdict(list)
    candidates=0
    for h in atlas:
        if len(h)!=7: continue
        d=dict(h.degree());mn=min(d.values())
        for p in range(mn+2):
            for ns in combinations(range(7),p):
                if any(d[i]+(i in ns)<p for i in range(7)): continue
                g=h.copy();g.add_node(7);g.add_edges_from((7,i) for i in ns)
                candidates+=1
                bucket=buckets[nx.weisfeiler_lehman_graph_hash(g)]
                if not any(nx.is_isomorphic(g,b) for b in bucket):bucket.append(g)
    gs=[g for b in buckets.values() for g in b]
    assert candidates==29755 and len(gs)==12346
    return gs

def equality():
    rho,lam=F(572127,3070210),F(1884041,9210630)
    ca=F(30,19)
    def ports(a,b):
        rel=ca/(ca+b)
        X=1/(a+4*ca*(1-rel))
        return a*X,b*X*rel
    x,y=ports(ca,F(5,3));u,v=ports(F(6,5),F(5,4))
    assert (x,y,u,v)==(F(37,113),F(19,113),F(43,143),F(25,143))
    J=5*(x*u+4*y*v)
    assert J==F(17455,16159)
    assert J-1-5*rho+1-F(1,6)-rho+lam==0

def main(work,Q):
    assert 3<=Q<=9
    equality()
    work=Path(work).resolve();work.mkdir(parents=True,exist_ok=True)
    atlas=nx.graph_atlas_g()
    counts={3:4,4:11,5:34,6:156,7:1044,8:29755,9:605107}
    for q in range(3,min(7,Q)+1):
        gs=[g for g in atlas if len(g)==q]
        assert len(gs)==counts[q]
        write_graphs(gs,work/f'g{q}.txt')
    if Q==9:write_graphs(gen8(atlas),work/'g8.txt')
    binary=work/'small5'
    run(['g++','-std=c++20','-O3',str(Path(__file__).with_name('nb_d5_block_small98.cpp')),'-o',str(binary)],check=True)
    for q in range(3,Q+1):
        shards=[(0,3000),(3000,4500),(4500,7500),(7500,12346)] if q==9 else [(0,2147483647)]
        total=eq=0
        for a,b in shards:
            proc=run([str(binary),str(work)+'/',str(q),str(a),str(b)],capture_output=True,text=True,check=True)
            print(proc.stderr,end='')
            row=proc.stderr.strip().splitlines()[-1]
            stats={k:int(v) for k,v in re.findall(r'(\w+)=(\d+)',row)}
            assert stats['q']==q and stats['fail']==0
            assert (work/f'blockfail{q}-{a}.txt').stat().st_size==0
            total+=stats['all'];eq+=stats['equality']
        assert total==counts[q] and eq==(6 if q==6 else 0)
    print('PASS: q=3..'+str(Q)+', all integer actual degrees >= max(5,p), all entrances')

if __name__=='__main__':
    Q=int(sys.argv[2]) if len(sys.argv)>2 else 9
    if len(sys.argv)>1: main(sys.argv[1],Q)
    else:
        with TemporaryDirectory() as work:main(work,Q)
