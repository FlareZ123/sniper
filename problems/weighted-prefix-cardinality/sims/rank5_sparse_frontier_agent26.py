"""Sparse singleton-b H5 search with exact certificates and explicit frontier.
Run from sims/ with Python, scipy, numpy and C++17; no solver oracle is trusted.
Optional degree list restricts the finite inequalities to those degrees.
Optional case JSON [ids,j,S,budget] runs just that exact finite obligation.
"""
from rank5_singleton_replay_agent26 import *
from rank5_candidate_pressure_agent26 import augment,solve as poolsolve
import argparse,json

def init2(exe):
    global graph
    dual.SPARSE=True
    graph=subprocess.Popen([exe],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)

def job(case):
    start=time.monotonic();st=Counter();method='root'
    result=dual.solve(case,graph,rounds=10);ok=result[0]
    if not ok:
        method='pool_root';ok=augment(case,result,True)[0]
    if not ok:
        method='branch';ok=dual.branch(case,graph,stats=st,maxdepth=40,maxnodes=3000)
    if not ok:
        method='pool_branch';original=dual.solve;dual.solve=poolsolve
        try:ok=dual.branch(case,graph,stats=st,maxdepth=80,maxnodes=30000)
        finally:dual.solve=original
    return {'case':case,'pass':ok,'method':method,'stats':dict(st),'seconds':time.monotonic()-start}

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--degrees',default='1,2,3,4,5,6,7');ap.add_argument('--workers',type=int,default=3);ap.add_argument('--case');ap.add_argument('--log',default='rank5_sparse_frontier.jsonl');args=ap.parse_args()
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'rank5');subprocess.run(['g++','-std=c++17','-O2',str(Path(__file__).with_name('rank5_singleton_graph_agent26.cpp')),'-o',exe],check=True)
        cases=[json.loads(args.case)] if args.case else [case for case in screen(exe,True) if case[2] in set(map(int,args.degrees.split(',')))]
        stats=Counter();fail=[]
        with mp.Pool(args.workers,initializer=init2,initargs=(exe,)) as p,open(args.log,'w') as f:
            for z in p.imap_unordered(job,cases,chunksize=1):
                f.write(json.dumps(z)+'\n');f.flush();stats[z['method'],z['pass']]+=1
                if not z['pass']:fail.append(z['case']);print('UNRESOLVED',z['case'],flush=True)
        print('TOTAL',dict(stats),'unresolved',fail,flush=True)
        assert not fail,fail
if __name__=='__main__':main()
