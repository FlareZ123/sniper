import json,sys
from pathlib import Path
if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(0)
rows=json.loads(Path('cert8.json').read_text()); N=len(rows);D=max(r['depth'] for r in rows)
assert N<512 and D<32 and max(r['value'] for r in rows)<32
masks=sum(r['mask']<<(64*i) for i,r in enumerate(rows));stats=sum((D-r['depth']+32*r['value'])<<(10*i) for i,r in enumerate(rows))
packed=[]
for i,r in enumerate(rows):
 codes=[0]*64
 for a,b,j,p in r['children']:
  q=[p.index(x) for x in range(8)]
  code=j+1+sum(x<<(9+3*k) for k,x in enumerate(p))+sum(x<<(33+3*k) for k,x in enumerate(q))
  codes[8*a+b]=codes[8*b+a]=code
 packed.append(sum(x<<(57*k) for k,x in enumerate(codes)))
s='import GameCertificate\nnamespace C4Game\n\ndef cert : Table := ⟨'+str(N)+',\n'+str(masks)+',\n'+str(stats)+',\n#[\n'+',\n'.join('  '+str(x) for x in packed)+'\n]⟩\n\nend C4Game\n'
Path('GameData.lean').write_text(s)
for i in [0,1,100,200,350]:
 Path(f'Test{i}.lean').write_text(f'import GameData\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace C4Game\ntheorem row_{i} : RowOK cert {i} := by decide +kernel\nend C4Game\n')
