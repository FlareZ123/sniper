"""Verify the seventh descent core and concatenate prior certified sieve input."""
import json,math,sys,subprocess
from pathlib import Path
from q19_prime_plus111 import verify_prime
root=Path(__file__).resolve().parent
old=subprocess.check_output([sys.executable,str(root/'q19_core_cert111.py')],text=True).splitlines()
x=json.loads((root/'q19_extended_core111.json').read_text())
# Coordinates larger than 2^53 are stored as decimal strings.
for row in x['primes'].values():
 if 'plus' in row:
  row['plus'][1]=[[int(v) for v in z] for z in row['plus'][1]]
print(int(old[0])+len(x['cores']))
print('\n'.join(old[1:]))
seen=set()
for key,fs in x['cores'].items():
 m,sg=map(int,key.split(','));a=sg*3**m
 assert m>0 and sg in (-1,1) and len(fs)==2
 print(m,sg,len(fs[0]),len(fs[1]))
 for j,f in zip((19,18),fs):
  assert math.prod(int(p)**e for p,e in f.items())==abs((a**j-1)//(a-1))
  for p,e in f.items():
   assert e>0;verify_prime(int(p),x['primes'],seen);print(p,e)
print('extra certified primes',len(seen),file=sys.stderr)
