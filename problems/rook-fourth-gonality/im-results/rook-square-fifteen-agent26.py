#!/usr/bin/env python3
"""Complete width-15 certificate, followed by the analytic transpose lemma."""
import subprocess,sys,pickle,tempfile
from pathlib import Path
src=Path(__file__).resolve().parent
N=15
with tempfile.TemporaryDirectory() as tmp:
 exe=str(Path(tmp)/'checker')
 first=str(Path(tmp)/'first.pkl')
 last=str(Path(tmp)/'last.pkl')
 subprocess.run(['g++','-std=c++20','-O3',str(src/'rook-square-weighted-agent26.cpp'),'-o',exe],check=True)
 subprocess.run([sys.executable,str(src/'rook-square-active-agent26.py'),'15','500',exe,first],check=True)
 subprocess.run([sys.executable,str(src/'rook-square-prefix-agent26.py'),'15','500',exe,first,last],check=True)
 remain=pickle.load(open(last,'rb'))
 expected={55,69,83,97,111,125}
 assert len(remain)==len(expected)
 seen=set()
 for d,full,e,loss,r in remain:
  x=full[0]
  assert x in expected and x not in seen
  seen.add(x)
  assert d==(N-1)*N*(N-2)+x
  assert full==(x,*range(N*(N-3),-N-1,-N))
  assert e==1 and len(loss)==N-1 and not any(loss)
  assert 0<=r<N
 assert seen==expected
 print('PASS: only six one-anomalous-row patterns; analytic transpose lemma excludes all.')
