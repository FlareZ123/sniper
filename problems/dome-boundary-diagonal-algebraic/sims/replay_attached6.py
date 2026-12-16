"""Reproduce the exact committed I=7 exclusions; no timeouts or failed candidates count.
Run in this directory after python inner_census6.py 3. Requires SymPy.
"""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import subprocess,sys

rows=[s.split() for s in Path('inner_attached6.tsv').read_text().splitlines() if s.strip() and not s.startswith('#')]
assert len(rows)==len({(r[1],r[2]) for r in rows})

def check(r):
    method,a,j,p,*params,N,T=r
    script={'path':'inner_paths6.py','ref':'inner_reflect6.py','lens':'inner_lens6.py'}[method]
    result=subprocess.run([sys.executable,script,a,j,*params,p],capture_output=True,text=True,check=True)
    goal='PASS '+ ' '.join([a,j,p,*params,N,T])+' '
    assert any(line.startswith(goal) for line in result.stdout.splitlines()),(r,result.stdout)
    return ' '.join(r)

with ThreadPoolExecutor(max_workers=4) as ex:
    for r in ex.map(check,rows):print('PASS',r,flush=True)
print('TOTAL',len(rows),16*len(rows),sum(int(r[-2]) for r in rows),sum(int(r[-1]) for r in rows))
