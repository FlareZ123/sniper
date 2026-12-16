#!/usr/bin/env python3
"""Regenerate checked MDD formulas, audit disjoint coverage, optionally replay LRAT."""
import argparse,csv,hashlib,subprocess,sys
from pathlib import Path
import numpy as np
p=argparse.ArgumentParser();p.add_argument('--replay',action='store_true');p.add_argument('--cadical',default='cadical');p.add_argument('--checker',default='./check107');p.add_argument('--receipts',type=Path,default=Path(__file__).resolve().parent.parent/'im-results/mask20-cores107/mdd-receipts.csv');a=p.parse_args()
def sha(path):
    h=hashlib.sha256()
    with open(path,'rb') as f:
        for b in iter(lambda:f.read(2**20),b''):h.update(b)
    return h.hexdigest()
subprocess.run([sys.executable,'frontier107.py'],check=True)
residual={int(s.split()[0]) for s in Path('remainingafter1.words').read_text().splitlines()};assert len(residual)==43880
I=np.load('interior.npz')['C1'];covered=set();total_actions=0
out=Path('replay107');out.mkdir(exist_ok=True)
for i,r in enumerate(csv.DictReader(open(a.receipts))):
    cnf=str(out/f'{i}.cnf');lrat=str(out/f'{i}.lrat')
    subprocess.run([sys.executable,'mdd107.py',r['target'],r['orbit'],cnf,'--mode',r['mode'],'--slice',r['part']],check=True)
    for f,k in [(cnf,'cnf_sha256'),(cnf+'.words','word_sha256'),(cnf+'.ids','ids_sha256')]:assert sha(f)==r[k],(i,k)
    ids=set(map(int,Path(cnf+'.ids').read_text().splitlines()));assert len(ids)==int(r['nrows']) and ids<=residual and not(covered&ids)
    covered.update(ids);total_actions+=int(r['actions'])
    if a.replay:
        with open(out/f'{i}.log','w') as f:
            s=subprocess.run([a.cadical,'--lrat','--binary',cnf,lrat],stdout=f,stderr=subprocess.STDOUT)
        assert s.returncode==20
        s=subprocess.run([a.checker,cnf,lrat],capture_output=True,text=True)
        assert s.returncode==0 and 'PASS' in s.stdout,(i,s.stdout,s.stderr)
        Path(lrat).unlink()
    Path(cnf).unlink();Path(cnf+'.words').unlink();Path(cnf+'.ids').unlink()
left=residual-covered;orbits={int(I[i]) for i in residual};closed=orbits-{int(I[i]) for i in left}
print('MDD_COVERED',len(covered),'RESIDUAL',len(left),'CLOSED_INTERIOR_ORBITS',len(closed),'CHECKED_ACTIONS_RECEIPTS',total_actions,'replayed',a.replay)
Path('remaining107.ids').write_text(''.join(f'{i}\n' for i in sorted(left)))
