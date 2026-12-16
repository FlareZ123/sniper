#!/usr/bin/env python3
"""Replay 65 literal contradictions with Lean's kernel (no native_decide)."""
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
import hashlib, os, re, shutil, subprocess, sys, tempfile

src=Path(__file__).resolve().parent
w=Path(sys.argv[1] if len(sys.argv)>1 else src/'quadratic-witnesses.txt').resolve()
out=Path(sys.argv[2] if len(sys.argv)>2 else tempfile.mkdtemp(prefix='lean32-')).resolve()
out.mkdir(parents=True,exist_ok=True)
assert hashlib.sha256(w.read_bytes()).hexdigest()=='f22edf9089dab3039aed4b60b266e09cbc0370e401b0b8c219d40b5a61105b60'
for name in ('QuadraticCore32','QuadraticLiteral32'):
    shutil.copyfile(src/(name+'.lean'),out/(name+'.lean'))
subprocess.run([sys.executable,str(src/'gen_witness_lean.py'),str(w),str(out)],check=True)
lean=shutil.which('lean')
assert lean, 'Lean 4.36.0-rc2 must be on PATH'
print(subprocess.check_output([lean,'--version'],text=True).strip(),flush=True)
env=os.environ.copy()
env['LEAN_PATH']=str(out)+(':'+env['LEAN_PATH'] if env.get('LEAN_PATH') else '')
def build(name):
    result=subprocess.run([lean,'-o',name+'.olean',name+'.lean'],cwd=out,env=env,
                          stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    (out/(name+'.log')).write_text(result.stdout)
    assert result.returncode==0,(name,result.stdout)
    assert not re.search(r'declaration uses .sorry.|sorryAx|ofReduceBool|native_decide',result.stdout),(name,result.stdout)
    for line in result.stdout.splitlines():
        if 'depends on axioms:' in line:
            ax=line.split('depends on axioms:',1)[1].strip().strip('[]')
            assert set(x.strip() for x in ax.split(',') if x.strip()) <= {'propext','Classical.choice','Quot.sound'},line
    print(name+': kernel PASS',flush=True)
    return result.stdout
for name in ('QuadraticCore32','QuadraticLiteral32','QuadraticWitnessData32'):
    build(name)
with ThreadPoolExecutor(max_workers=max(1,min(4,int(os.environ.get('SNIPER_JOBS','3'))))) as pool:
    list(pool.map(build,[f'QuadraticWitness32_{i}' for i in range(13)]))
log=build('QuadraticWitnesses32')
assert 'everyWitnessRejected' in log and 'allWitnessesChecked' in log
print(log.strip())
print('PASS: all 65 literal witness systems rejected by Lean kernel; coverage of the branch list remains a compiled result.')
