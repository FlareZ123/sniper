#!/usr/bin/env python3
"""Generate and kernel-check the modular Hessian/inverse certificate.
Usage: python3 replay_grid8_review97.py [lean-executable]
All generated files live in a temporary directory.
"""
import json,os,subprocess,sys,tempfile
from pathlib import Path
from verify_grid8_review97 import main
data=main()
here=Path(__file__).resolve().parent
template=(here/'Grid8Review97.lean').read_text()
assert template.endswith('end Grid8Review97\n')
def literal(x):return json.dumps(x,separators=(',',':'))
base=template.removesuffix('end Grid8Review97\n')+'\n'
for name,key in [('pts','pts'),('rows','matrix'),('inverseT','inverseT')]:
    base+=f'def {name} : List (List Int) := {literal(data[key])}\n'
base+='def rowProd (a : List Int) : List Int := inverseT.map fun b => md ((List.zipWith (· * ·) a b).foldl (· + ·) 0)\nend Grid8Review97\n'
with tempfile.TemporaryDirectory() as td:
    dest=Path(td)
    lean=sys.argv[1] if len(sys.argv)>1 else 'lean'
    env=dict(os.environ,LEAN_PATH=td)
    (dest/'Grid8Review97Base.lean').write_text(base)
    subprocess.run([lean,'-o','Grid8Review97Base.olean','Grid8Review97Base.lean'],cwd=td,env=env,check=True)
    for k in range(12):
        src='import Grid8Review97Base\nnamespace Grid8Review97\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'
        names=[]
        for j in range(6):
            i=(k%6)*6+j
            if k<6:
                name=f'matrixRow{i}'
                stmt=f'pairs.map (fun (i,j) => hess pts[{i}]! i j) = rows[{i}]!'
            else:
                name=f'inverseRow{i}'
                stmt=f'rowProd rows[{i}]! = {literal([int(i==j) for j in range(36)])}'
            src+=f'theorem {name} : {stmt} := by decide +kernel\n'
            names.append(name)
        src+=''.join(f'#print axioms {n}\n' for n in names)+'end Grid8Review97\n'
        fn=f'Grid8Review97Chunk{k}.lean'
        (dest/fn).write_text(src)
        subprocess.run([lean,fn],cwd=td,env=env,check=True)
print('PASS: 8 scalar declarations and 72 exact kernel row checks')
