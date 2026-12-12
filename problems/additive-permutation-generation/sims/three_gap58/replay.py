"""Rebuild the 19 certificates and check both arithmetic and propositional parts.
Requires Python 3.10+, libz3.so.4, Lean 4.36.0-rc2 with bundled cadical.
No fixed finite bound on the integer variables is imposed.
"""
import argparse,concurrent.futures as cf,itertools as it,json,os,pathlib,subprocess,sys
from model import model
from theory import cert,genlean
from rup import CNF
BASE=pathlib.Path(__file__).resolve().parent
PATS=list(it.product([0,1],repeat=3))
MAXP=[[p for p in PATS if sum(p)%2==j] for j in [0,1]]+[[p,tuple(1-v for v in p)] for p in PATS[:4]]
BRANCHES=[(0,j,None) for j in range(6)]+[(1,j,None) for j in range(1,6)]+[(1,0,e) for e in it.product([0,1],repeat=3)]
def branchname(b):
 c,p,e=b;return f'c{c}p{p}e'+('none' if e is None else ''.join(map(str,e)))
def run(b,cores,out,lean,cadical):
 c,p,e=b;name=branchname(b);S=model(c,MAXP[p],extra=1,ext=e)
 C,lems=cert(dict(decs=S.d,defs=S.defs,asserts=S.a,core=cores[name]))
 cnf=CNF(C,lems);lrat=cnf.solve(cadical);_,n=cnf.replay(lrat,False)
 (out/(name+'.cnf')).write_text(cnf.dimacs());(out/(name+'.lrat')).write_text(lrat)
 obj=dict(ints=C.ints,props=C.props,atoms=[[[k,int(v)] for k,v in a] for a in C.atoms],base=C.base,lemmas=lems)
 (out/(name+'.json')).write_text(json.dumps(obj,separators=(',',':')))
 lp=out/(name+'.lean');lp.write_text(genlean(C,lems,name));res=subprocess.run([lean,str(lp)],capture_output=True,text=True,timeout=180)
 log=res.stdout+res.stderr;(out/(name+'.log')).write_text(log)
 if res.returncode or 'sorryAx' in log or 'error:' in log:raise RuntimeError(name+' Lean failed: '+log[-2000:])
 # The native Boolean evaluation axiom is explicitly disclosed, and the same
 # Boolean implication has separately passed the exact RUP checker above.
 print(f'{name} PASS core={len(cores[name])} atoms={len(C.atoms)} theory={len(lems)} CNF={len(cnf.clauses)} RUP={n}',flush=True)
 return name
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--lean',default='lean');p.add_argument('--cadical',default='cadical');p.add_argument('--out',default='generated');p.add_argument('--jobs',type=int,default=4);p.add_argument('--branch',action='append');a=p.parse_args()
 out=pathlib.Path(a.out).resolve();out.mkdir(parents=True,exist_ok=True);cores=json.loads((BASE/'cores.json').read_text());assert set(cores)==set(map(branchname,BRANCHES))
 bs=[b for b in BRANCHES if not a.branch or branchname(b) in a.branch];assert bs
 with cf.ThreadPoolExecutor(max_workers=a.jobs) as pool:list(pool.map(lambda b:run(b,cores,out,a.lean,a.cadical),bs))
 print(f'PASS {len(bs)}/{len(BRANCHES)} branches')
