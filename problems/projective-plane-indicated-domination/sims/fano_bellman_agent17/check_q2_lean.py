#!/usr/bin/env python3
"""Rebuild and kernel-check the bounded Fano Bellman certificate bundle."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import resource
import subprocess
import sys
import time

HERE=Path(__file__).resolve().parent
parser=argparse.ArgumentParser()
parser.add_argument('--lean',default='lean')
args=parser.parse_args()
lean=str(Path(args.lean).resolve()) if '/' in args.lean else args.lean
subprocess.run([sys.executable,str(HERE/'generate_q2_lean.py')],check=True)
env=dict(os.environ)
env['LEAN_PATH']=str(HERE)
version=subprocess.check_output([lean,'--version'],text=True).strip()
files=[HERE/'FanoBellmanAgent17'/'Base.lean']
files+=sorted((HERE/'FanoBellmanAgent17').glob('Chunk*.lean'))
files+=[HERE/'FanoBellmanCertificateAgent17.lean']
manifest={'toolchain':version,'certificate_scope':'All 16384 finite Bellman rows; no real-rank formalization',
          'status':'running','modules':[],'axiom_audit':None}
log=[]
log.append(version+'\n')
start=time.monotonic()
for path in files:
    source=path.read_bytes()
    relative=path.relative_to(HERE)
    record={'path':str(relative),'sha256':hashlib.sha256(source).hexdigest(),
            'git_blob':hashlib.sha1(b'blob '+str(len(source)).encode()+b'\0'+source).hexdigest()}
    command=[lean,'-j','1','-R',str(HERE),'-o',str(path.with_suffix('.olean')),str(path)]
    print('Checking',relative,flush=True)
    t=time.monotonic()
    process=subprocess.run(command,cwd=HERE,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    record.update(exit_code=process.returncode,elapsed_seconds=round(time.monotonic()-t,3))
    manifest['modules'].append(record)
    log.append(f'\nMODULE {relative} git_blob={record["git_blob"]} exit={process.returncode}\n')
    log.append(process.stdout)
    print(process.stdout,end='',flush=True)
    if process.returncode:
        manifest['status']='failed'
        (HERE/'fano_bellman_lean.log').write_text(''.join(log))
        (HERE/'fano_bellman_manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
        raise SystemExit(process.returncode)
    if path==files[-1]:
        assert 'depends on axioms:' not in process.stdout
        assert process.stdout.count('does not depend on any axioms')==7
        manifest['axiom_audit']='All seven named theorems have empty axiom dependencies.'
manifest.update(status='PASS',elapsed_seconds=round(time.monotonic()-start,3),
                maxrss_kib=resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss)
(HERE/'fano_bellman_lean.log').write_text(''.join(log))
(HERE/'fano_bellman_manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
print('PASS: all16384 Bellman rows, empty/full and exceptional representative values; no axioms.',flush=True)
