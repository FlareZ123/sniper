#!/usr/bin/env python3
"""Regenerate, independently validate, and kernel-check each finite row."""
import os, pathlib, subprocess, re, sys
root=pathlib.Path(__file__).resolve().parent
batch=root/'batches';batch.mkdir(exist_ok=True)
with (root/'MixedUnequal16.lean').open('w') as f:
    subprocess.run([sys.executable,str(root/'generate_mixed16.py')],stdout=f,check=True)
s=(root/'MixedUnequal16.lean').read_text();p=(root/'MixedUnequal16.template.lean').read_text()
env=os.environ.copy();env['LEAN_PATH']=str(batch)+os.pathsep+env.get('LEAN_PATH','')
allowed={'propext','Classical.choice','Quot.sound'}
def run(f,compile=False,expect=1):
    cmd=['lean']+(['-o',str(f.with_suffix('.olean'))] if compile else [])+[str(f)]
    out=subprocess.check_output(cmd,cwd=batch,env=env,stderr=subprocess.STDOUT,text=True)
    ax=[l for l in out.splitlines() if 'depends on axioms:' in l or 'does not depend on any axioms' in l]
    assert len(ax)==expect,out
    for l in ax:
        if 'depends on axioms:' in l:assert set(l.split('[',1)[1].rstrip(']').split(', ')) <= allowed,l
        print(l,flush=True)
base=batch/'MixedBase16.lean'
base.write_text(p+'\n'+'\n'.join('#print axioms '+t for t in ('walk_sound','states_cover','checkPaths_sound','mass_no_medium','medium42','reduction42','residual42','residual43','critical_full'))+'\nend MixedUnequal16\n')
run(base,True,9)
for i in range(19):
    lines=[x for x in s.splitlines() if re.match(fr'(def data{i}_|theorem c{i}_)',x)]
    assert len(lines)==14
    t=re.search(fr'theorem core{i} \{{R.*?(?=\ntheorem core|\n#print axioms)',s,re.S).group(0)
    if i not in (12,18):
        f=batch/f'Core{i}.lean'
        f.write_text(p+'\n'+'\n'.join(lines)+'\n'+t+'\n#print axioms core'+str(i)+'\nend MixedUnequal16\n')
        run(f)
    else:
        for j in range(7):
            lines2=[x for x in lines if re.match(fr'(def data{i}_{j} :|theorem c{i}_{j} :)',x)]
            assert len(lines2)==2
            f=batch/f'T{i}_{j}.lean'
            f.write_text('import MixedBase16\nnamespace MixedUnequal16\nset_option maxRecDepth 8192\nset_option maxHeartbeats 0\n'+'\n'.join(lines2)+f'\n#print axioms c{i}_{j}\nend MixedUnequal16\n')
            run(f,True)
        f=batch/f'Row{i}.lean'
        f.write_text('\n'.join(f'import T{i}_{j}' for j in range(7))+'\nnamespace MixedUnequal16\n'+t+f'\n#print axioms core{i}\nend MixedUnequal16\n')
        run(f)
subprocess.run([sys.executable,str(root/'actual_order16.py')],check=True)
