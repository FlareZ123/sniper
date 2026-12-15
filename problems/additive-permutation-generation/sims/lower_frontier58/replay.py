"""Exact certificate replay. SMT only proposes lemmas; Lean and RUP check them."""
import argparse,json,pathlib,re,subprocess,sys,concurrent.futures as cf
from frontier_model import build_near,CASES
BASE=pathlib.Path(__file__).resolve().parent
sys.path.insert(0,str(BASE.parent/'three_gap58'))
from theory import cert,genlean,Z3
from rup import CNF
def thin(C,lems):
    z=Z3()
    raw='\n'.join(['(set-option :produce-unsat-cores true)','(set-option :timeout 60000)']+
      [f'(declare-const u{i} Bool)' for i in range(len(C.atoms))]+
      [f'(declare-const {n} Bool)' for n in C.props]+
      ['(assert '+C.fmt(f)+')' for f in C.base]+
      [f'(assert (! {C.fmt(f)} :named thm_{i}))' for i,f in enumerate(lems)]+['(check-sat)'])
    status=z.eval(raw)
    if status!='unsat':raise RuntimeError('Boolean core '+status)
    inds=sorted(set(map(int,re.findall(r'\bthm_(\d+)\b',z.eval('(get-unsat-core)')))));z.close()
    ans=[lems[i] for i in inds];z=Z3();assert z.eval(C.sat_raw(ans))=='unsat';z.close()
    print('theory lemmas',len(lems),'->',len(ans),flush=True);return ans
def check_arithmetic(lp,lean,expected):
    """Kernel-check each arithmetic tautology separately. Boolean validity is
    already checked by the independent RUP-only LRAT verifier.
    This avoids the large monolithic bv_decide elaboration and native axiom."""
    src=lp.read_text()
    header=src[:src.index('theorem boolean_unsat')]
    body=src[src.index('theorem arith0 '):src.index('theorem contradiction ')]
    decls=re.findall(r'^theorem arith\d+ .*?(?=^theorem arith\d+ |\Z)',body,flags=re.M|re.S)
    assert ''.join(decls)==body and len(decls)==expected
    names=[re.match(r'theorem (arith\d+) ',d)[1] for d in decls]
    assert names==[f'arith{i}' for i in range(expected)]
    namespace=re.search(r'^namespace (\w+)
    case,choice=CASES[shape];m=build_near(case,0,den=6,choice=choice)
    inds=json.loads((BASE/'cores.json').read_text())[shape]
    assert len(inds)==len(set(inds)) and all(0<=i<len(m.constraints) for i in inds)
    # Pin original unflattened core and independently check the final contradiction.
    z=Z3();assert z.eval(m.script(timeout=60000,inds=inds))=='unsat';z.close()
    data=m.certificate_input(inds);(out/(shape+'-input.json')).write_text(json.dumps(data))
    C,lems=cert(data);lems=thin(C,lems)
    cnf=CNF(C,lems);lrat=cnf.solve(cadical);_,n=cnf.replay(lrat,False)
    (out/(shape+'.cnf')).write_text(cnf.dimacs());(out/(shape+'.lrat')).write_text(lrat)
    obj=dict(ints=C.ints,props=C.props,atoms=[[[k,int(v)] for k,v in a] for a in C.atoms],base=C.base,lemmas=lems)
    (out/(shape+'.json')).write_text(json.dumps(obj,separators=(',',':')))
    lp=out/(shape+'.lean');lp.write_text(genlean(C,lems,'b'+shape))
    check_arithmetic(lp,lean,len(lems))
    print(f'{shape} PASS core={len(inds)} atoms={len(C.atoms)} theory={len(lems)} CNF={len(cnf.clauses)} RUP={n}',flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--shape',choices=sorted(CASES),required=True);p.add_argument('--out',required=True);p.add_argument('--lean',default='lean');p.add_argument('--cadical',default='cadical');a=p.parse_args()
    out=pathlib.Path(a.out).resolve();out.mkdir(parents=True,exist_ok=True);run(a.shape,out,a.lean,a.cadical)
,header,re.M)[1]
    chunks=lp.parent/(lp.stem+'-chunks')
    chunks.mkdir(exist_ok=True)
    jobs=[]
    for i in range(0,expected,24):
        p=chunks/f'part{i//24:03}.lean'
        ns=names[i:i+24]
        p.write_text(header+''.join(decls[i:i+24])+''.join(f'#print axioms {n}\n' for n in ns)+'end '+namespace+'\n')
        jobs.append((p,len(ns)))
    def check(pn):
        p,n=pn
        result=subprocess.run([lean,str(p)],capture_output=True,text=True,timeout=300)
        log=result.stdout+result.stderr
        p.with_suffix('.log').write_text(log)
        axioms=re.findall(r'depends on axioms: \[(.*?)\]',log,re.S)
        none=log.count('does not depend on any axioms')
        good=all(set(x.strip() for x in a.split(',')) <= {'propext','Classical.choice','Quot.sound'} for a in axioms)
        if result.returncode or not good or len(axioms)+none!=n or 'sorryAx' in log or 'error:' in log:
            raise RuntimeError(f'{p.name} arithmetic replay failed: {log[-4000:]}')
        print(p.name,'PASS',n,flush=True)
        return n
    with cf.ThreadPoolExecutor(max_workers=2) as pool:
        done=sum(pool.map(check,jobs))
    assert done==expected
    print('ALL ARITHMETIC PASS',done,flush=True)
def run(shape,out,lean,cadical):
    case,choice=CASES[shape];m=build_near(case,0,den=6,choice=choice)
    inds=json.loads((BASE/'cores.json').read_text())[shape]
    assert len(inds)==len(set(inds)) and all(0<=i<len(m.constraints) for i in inds)
    # Pin original unflattened core and independently check the final contradiction.
    z=Z3();assert z.eval(m.script(timeout=60000,inds=inds))=='unsat';z.close()
    data=m.certificate_input(inds);(out/(shape+'-input.json')).write_text(json.dumps(data))
    C,lems=cert(data);lems=thin(C,lems)
    cnf=CNF(C,lems);lrat=cnf.solve(cadical);_,n=cnf.replay(lrat,False)
    (out/(shape+'.cnf')).write_text(cnf.dimacs());(out/(shape+'.lrat')).write_text(lrat)
    obj=dict(ints=C.ints,props=C.props,atoms=[[[k,int(v)] for k,v in a] for a in C.atoms],base=C.base,lemmas=lems)
    (out/(shape+'.json')).write_text(json.dumps(obj,separators=(',',':')))
    lp=out/(shape+'.lean');lp.write_text(genlean(C,lems,'b'+shape))
    res=subprocess.run([lean,str(lp)],capture_output=True,text=True,timeout=900);log=res.stdout+res.stderr
    (out/(shape+'.log')).write_text(log)
    if res.returncode or 'sorryAx' in log or 'error:' in log:raise RuntimeError(shape+' Lean failed: '+log[-4000:])
    print(log[-1000:],flush=True);print(f'{shape} PASS core={len(inds)} atoms={len(C.atoms)} theory={len(lems)} CNF={len(cnf.clauses)} RUP={n}',flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--shape',choices=sorted(CASES),required=True);p.add_argument('--out',required=True);p.add_argument('--lean',default='lean');p.add_argument('--cadical',default='cadical');a=p.parse_args()
    out=pathlib.Path(a.out).resolve();out.mkdir(parents=True,exist_ok=True);run(a.shape,out,a.lean,a.cadical)
