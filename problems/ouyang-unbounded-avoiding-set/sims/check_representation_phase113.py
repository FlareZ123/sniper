#!/usr/bin/env python3
"""Literal integer replay, independent of the shortest-path generator."""
import base64,hashlib,json,time,zlib
from pathlib import Path
from check_chain_residue113 import legal,decode,encode,cyclic_check

R=Path(__file__).parent;path=R/'representation_phase113_certificate.json'
tick=time.monotonic();raw=path.read_bytes();x=json.loads(raw)
assert x['version']==1 and x['offsets']==[0,1,3,9] and x['width']==9 and x['phase_mod']==3
v=zlib.decompress(base64.b85decode(x['potential_b85']));assert len(v)==3*x['state_count']
states=[];words=[]
for u in range(4**9):
    w=decode(u)
    if legal(w):states.append(u);words.append(w)
assert len(states)==x['state_count']==30933
p={u:v[3*i:3*i+3]for i,u in enumerate(states)};B=encode(x['root_word'])
assert list(p[B])==x['common_values']==[0,8,4]
edges=checks=0
for u,w in zip(states,words):
    for c in range(4):
        if not legal(w+(c,)):continue
        vv=encode(w[1:]+(c,));cost=int(bool(w[8]&2)and bool(c&1))-9*((c&1)+(c>>1)-1)
        for r in range(3):assert p[vv][(r+1)%3]<=p[u][r]+cost;checks+=1
        edges+=1
assert edges==x['edge_count']==83866
witnesses=[]
for r,rec in enumerate(x['equality_walks']):
    if r==0:continue
    word=tuple(map(int,rec['word']));state=tuple(x['root_word'])
    for c in word:assert legal(state+(c,));state=state[1:]+(c,)
    assert state==tuple(x['root_word'])
    report=cyclic_check(word)
    assert report['delta']==1 and report['n']%3==r
    assert report['representation_counts'][1]-9==x['common_values'][r]
    report['word']=rec['word'];witnesses.append(report)
out={'status':'PASS','certificate_sha256':hashlib.sha256(raw).hexdigest(),
     'states':len(states),'edges':edges,'integer_inequalities':checks,
     'phase_penalties':x['common_values'],'witnesses':witnesses,
     'seconds':round(time.monotonic()-tick,3)}
(R/'representation_phase113_checks.json').write_text(json.dumps(out,indent=2)+'\n')
print({k:v for k,v in out.items()if k!='witnesses'})
