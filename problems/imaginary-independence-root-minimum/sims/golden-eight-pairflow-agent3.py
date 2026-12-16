"""Exact replay of the final 17 two-star degree profiles."""
from pathlib import Path
import tempfile,subprocess,ast,importlib.util,re
src=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('tables',src/'golden-eight-quantitative-tables-agent3.py')
v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v)
W=ast.literal_eval((src/'golden-eight-closure-directions-agent3.txt').read_text())
profiles=(src/'golden-eight-two-star-residual-agent3.txt').read_text().splitlines()
assert len(profiles)==len(set(profiles))==17
# Two batches match the actual local run. Partition only affects heuristic direction ordering.
six={0,1,2,6,7,11}
with tempfile.TemporaryDirectory() as t:
 p=Path(t)
 subprocess.run(['g++','-O3','-std=c++17',str(src/'golden-eight-pairflow-agent3.cpp'),'-o',str(p/'pair')],check=True)
 v.weights(8,40,p,W)
 for batch,nn,nf in [([x for i,x in enumerate(profiles) if i not in six],405,23445),([x for i,x in enumerate(profiles) if i in six],278,16752)]:
  (p/'profiles').write_text('\n'.join(batch)+'\n')
  q=subprocess.run([str(p/'pair'),str(p/'weights8'),str(p/'profiles'),'1','2000'],check=True,capture_output=True,text=True)
  assert not q.stdout
  rows=re.findall(r'nodes (\d+) passed (\d+) failed (\d+) flows (\d+)',q.stderr)
  assert len(rows)==len(batch) and all(int(x[2])==0 for x in rows)
  assert sum(int(x[0]) for x in rows)==nn and int(rows[-1][3])==nf
  print(q.stderr)
print('PASS: all 17 two-star profiles excluded')
