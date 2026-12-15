#!/usr/bin/env python3
"""Regenerate all 29 five-cut classes; verify every excluded CNF with Lean LRAT.
Usage: python replay_cut141.py 5 [output-directory]
Put Lean 4.36.0-rc2 and its bundled cadical on PATH.
"""
import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile
import cut5_general as g
import cut_signature141 as c

assert g.M==5
base=Path(__file__).resolve().parent
def run(out):
    out.mkdir(parents=True,exist_ok=True)
    classes=g.classes()
    assert len(classes)==29 and classes[:3]==((0,0),(0,1),(0,3))
    sat=[]
    for i,adj in enumerate(classes):
        cnf,_=g.make_cnf(adj)
        n,clauses=cnf
        p=out/f'case-{i}.cnf'; q=out/f'case-{i}.lrat'
        c.write_cnf(p,cnf)
        if q.exists():q.unlink()
        t=subprocess.run(['cadical','-q','--lrat','--no-binary',str(p),str(q)],capture_output=True,text=True)
        if t.returncode==10:
            model={int(x) for l in t.stdout.splitlines() if l.startswith('v ') for x in l.split()[1:] if x!='0'}
            assert all(-x not in model for x in model)
            assert all(any(x in model for x in clause) for clause in clauses)
            sat.append(adj)
        elif t.returncode==20:
            # CaDiCaL omits its proof when the input contains an empty clause.
            if not q.exists() or not q.stat().st_size:
                empty=next(j for j,clause in enumerate(clauses,1) if not clause)
                q.write_text(f'{len(clauses)+1} 0 {empty} 0\n')
            subprocess.run(['lean','--run',str(base/'CheckCut141.lean'),str(p),str(q)],check=True)
        else:
            raise RuntimeError(t.stderr)
        print('CASE',i,adj,t.returncode,hashlib.sha256(p.read_bytes()).hexdigest(),flush=True)
        g.clear()
    assert sat==[(0,0),(0,1),(0,3)],sat
    print('PASS 29 classes, 26 LRAT exclusions, 3 checked abstract SAT models',flush=True)

if len(sys.argv)>2:
    run(Path(sys.argv[2]))
else:
    with tempfile.TemporaryDirectory(prefix='cut141-') as d:run(Path(d))
