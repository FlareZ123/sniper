#!/usr/bin/env python3
import argparse, concurrent.futures, pathlib, re, subprocess, tempfile, time, sys
p=argparse.ArgumentParser()
p.add_argument('--classes',default='cover5classes.out')
p.add_argument('--encoder',default='./ternary-cnf')
p.add_argument('--solver',default='cadical')
p.add_argument('--jobs',type=int,default=3)
p.add_argument('--limit',type=int,default=90)
p.add_argument('--ranks',default='6,7,8')
p.add_argument('--indices',default='')
p.add_argument('--keep',default='')
p.add_argument('--workdir',default='/tmp')
a=p.parse_args()
ranks=set(map(int,a.ranks.split(',')))
indices=set(map(int,a.indices.split(','))) if a.indices else set()
cases=[]
for i,line in enumerate(pathlib.Path(a.classes).read_text().splitlines()):
    m=re.fullmatch(r'solution rank (\d+): ([0-9,]+) L=\d+ comp=\d+',line)
    if not m: raise ValueError(line)
    d=int(m[1]); cols=m[2].strip(',').split(',')
    assert len(cols)==d
    if d in ranks and (not indices or i in indices): cases.append((i,d,cols))
if not cases: raise ValueError('no cases selected')
def run(c):
    i,d,cols=c;t=time.monotonic()
    with tempfile.TemporaryDirectory(dir=a.workdir,prefix=f'cover-{i}-') as td:
        cnf=td+'/case.cnf';cert=td+'/case.lrat'
        print('begin',i,d,flush=True)
        e=subprocess.run([a.encoder,'cnf',cnf,*cols],capture_output=True,text=True,timeout=90)
        if e.returncode: return i,d,'ENCODER_ERROR',e.stderr.strip()
        s=subprocess.run([a.solver,'--lrat','-q','-t',str(a.limit),cnf,cert],capture_output=True,text=True,timeout=a.limit+90)
        if s.returncode==20:
            v=subprocess.run([a.encoder,'check',cert,*cols],capture_output=True,text=True,timeout=240)
            if v.returncode==0 and 'LRAT VERIFIED' in v.stdout:
                if a.keep:
                    import shutil
                    pathlib.Path(a.keep).mkdir(exist_ok=True,parents=True)
                    shutil.copyfile(cert,f'{a.keep}/{i}.lrat')
                return i,d,'VERIFIED',v.stdout.strip(),round(time.monotonic()-t,2)
            return i,d,'CHECK_ERROR',v.stdout.strip(),v.stderr.strip()
        if s.returncode==10:
            out=pathlib.Path(a.keep or a.workdir)/f'cover5-sat-{i}.txt'
            out.write_text(s.stdout)
            return i,d,'SAT',str(out)
        if s.returncode==0: return i,d,'UNKNOWN',round(time.monotonic()-t,2)
        return i,d,'SOLVER_ERROR',s.returncode,s.stderr.strip()
with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as ex:
    fs={ex.submit(run,c):c for c in sorted(cases,key=lambda c:(c[1],c[0]))}
    results=[]
    for f in concurrent.futures.as_completed(fs):
        try: r=f.result()
        except Exception as e: r=(*fs[f][:2],'ERROR',repr(e))
        print('end',*r,flush=True);results.append(r)
from collections import Counter
print('SUMMARY',sorted(Counter((r[1],r[2]) for r in results).items()),flush=True)
sys.exit(0 if all(r[2]=='VERIFIED' for r in results) else 1)
