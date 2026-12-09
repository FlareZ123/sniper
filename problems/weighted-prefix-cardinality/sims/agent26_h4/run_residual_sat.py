"""Run exact SAT certificates for ONLY unresolved root/orientation pairs."""
from residual_sat import *
from roots import roots
from pathlib import Path
import argparse, json, hashlib, subprocess, gzip, time, importlib.metadata
from pysat.solvers import Glucose3

def pending():
    local=json.load(open('closed-local.json'))
    done={int(i):{'row','column'} for vals in local.values() for i in vals}
    prior=json.load(open('prior-ci-48224560765.json'))
    seen=set()
    for s in prior['shards']:
        expected=set(range(220+2*s['shard'],623,16))|set(range(221+2*s['shard'],623,16))
        actual=s['closed']+[r for r,o in s['failed']]+s['missing']
        assert len(actual)==len(set(actual)) and set(actual)==expected and not (seen&expected)
        seen|=expected
        for r in s['closed']:done[r]={'row','column'}
        for r,o in s['failed']:done[r]={'row','column'}-set(o)
    assert seen==set(range(220,623))
    assert sum(len(v)==2 for v in done.values())==500
    return [(i,o) for i in range(623) for o in ('row','column') if o not in done.get(i,set())]

def run(i,o,budget,partitions,out):
    base=list(map(decode,roots[i][0]));B=roots[i][1]
    t=time.monotonic()
    cnf,F,V=enhanced_phase_cnf(base,B,reverse=(o=='column'),partitions=partitions)
    row={'root':i,'orientation':o,'base':roots[i][0],'budget':B,'pool':len(V),'vars':cnf.n,'clauses':len(cnf.C),'bounds':cnf.bounds}
    cbytes=('p cnf %d %d\n'%(cnf.n,len(cnf.C))+''.join(' '.join(map(str,c))+' 0\n' if c else '0\n' for c in cnf.C)).encode()
    row['cnf_sha256']=hashlib.sha256(cbytes).hexdigest()
    cfile=out/f'{i}-{o}.cnf';pfile=out/f'{i}-{o}.drup'
    with Glucose3(bootstrap_with=cnf.C,with_proof=True) as s:
        if budget>0:
            s.conf_budget(budget);ans=s.solve_limited(expect_interrupt=True)
        else:ans=s.solve()
        row['stats']=s.accum_stats()
        if ans is None:
            row['status']='cap';return row
        if ans:
            positive={x for x in s.get_model() if x>0}
            assert all(any((x>0)==(abs(x) in positive) for x in c) for c in cnf.C)
            W=F+[w for k,w in enumerate(V,len(F)+1) if k in positive]
            assert functional(W,2) and sp(['bb']+W)
            assert sum(score(w) for w in W[len(F):])>B
            for a in (1,2):
                assert len({w.count('b') for w in W if w.count('a')==a})==sum(w.count('a')==a for w in W)
            row['status']='SAT_WITNESS';row['words']=['bb']+W
            return row
        proof=s.get_proof() or []
    if not proof or proof[-1].strip()!='0':proof.append('0')
    pbytes=('\n'.join(proof)+'\n').encode()
    cfile.write_bytes(cbytes);pfile.write_bytes(pbytes)
    check=subprocess.run([str(Path(__file__).with_name('rup').resolve()),str(cfile),str(pfile)],capture_output=True,text=True,timeout=300)
    row['check']=check.stdout.strip() if check.returncode==0 else check.stderr.strip()
    row['proof_sha256']=hashlib.sha256(pbytes).hexdigest()
    row['status']='RUP_VERIFIED' if check.returncode==0 and check.stdout.startswith('VERIFIED RUP ') else 'PROOF_REJECTED'
    if row['status']=='RUP_VERIFIED':
        with open(str(pfile)+'.gz','wb') as f:
            with gzip.GzipFile(fileobj=f,mode='wb',mtime=0) as gfile:gfile.write(pbytes)
        pfile.unlink();cfile.unlink() # deterministic CNF regenerated from pinned source
    row['seconds']=round(time.monotonic()-t,3)
    return row

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--shard',type=int,default=0);ap.add_argument('--shards',type=int,default=1)
    ap.add_argument('--root',type=int);ap.add_argument('--orientation',choices=['row','column'])
    ap.add_argument('--budget',type=int,default=500000);ap.add_argument('--partitions',type=int,default=3)
    ap.add_argument('--out',default='sat-results');ap.add_argument('--diagnostics',action='store_true')
    a=ap.parse_args();assert 0<=a.shard<a.shards
    out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
    if a.diagnostics:diagnostics()
    jobs=pending()
    if a.root is not None:jobs=[(a.root,o) for o in ('row','column') if a.orientation is None or o==a.orientation]
    jobs=jobs[a.shard::a.shards]
    print('PYTHON_SAT',importlib.metadata.version('python-sat'),'JOBS',len(jobs),flush=True)
    unresolved=0
    with open(out/'summary.jsonl','a',buffering=1) as f:
        for i,o in jobs:
            try:row=run(i,o,a.budget,a.partitions,out)
            except Exception as exc:row={'root':i,'orientation':o,'status':'ERROR','error':repr(exc)}
            line=json.dumps(row,separators=(',',':'));print(line,flush=True);f.write(line+'\n')
            if row['status']!='RUP_VERIFIED':unresolved+=1
            if row['status']=='SAT_WITNESS':raise SystemExit(2)
    print('UNRESOLVED',unresolved,flush=True)
    return int(bool(unresolved))
if __name__=='__main__':raise SystemExit(main())
