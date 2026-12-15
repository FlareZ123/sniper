#!/usr/bin/env python3
"""Regenerate all 44 CNFs and require a checked LRAT proof for each."""
import argparse,concurrent.futures,csv,hashlib,pathlib,re,subprocess,tempfile
from quotient_sat141 import encode
HERE=pathlib.Path(__file__).resolve().parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    p=argparse.ArgumentParser();p.add_argument('--jobs',type=int,default=2);p.add_argument('--time',type=int,default=300);p.add_argument('--cadical',default='cadical');p.add_argument('--lean',default='lean');a=p.parse_args()
    with (HERE.parent/'im-results'/'quotient141-manifest.csv').open() as f:
        rows={(int(r['w']),int(r['allocation']),int(r['roota'])):r for r in csv.DictReader(f)}
    expected={(w,al,r) for al in (147,150,197,207) for w in range(1,5) for r in range(max(0,w-3),min(w,6)+1) if not(w==1 and r==0 or w==2 and r==1)}
    assert set(rows)==expected and len(rows)==44
    assert sum(int(r['actions']) for r in rows.values())==2171642
    with tempfile.TemporaryDirectory(prefix='quotient141-') as td:
        d=pathlib.Path(td)
        def run(j):
            w,al,r=j;stem=d/f'w{w}-a{al}-r{r}';cnf=stem.with_suffix('.cnf');lrat=stem.with_suffix('.lrat')
            c=encode(w,al,r);c.output(cnf);row=rows[j]
            assert len(c.cl)==int(row['clauses']) and sha(cnf)==row['cnf_sha256'],j
            result=subprocess.run([a.cadical,'-q','-t',str(a.time),'--lrat',str(cnf),str(lrat)],capture_output=True,text=True)
            assert result.returncode==20 and lrat.is_file(),(j,result.returncode,result.stdout,result.stderr)
            check=subprocess.run([a.lean,'--run',str(HERE/'VerifyQuot141.lean'),str(cnf),str(lrat)],capture_output=True,text=True,timeout=a.time+300)
            assert check.returncode==0 and 'PASS' in check.stdout,(j,check.stdout,check.stderr)
            for group in re.findall(r'depends on axioms: \[([^\]]*)\]',check.stdout):
                assert set(x.strip() for x in group.split(',') if x.strip())<={'propext','Classical.choice','Quot.sound'},group
            print(j,check.stdout.splitlines()[-1],sha(lrat),flush=True)
            cnf.unlink();lrat.unlink()
        with concurrent.futures.ThreadPoolExecutor(max_workers=a.jobs) as ex:list(ex.map(run,sorted(expected)))
    print('PASS 44 translation-invariant quotient branches')
if __name__=='__main__':main()
