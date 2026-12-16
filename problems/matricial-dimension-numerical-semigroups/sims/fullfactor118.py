"""Generate the optional full Lean arithmetic replay from the exact prime DAG.
Usage: python3 fullfactor118.py > Factor118Full.lean
The compact core has already passed Lean 4.36.0-rc2; the full replay is slow.
This checks certificate arithmetic, not Hasse's theorem or EC group theory.
"""
import gzip,json,math
from pathlib import Path
here=Path(__file__).resolve().parent
src=gzip.decompress((here/'Factor118Core.lean.gz').read_bytes()).decode()
cert=json.loads(gzip.decompress((here/'primecert118.json.gz').read_bytes()))
print(src.rsplit('end Factor118',1)[0])
for i,(n,r) in enumerate(cert.items()):
 n=int(n)
 if r['type']=='ec':
  args=[n]+[r[t] for t in ['q','a','b','x','y']]+[math.isqrt(math.isqrt(n))]
  expr='ecCheck '+' '.join(map(str,args))
 else:
  assert r['type']=='pock'
  expr=f'pockCheck {n} ['+', '.join('('+', '.join(map(str,row))+')' for row in r['factors'])+']'
 print(f'theorem fullnode{i+1:02d} : {expr} = true := by decide')
 print(f'#print axioms fullnode{i+1:02d}')
print('end Factor118')
