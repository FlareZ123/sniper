#!/usr/bin/env python3
"""Generate ordinary-kernel Lean certificate chunks from certify_full_degree53.py JSON.
Run lean -o FullDegreeCertBase53.olean FullDegreeCertBase53.lean first,
then LEAN_PATH=<directory of olean> lean generated_file.lean.
"""
import argparse,json
from pathlib import Path

def generate(certs, path, chunk=10):
    out=['import FullDegreeCertBase53','open FullDegreeCert53',
         'set_option maxHeartbeats 0','set_option maxRecDepth 10000','']
    for i in range(0,len(certs),chunk):
        rows=certs[i:i+chunk]; name=f'certs{i//chunk}'
        out.append(f'def {name} : List Cert := [')
        out.append(',\n'.join('  ⟨'+','.join(map(str,row))+'⟩' for row in rows))
        out.append(']')
        out.append(f'theorem {name}_ok : {name}.all check = true := by decide')
        out.append(f'#print axioms {name}_ok')
    out.append(f'def certificateCount : Nat := {len(certs)}')
    Path(path).write_text('\n'.join(out)+'\n')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('json');p.add_argument('output');p.add_argument('--chunk',type=int,default=10)
    a=p.parse_args(); assert a.chunk>0
    rows=json.loads(Path(a.json).read_text()); assert isinstance(rows,list)
    assert all(len(r)==8 and all(isinstance(v,int) and v>=0 for v in r) for r in rows)
    generate(rows,a.output,a.chunk)
