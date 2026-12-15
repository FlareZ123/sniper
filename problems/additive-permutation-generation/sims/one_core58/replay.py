"""Prove the selected necessary conditions inconsistent, symbolically.
Reuse three_gap58's integer atom compiler, Lean omega replay and RUP verifier.
"""
import argparse,json,pathlib,subprocess,sys
from model import build
BASE=pathlib.Path(__file__).resolve().parent
sys.path.insert(0,str(BASE.parent/'three_gap58'))
from theory import cert,genlean,Z3
from rup import CNF
def run(shape,out,lean,cadical):
    m=build(tuple(map(int,shape)),0)
    cores=json.loads((BASE/'cores.json').read_text())
    inds=cores[shape]
    assert len(inds)==len(set(inds)) and all(0<=i<len(m.constraints) for i in inds)
    z=Z3()
    assert z.eval(m.script(timeout=60000,inds=inds))=='unsat'
    z.close()
    print(shape,'original core UNSAT',len(inds),'of',len(m.constraints),flush=True)
    data=m.certificate_input(inds)
    (out/(shape+'-input.json')).write_text(json.dumps(data))
    C,lems=cert(data)
    cnf=CNF(C,lems)
    lrat=cnf.solve(cadical)
    _,n=cnf.replay(lrat,False)
    (out/(shape+'.cnf')).write_text(cnf.dimacs())
    (out/(shape+'.lrat')).write_text(lrat)
    obj=dict(ints=C.ints,props=C.props,atoms=[[[k,int(v)] for k,v in a] for a in C.atoms],base=C.base,lemmas=lems)
    (out/(shape+'.json')).write_text(json.dumps(obj,separators=(',',':')))
    lp=out/(shape+'.lean');lp.write_text(genlean(C,lems,'b'+shape))
    res=subprocess.run([lean,str(lp)],capture_output=True,text=True,timeout=600)
    log=res.stdout+res.stderr
    (out/(shape+'.log')).write_text(log)
    if res.returncode or 'sorryAx' in log or 'error:' in log:
        raise RuntimeError(shape+' Lean failed: '+log[-4000:])
    print(log[-1000:],flush=True)
    print(f'{shape} PASS core={len(inds)} atoms={len(C.atoms)} theory={len(lems)} CNF={len(cnf.clauses)} RUP={n}',flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--shape',choices=['322','332','333'],required=True)
    p.add_argument('--out',required=True)
    p.add_argument('--lean',default='lean')
    p.add_argument('--cadical',default='cadical')
    a=p.parse_args()
    out=pathlib.Path(a.out).resolve();out.mkdir(parents=True,exist_ok=True)
    run(a.shape,out,a.lean,a.cadical)
