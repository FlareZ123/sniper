#!/usr/bin/env python3
"""Replay the literal finite declarations in separate Lean processes.
Requires Lean 4.36.0-rc2 (Std only), no native_decide or sorry."""
import os, shutil, subprocess, tempfile
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor

src=Path(__file__).resolve().parent
names=['Order4Fisk110','Order4Scalar110','Order4Identities110','Order4Phase110','Order4MultiplierScalar110']
with tempfile.TemporaryDirectory(prefix='fisk4lean-') as tmp:
    d=Path(tmp); env=dict(os.environ,LEAN_PATH=str(d))
    for n in names: shutil.copyfile(src/(n+'.lean'),d/(n+'.lean'))
    def check(file, compile=False):
        cmd=['lean']+(['-o',file.stem+'.olean'] if compile else [])+[file.name]
        r=subprocess.run(cmd,cwd=d,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True,check=True)
        assert 'sorryAx' not in r.stdout and 'ofReduceBool' not in r.stdout
        print(file.name,r.stdout.strip(),flush=True)
    check(d/'Order4Fisk110.lean',True)
    check(d/'Order4Scalar110.lean',True)
    for n in names[2:]: check(d/(n+'.lean'))
    pre='import Order4Fisk110\nopen Order4Fisk110\nset_option maxRecDepth 200000\nset_option maxHeartbeats 0\n'
    batch=[]
    for n in range(1,100):
        p=d/f'f{n:02}.lean';p.write_text(pre+f'theorem finite{n} : finiteOK {n} = true := by decide\n#print axioms finite{n}\n');batch.append(p)
    for i in range(10,100,10):
        p=d/f'g{i}.lean'
        p.write_text(pre+''.join(f'theorem grid{j} : rowOK {j} = true := by decide\n#print axioms grid{j}\n' for j in range(i,i+10)));batch.append(p)
    # 2 concurrent jobs is suitable for the 4 GiB local runtime.
    with ThreadPoolExecutor(max_workers=2) as pool:
        list(pool.map(check,reversed(batch)))
    print('PASS 99 finite degrees, 90 rows (1620 boxes), scalar, phase and algebraic identities')
