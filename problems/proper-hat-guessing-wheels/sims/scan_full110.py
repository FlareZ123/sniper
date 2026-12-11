#!/usr/bin/env python3
import concurrent.futures,subprocess,sys,os,json,re,hashlib,time,itertools,argparse
from pathlib import Path
from full110 import CORES,build,graph
CADICAL=os.environ.get('CADICAL','cadical');LEAN=os.environ.get('LEAN','lean')
HERE=Path(__file__).resolve().parent

def check_model(E,C,log):
    vals={int(x) for l in log.splitlines() if l.startswith('v ') for x in l[2:].split() if int(x)>0}
    for cl in C.cl:assert any((x>0)==(abs(x) in vals) for x in cl)
    T={}
    for k,x in C.names.items():
        if k[0] in ('F','T','M') and x in vals:
            assert k[:-1] not in T;T[k[:-1]]=k[-1]
    def hit(h,w):
        a,b,c,d,e=w
        return T['F',0,h,b]==a or T['T',0,h,a,c]==b or T['M',h,b,d]==c or T['T',1,h,e,c]==d or T['F',1,h,d]==e
    n=0
    for h,k in E:
        D=[a for a in range(10) if a not in (h,k)]
        for w in itertools.product(D,repeat=5):
            if any(a==b for a,b in zip(w,w[1:])):continue
            assert hit(h,w) or hit(k,w),(h,k,w);n+=1
    return n,T

def run(sig,out,limit,mode,seed,overlap):
    p=out/sig.replace(',','_').replace(' ','_');E=graph(sig) if ',' in sig else [tuple(map(int,e)) for e in sig.split()];C=build(E,mode,True,True,overlap,True);cnf=p.with_suffix('.cnf');lrat=p.with_suffix('.lrat');C.write(cnf)
    start=time.monotonic();rec=dict(signature=sig,edges=E,vars=len(C.names),clauses=len(C.cl),seed=seed,mode=mode,overlap=overlap)
    def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
    r=subprocess.run([CADICAL,'-q',f'--seed={seed}','--lrat','-t',str(limit),str(cnf),str(lrat)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    p.with_suffix('.log').write_text(r.stdout)
    rec['solver_exit']=r.returncode;rec['seconds']=round(time.monotonic()-start,2)
    if r.returncode==20:
        q=subprocess.run([LEAN,'--error=hasSorry','--run',str(HERE/'P5GlobalCheck110.lean'),str(cnf),str(lrat)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,timeout=600)
        rec['checker_exit']=q.returncode;rec['checker_log']=q.stdout[-1000:];m=re.search(r'PASS (\d+) clauses (\d+) actions',q.stdout)
        if q.returncode==0 and m:
            rec.update(status='PASS',actions=int(m[2]),cnf=sha(cnf),lrat=sha(lrat));lrat.unlink();cnf.unlink()
        else:rec['status']='UNCHECKED_UNSAT'
    elif r.returncode==10 and mode=='full':
        n,T=check_model(E,C,r.stdout);rec.update(status='SAT_CHECKED',worlds=n);p.with_suffix('.table.json').write_text(json.dumps({'edges':E,'table':[[list(k),v] for k,v in sorted(T.items())]},separators=(',',':'))+'\n');lrat.unlink();cnf.unlink()
    elif r.returncode==10:rec['status']='SAT_RELAXATION';lrat.unlink();cnf.unlink()
    else:rec['status']='UNKNOWN';lrat.unlink(missing_ok=True);cnf.unlink(missing_ok=True)
    p.with_suffix('.json').write_text(json.dumps(rec,indent=2)+'\n');print(json.dumps(rec),flush=True);return rec

def main():
    p=argparse.ArgumentParser();p.add_argument('--out',required=True,type=Path);p.add_argument('--limit',type=int,default=300);p.add_argument('--jobs',type=int,default=3);p.add_argument('--seed',type=int,default=0);p.add_argument('--mode',choices=['full','coupled'],default='full');p.add_argument('--overlap',action='store_true');p.add_argument('cases',nargs='*');a=p.parse_args();a.out.mkdir(exist_ok=True,parents=True)
    with concurrent.futures.ThreadPoolExecutor(a.jobs) as ex:rs=list(ex.map(lambda s:run(s,a.out,a.limit,a.mode,a.seed,a.overlap),a.cases or CORES))
    print('TOTAL',len(rs),'checked',sum(r['status']=='PASS' for r in rs),'SAT',sum(r['status']=='SAT_CHECKED' for r in rs),'actions',sum(r.get('actions',0) for r in rs),flush=True)
if __name__=='__main__':main()
