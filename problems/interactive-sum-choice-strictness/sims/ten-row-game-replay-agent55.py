#!/usr/bin/env python3
"""Replay all 2,617 initial partition classes in the ten-row strictness proof.

The earlier local revisions used only safe terminal certificates. Reconstruct
those exact files from the corrected latest source and check Git blob IDs.
The unsound v4 shortcut is never replayed; v5 corrects it, and every affected
partition was rerun on v5. Default runs all disjoint slices; --jobs allows
parallel replay and --check-only checks source IDs, table, and coverage.
"""
import argparse
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib, importlib.util, re, subprocess, tempfile
from functools import lru_cache

def cut(s,first,last):
    a=s.index(first); b=s.index(last,a)
    return s[:a]+s[b:]

def version(s,v):
    if v==5:return s
    assert 1<=v<=3
    s=cut(s,'static const int multi[22][21]=','struct Strategy')
    s=s.replace('b=min(b,multi[t][q-s]);','')
    s=cut(s,'// Independent row selections;','bool win(')
    s=s.replace('independentB(s,rem)||','')
    if v==3:return s
    s=cut(s,'// Two-cover terminal.','bool win(')
    s=s.replace('(twoCover(s,rem)||freeze(s,rem,2))','freeze(s,rem,2)')
    if v==2:return s
    s=cut(s,'bool freezeFree(','bool win(')
    s=s.replace('freezeFree(s,rem)||','')
    s=s.replace('if(kmax==1){for(int i=0;','for(int i=0;')
    s=s.replace('if(test(i,-1))return true;}return false;}for(int i=0;', 'if(test(i,-1))return true;}if(kmax==1)return false;for(int i=0;')
    a=s.index('long long startn=initial_count,startloss=losses,startcalls=calls;');b=s.index('return;}for(int x=min(n,cap);',a)
    s=s[:a]+'''set_strategies(bw);if(q+strategies[0].bound<=budget){++analytic;return;}memo.clear();State s;shared(0,P,0,0,s);peakmemo=max(peakmemo,(long long)memo.size());cerr<<"q="<<q<<" part="<<part_index<<" calls="<<calls<<" losses="<<losses<<'\\n';'''+s[b:]
    return s

HASHES={1:'f8215ca6ab22649d37cf7434c19dd24d2351e3c1',
        2:'128b0ae26d590c3d2ccd376ca971aff8a9923c45',
        3:'427a24cdf70aaf7f2130ab6eed80111886409596',
        5:'66f1b903dd496ec5474e657d2cb9a75e06e45cf9'}
# (q, revision, first partition, last partition)
SLICES=[
 (10,1,1,42),(11,1,1,56),(12,1,1,77),
 (13,2,1,98),(13,3,99,101),
 (14,1,1,124),(14,2,125,131),(14,3,132,135),
 (15,1,1,146),(15,2,147,159),(15,3,160,165),(15,5,166,176),
 (16,1,1,166),(16,2,167,197),(16,3,198,199),(16,5,200,231),
 (17,3,1,217),(17,5,218,297),
 (18,3,1,242),(18,5,243,300),(18,5,301,385),
 (19,3,1,286),(19,5,287,350),(19,5,351,420),(19,5,421,490),
 (20,3,1,337),(20,5,338,410),(20,5,411,480),(20,5,481,550),(20,5,551,627)]
LOWER=[65,69,72,76,80,83,87,91,95,99,103]

def gitsha(s):
    b=s.encode();return hashlib.sha1(f'blob {len(b)}\0'.encode()+b).hexdigest()

@lru_cache(None)
def partitions(n,cap):
    if n==0:return 1
    return sum(partitions(n-x,x) for x in range(1,min(n,cap)+1))

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--jobs',type=int,default=1)
    parser.add_argument('--check-only',action='store_true')
    parser.add_argument('--q',type=int,choices=range(10,21))
    args=parser.parse_args()
    base=Path(__file__).resolve().parent
    src=(base/'aonly10-agent55.cpp').read_text()
    sources={v:version(src,v) for v in HASHES}
    for v,s in sources.items():
        assert gitsha(s)==HASHES[v],(v,gitsha(s))
    for q in range(10,21):
        covered=[i for q0,v,l,h in SLICES if q0==q for i in range(l,h+1)]
        assert covered==list(range(1,partitions(q,q)+1)),q
    a=src.index('static const int multi')
    b=src.index('struct Strategy',a)
    table=[list(map(int,l.split(','))) for l in re.findall(r'\{([0-9,]+)\}',src[a:b])]
    spec=importlib.util.spec_from_file_location('comparison',base/'ten-row-comparison-agent55.py')
    comparison=importlib.util.module_from_spec(spec);spec.loader.exec_module(comparison)
    assert comparison.L10[:11]==LOWER
    assert len(table)==22
    for t in range(1,22):
        for w in range(21):
            assert table[t][w]==min((r-1)*w+int(w*comparison.R(10,t,r)) for r in range(2,5)),(t,w)
    print('PASS: exact source hashes, partition coverage, lower caps, rational terminal table',flush=True)
    if args.check_only:return
    with tempfile.TemporaryDirectory() as td:
        paths={}
        for v,s in sources.items():
            srcpath=Path(td)/f'game{v}.cpp';exe=Path(td)/f'game{v}'
            srcpath.write_text(s)
            subprocess.run(['g++','-O3','-std=c++17',str(srcpath),'-o',str(exe)],check=True)
            paths[v]=exe
        def run(job):
            q,v,l,h=job
            res=subprocess.run([str(paths[v]),str(q),str(q),str(l),str(h)],capture_output=True,text=True,check=True)
            x=list(map(int,res.stdout.strip().split()))
            assert x[:5]==[q,LOWER[q-10]-1,l,h,h-l+1],(job,x)
            assert x[7]==0,(job,x)
            return job,x
        jobs=[j for j in SLICES if args.q is None or j[0]==args.q]
        # All slices are independent. Printing in input order is deterministic.
        with ThreadPoolExecutor(max_workers=args.jobs) as pool:
            result=list(pool.map(run,jobs))
        for job,x in result:print('PASS',job,' '.join(map(str,x)),flush=True)
        print('PASS: all selected partitions won; total partitions',sum(x[4] for _,x in result))

if __name__=='__main__':main()
