"""Replay the exact order-ten saturated D=5 block certificate.
Run with assertions enabled; needs ~0.5 GB temporary storage and 4 workers
by default. Same integer acceptance tests as the q<=9 certificate.
"""
from pathlib import Path
from subprocess import run
from concurrent.futures import ThreadPoolExecutor
from tempfile import TemporaryDirectory
import hashlib,sys,re
import networkx as nx
from nb_d5_block_small98 import gen8,write_graphs,equality

def main(work,workers=4):
    work=Path(work).resolve();work.mkdir(parents=True,exist_ok=True)
    src=Path(__file__).parent
    equality()
    write_graphs(gen8(nx.graph_atlas_g()),work/'g8.txt')
    for exe,file in [('gen9','nb_d5_gen9_98.cpp'),('canon10','nb_d5_canon10_98.cpp'),('small5','nb_d5_block_small98.cpp')]:
        run(['g++','-std=c++20','-O3',str(src/file),'-o',str(work/exe)],check=True)
    run([str(work/'gen9'),str(work)+'/'],check=True)
    run([str(work/'canon10'),str(work)+'/'],check=True)
    n=9743542
    assert (work/'g10bicon.bin').stat().st_size==8*n
    # Generator and verifier both use native uint64_t; hash is for little-endian replay.
    if sys.byteorder=='little':
        assert hashlib.sha256((work/'g10bicon.bin').read_bytes()).hexdigest()=='892ab59ca6a6137a671dd3f7e319253edc348cebf067614913ac563290e3c99e'
    bounds=[n*i//workers for i in range(workers+1)]
    def shard(ab):
        a,b=ab
        p=run([str(work/'small5'),str(work)+'/','10',str(a),str(b),'direct'],capture_output=True,text=True,check=True)
        print(p.stderr.strip().splitlines()[-1],flush=True)
        d={k:int(v) for k,v in re.findall(r'(\w+)=(\d+)',p.stderr.strip().splitlines()[-1])}
        assert d['all']==b-a and d['graph']==b-a and d['fail']==d['equality']==0
        assert (work/f'blockfail10-{a}.txt').stat().st_size==0
        return d
    with ThreadPoolExecutor(max_workers=workers) as pool:
        out=list(pool.map(shard,zip(bounds,bounds[1:])))
    totals={k:sum(d[k] for d in out) for k in ('all','boxes','split','solves','fail','equality')}
    assert totals['all']==n and totals['fail']==totals['equality']==0
    print('PASS',totals)

if __name__=='__main__':
    workers=int(sys.argv[2]) if len(sys.argv)>2 else 4
    assert 1<=workers<=32
    if len(sys.argv)>1: main(sys.argv[1],workers)
    else:
        with TemporaryDirectory() as work:main(work,workers)
