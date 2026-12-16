#!/usr/bin/env python3
"""Generate and kernel-check the complete central binary-shape sieve.

Usage: python3 q12-central-kernel-agent21.py --lean /path/to/lean --workers 3
The generated Lean files and compiled modules are kept in --build.
No external data, mathlib, or native_decide. Every row has an individual
kernel proof; a balanced range-join theorem proves exact interval coverage.
"""
import argparse
import concurrent.futures
import os
from pathlib import Path
import shutil
import subprocess
import time

CORE = 'Q12CentralKernelAgent21'
NS = 'Q12A21Central'
END = 1680


def join(terms):
    if len(terms) == 1:
        return terms[0]
    m = len(terms)//2
    return f'(row_join {join(terms[:m])} {join(terms[m:])})'


def chunk_source(a, b):
    # Half-open interval [a,b).
    rows = '\n'.join(f'private theorem row_{n} : checkRow {n} = true := by decide' for n in range(a,b))
    tree = join([f'(row_single row_{n})' for n in range(a,b)])
    return f'''import {CORE}
namespace {NS}
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000
{rows}
theorem rows_{a}_{b} : RowOK {a} {b} := {tree}
#print axioms rows_{a}_{b}
end {NS}
'''


def all_source(chunks):
    imports = '\n'.join(f'import Q12A21Rows{a}To{b}' for a,b in chunks)
    tree = join([f'rows_{a}_{b}' for a,b in chunks])
    return f'''{imports}
namespace {NS}
theorem all_rows : RowOK 1 {END+1} := {tree}

theorem central_shape_certificate (L j : Nat) (lo : 1 <= L) (hi : L <= {END}) (hj : j <= L)
    (H : Necessary (2^L+2^j-1)) : (2^L+2^j-1) ∈ [2,3,4,5,8,9,11,23,32,39] := by
  have hh := shape_from_row (all_rows L lo (by omega)) hj H
  simpa [allowed] using hh

#print axioms all_rows
#print axioms central_shape_certificate
end {NS}
'''


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--lean',default='lean')
    ap.add_argument('--workers',type=int,default=2)
    ap.add_argument('--chunk',type=int,default=24)
    ap.add_argument('--build',type=Path,default=Path('q12a21-kernel-build'))
    args=ap.parse_args()
    assert args.chunk>0 and args.workers>0
    bdir=args.build.resolve(); bdir.mkdir(parents=True,exist_ok=True)
    source=Path(__file__).resolve().with_name(CORE+'.lean')
    shutil.copyfile(source,bdir/(CORE+'.lean'))
    env=os.environ.copy(); env['LEAN_PATH']=str(bdir)+(':'+env['LEAN_PATH'] if env.get('LEAN_PATH') else '')
    lean=shutil.which(args.lean) or str(Path(args.lean).resolve())
    def run(name):
        start=time.monotonic()
        p=subprocess.run([lean,'-j1','-o',name+'.olean',name+'.lean'],cwd=bdir,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        (bdir/(name+'.log')).write_text(p.stdout)
        if p.returncode!=0 or 'sorryAx' in p.stdout or 'native_decide' in p.stdout:
            raise RuntimeError(f'{name} failed ({p.returncode}):\n{p.stdout}')
        return name, time.monotonic()-start, p.stdout
    t0=time.monotonic()
    print(subprocess.check_output([lean,'--version'],text=True).strip(),flush=True)
    print(run(CORE),flush=True)
    chunks=[(a,min(a+args.chunk,END+1)) for a in range(1,END+1,args.chunk)]
    for a,b in chunks:
        (bdir/f'Q12A21Rows{a}To{b}.lean').write_text(chunk_source(a,b))
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as pool:
        futs=[pool.submit(run,f'Q12A21Rows{a}To{b}') for a,b in chunks]
        for i,f in enumerate(concurrent.futures.as_completed(futs),1):
            name,t,out=f.result()
            print(f'{i}/{len(chunks)} {name} PASS {t:.1f}s {out.strip()}',flush=True)
    (bdir/'Q12A21AllRows.lean').write_text(all_source(chunks))
    name,t,out=run('Q12A21AllRows')
    print(out,flush=True)
    print(f'PASS full 1..{END}, {END*(END+3)//2} shapes, {time.monotonic()-t0:.1f}s',flush=True)


if __name__=='__main__':
    main()
