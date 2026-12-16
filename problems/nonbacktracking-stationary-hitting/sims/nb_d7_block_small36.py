"""Exact interval-certificate replay for D=7 saturated block credits.
Python 3 + NetworkX + g++ (assertions enabled). q=3..9 by default.
Run python nb_d7_block_small36.py [work-directory] [max-q] (max-q=10 optional).
q=10 is substantially slower; the independent finite LP also covers that order.
"""
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction as F
import sys
import networkx as nx
from nb_d7_nine36 import gen8

def cap_equality():
    rho,lam=F(13127871,95851112),F(13806045,95851112)
    ca,c=F(56,41),F(7,5)
    def ports(a,b):
        rel=ca/(ca+b)
        X=1/(a+6*ca*(1-rel))
        return a*X,b*X*rel
    x,y=ports(ca,c);u,v=ports(F(8,7),F(7,6))
    assert (x,y,u,v)==(F(27,109),F(41,327),F(89,383),F(49,383))
    J=7*(x*u+6*y*v)
    assert J==F(44947,41747)
    assert J-1-7*rho+1-F(1,8)-rho+lam==0

def main(work,Q=9):
    assert 3<=Q<=10
    cap_equality()
    work=Path(work).resolve();work.mkdir(parents=True,exist_ok=True)
    src=Path(__file__).resolve().parent
    expected=[None,None,None,4,11,34,156,1044,12346]
    atlas=nx.graph_atlas_g()
    for q in range(3,min(8,Q)+1):
        graphs=(g for g in atlas if len(g)==q) if q<8 else gen8()
        count=0
        with (work/f'g{q}.txt').open('w') as f:
            for g in graphs:
                f.write(' '.join(str(sum(1<<j for j in g[i])) for i in range(q))+'\n')
                count+=1
        assert count==expected[q]
    binary=work/'block_small'
    run(['g++','-std=c++20','-O3',str(src/'nb_d7_block_small36.cpp'),'-o',str(binary)],check=True)
    for q in range(3,min(9,Q)+1):
        run([str(binary),str(work)+'/',str(q)],check=True)
    if Q==10:
        generator=work/'gen9'
        run(['g++','-std=c++20','-O3',str(src/'nb_d7_block_gen936.cpp'),'-o',str(generator)],check=True)
        run([str(generator),str(work)+'/'],check=True)
        bounds=[0,151277,302554,453831,605107]
        def shard(pair):
            a,b=pair
            run([str(binary),str(work)+'/',str(10),str(a),str(b)],check=True)
            assert (work/f'blockfail10-{a}.txt').stat().st_size==0
        with ThreadPoolExecutor(max_workers=4) as pool:
            list(pool.map(shard,zip(bounds,bounds[1:])))
    print('PASS: all simple biconnected topologies q=3..'+str(Q)+', all actual integer degrees >=7, every entrance')

if __name__=='__main__':
    Q=int(sys.argv[2]) if len(sys.argv)>2 else 9
    if len(sys.argv)>1: main(sys.argv[1],Q)
    else:
        with TemporaryDirectory() as work: main(work,Q)
