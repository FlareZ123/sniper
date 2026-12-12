"""Independent level-14 census certificate; requires verify_cubic75.py and both JSONs."""
from verify_cubic75 import Ribbon
from pathlib import Path
import json
from collections import Counter
P=Path(__file__).parent
small=json.loads((P/'cubic75_certificates.json').read_text())['small']
level=json.loads((P/'cubic14_census75.json').read_text())
parents=[Ribbon(x['rot']) for x in small if len(x['rot'])==12]
expected={H.canonical() for G in parents for H in G.expansions()}
records=[(Ribbon(x['rot']),x) for x in level]
assert len(records)==len(expected)==50
assert {G.canonical() for G,_ in records}==expected
positive=[]; negative=[]
for G,d in records:
    if 'component' in d:
        negative.append(G.verify_closed(d['component'],1))
    else:
        positive.append(G.verify_path(d['path'],1))
assert len(positive)==48 and len(negative)==2
assert sorted((n,b) for n,b,_ in negative)==[(39,523),(63,1018)]
assert all(c==Counter({2:b}) for n,b,c in negative)
print('level14 exact cover; 48 actual paths lengths',Counter(positive),'; 2 closed components',negative)
