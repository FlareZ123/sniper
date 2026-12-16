#!/usr/bin/env python3
"""Disjoint interior-only orbit LRAT runner. No timeout or failed check is UNSAT."""
from interior35 import anchors
from anchor_sat35 import build,validate
from pathlib import Path
import argparse,hashlib,json,re,subprocess,time

def digest(p):
    h=hashlib.sha256()
    with open(p,'rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()

def main():
    p=argparse.ArgumentParser();p.add_argument('mask',type=int);p.add_argument('shard',type=int);p.add_argument('shards',type=int);p.add_argument('out',type=Path);p.add_argument('--checker',required=True);p.add_argument('--solver',default='cadical');p.add_argument('--seconds',type=int,default=120);p.add_argument('--mode',choices=['hist','hybrid','direct'],default='hybrid');p.add_argument('--limit',type=int,default=6);p.add_argument('--ids',type=int,nargs='*');p.add_argument('--keep',action='store_true');a=p.parse_args()
    assert 0<=a.shard<a.shards and a.seconds>0
    rows,raw,stab=anchors(a.mask);a.out.mkdir(parents=True,exist_ok=True)
    parent=a.out/'interior.words';parent.write_text(''.join(x+'\n' for x in rows))
    h=digest(parent);print('PARENT35',a.mask,raw,stab,len(rows),h,flush=True)
    selection=[(int(i),w) for i,w in (x.split() for x in rows)][a.shard::a.shards]
    if a.ids is not None:selection=[(i,w) for i,w in selection if i in a.ids]
    receipts=[];unknown=[]
    for i,w in selection:
        tag=f'{a.mask}-{i}-{a.mode}-{a.limit}';cnf=a.out/(tag+'.cnf');lrat=a.out/(tag+'.lrat');log=a.out/(tag+'.solver.log');clog=a.out/(tag+'.checker.log')
        q=build([w],a.mask,a.mode,a.limit);q.write(cnf)
        r=dict(mask=a.mask,id=i,word=w,parent_sha256=h,mode=a.mode,limit=a.limit,vars=q.n,clauses=len(q.cl),cnf_sha256=digest(cnf))
        start=time.monotonic()
        with open(log,'w') as f:s=subprocess.run([a.solver,'--lrat','--binary','-t',str(a.seconds),str(cnf),str(lrat)],stdout=f,stderr=subprocess.STDOUT)
        r['solver_exit']=s.returncode
        if s.returncode==20:
            r['lrat_sha256']=digest(lrat)
            try:
                c=subprocess.run([a.checker,str(cnf),str(lrat)],capture_output=True,text=True,timeout=300)
                clog.write_text(c.stdout+c.stderr);r['checker_exit']=c.returncode
                if c.returncode==0 and 'PASS:' in c.stdout:r['actions']=int(re.search(r'actions=(\d+)',c.stdout).group(1))
            except subprocess.TimeoutExpired:r['checker_exit']='timeout'
        elif s.returncode==10:
            x={int(t) for line in log.read_text().splitlines() if line.startswith('v ') for t in line.split()[1:]};witness=''.join(str(next(c for c in range(3) if 3*v+c+1 in x)) for v in range(100))
            validate(witness,a.mask);assert all(c=='-' or c==d for c,d in zip(w,witness));r['witness']=witness
        r['seconds']=round(time.monotonic()-start,3)
        if 'actions' in r:receipts.append(r);print('CERT35',json.dumps(r,sort_keys=True),flush=True)
        else:unknown.append(r);print('UNKNOWN35',json.dumps(r,sort_keys=True),flush=True)
        (a.out/'receipts.json').write_text(json.dumps(receipts,sort_keys=True,indent=2)+'\n')
        (a.out/'unknown.json').write_text(json.dumps(unknown,sort_keys=True,indent=2)+'\n')
        if not a.keep:cnf.unlink(missing_ok=True);lrat.unlink(missing_ok=True);log.unlink(missing_ok=True);clog.unlink(missing_ok=True)
    assert len(receipts)+len(unknown)==len(selection)
    print('END35',a.mask,a.shard,a.shards,'checked',len(receipts),'unknown',len(unknown),'actions',sum(r['actions'] for r in receipts),flush=True)
if __name__=='__main__':main()
