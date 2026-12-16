"""Portable exact replay (Python 3.10+, C++17 and Boost headers)."""
import pathlib, subprocess, tempfile, shutil, sys
src=pathlib.Path(__file__).resolve().parent
with tempfile.TemporaryDirectory(prefix='robust-slice18-') as name:
 d=pathlib.Path(name)
 def run(args):
  out=subprocess.check_output([str(x) for x in args],cwd=d,text=True)
  print(out,end='',flush=True)
  return out
 run([sys.executable,src/'patterns.py'])
 for f in ('slice_arrangement_q','slice_certificate_q','slice_arrangement','slice_test'):
  run(['g++','-O3','-std=c++17',src/(f+'.cpp'),'-o',d/f])
 out=run([d/'slice_arrangement_q'])
 assert 'total nodes 2677662 bad primes: 7 11 13 17\n' in out
 out=run([d/'slice_certificate_q'])
 assert 'total 21198 failed 0 missing=60 exceptional:\n' in out
 for p,n in [(7,21519),(11,21887),(13,22071),(17,22439)]:
  run([d/'slice_arrangement',p])
  out=run([d/'slice_test',p])
  assert f'total {n} compatible 0 missing=60\n' in out
 print('UNIFORM NONZERO TRANSVERSE QUARTIC: PASS',flush=True)
