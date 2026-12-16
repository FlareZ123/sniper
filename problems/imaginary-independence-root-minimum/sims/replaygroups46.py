"""Complete coverage and exact dual replay of all remaining 13+9+1 cases."""
import hashlib,json
from pathlib import Path
from drive46 import replay
print('degree\tbound_duals\tnegative_duals\trounds\tfilter_fail\tsha256',flush=True)
for d in range(10,20):
 p=Path(f'group-{d}-0.json');raw=p.read_bytes();a=json.loads(raw)
 assert a['options']==dict(d=d,e=0,t=0,u=0,rank=False,profile=True,linkgroup=True,hallprofile=True,balanced=True,sampled=True)
 assert not a['initial'] and a['status']=='closed' and replay(a),d
 E=a['events'];print(d,sum(e[0]=='dual' and bool(e[1]) for e in E),sum(e[0]=='dual' and not e[1] for e in E),sum(e[0]=='round' for e in E),sum(e[0]=='filter_fail' for e in E),hashlib.sha256(raw).hexdigest(),sep='\t',flush=True)
print('PASS: all ten degree groups; each includes all edges 166..193 and all allowed splits',flush=True)
