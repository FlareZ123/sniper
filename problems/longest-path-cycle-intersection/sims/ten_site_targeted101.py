#!/usr/bin/env python3
"""Replay the 97 new ten-site closures, disjoint from the structural census.
No numerical infeasibility is accepted without exact rational certificates.
"""
from pathlib import Path
import argparse, gzip, json
import uniform_connector101 as core
from projected_frontier101 import Model, Proof
from shortest_opposite_copy101 import Search, expanded_chain

ALL='01 09 12 23 34 45 56 67 78 89'.split()
TWO='0179685342 0186975342 0189746352 0189753642'.split()
CHAIN={
 '0123457698':'78','0123458976':'09 56 78','0123465987':'67',
 '0123478965':'09 45 67','0123489765':'09 45 78','0123549876':'56',
 '0123654987':'67','0123678954':'09 34 56','0123789654':'09 34 67'}
PROJECT={
 '0123457698':'09 56','0123458967':' '.join(ALL),'0123465987':'09 45',
 '0123478956':' '.join(ALL),'0123549876':'09 34','0123654987':'09 34',
 '0123678945':' '.join(ALL)}
CASES=sorted([(w,e,'two-chain') for w in TWO for e in ALL]+
 [(w,e,'three-chain') for w,ee in CHAIN.items() for e in ee.split()]+
 [(w,e,'three-projected') for w,ee in PROJECT.items() for e in ee.split()])
assert len(CASES)==len({(w,e) for w,e,_ in CASES})==97

def run(a):
    out=Path(a.out);out.mkdir(parents=True,exist_ok=True)
    cp=out/('cert-%d.json.gz'%a.shard)
    proof=Proof(a.mode=='replay',json.load(gzip.open(cp,'rt')) if a.mode=='replay' else None)
    records=[];saved={}
    for ix,(w,e,method) in enumerate(CASES):
        if ix%a.shards!=a.shard:continue
        q=tuple(map(int,w));edge=tuple(map(int,e))
        if w not in saved:
            base,_,rr=core.solve(q,return_residual=True)
            es,r,b,*_=core.setup(q);saved[w]=(base,rr,es,r,b)
        base,rr,es,r,b=saved[w]
        assert not base[edge];assert len(r&b)==(2 if method.startswith('two') else 7)
        if method=='three-chain':
            E=r^b
            assert len(E)==6
            V={v for u,v in E}|{u for u,v in E}
            assert all(sum(v in h for h in E)==2 for v in V)
            assert any(V==set(cc) for cc in core.components(10,E))
        branches=[C for f,C in rr if es[f]==edge];assert branches
        ok=True
        for C in branches:
            M=Model(q,es.index(edge),C,proof,a.limit)
            if method=='three-projected':
                closed=M.solve()
            else:
                unit=(M.test(M.doub,(),()) if method=='three-chain' else M.solve(initial_units=M.doub))
                S=Search(M,a.limit)
                closed=unit and S.solve()
            expanded_chain.cache_clear();M.val.cache_clear();M.block.cache_clear()
            if not closed:ok=False;break
        records.append([w,e,method,ok]);print(w,e,method,ok,flush=True)
    if a.mode=='discover':
        with gzip.open(cp,'wt') as f:json.dump(proof.certs,f,separators=(',',':'))
    else:
        assert records==json.loads((out/('discover-%d.json'%a.shard)).read_text())
    (out/('%s-%d.json'%(a.mode,a.shard))).write_text(json.dumps(records,separators=(',',':')))
    print(a.mode,a.shard,'closed',sum(r[-1] for r in records),'of',len(records),'stats',dict(proof.stats),flush=True)

def summarize(a):
    records=sum([json.loads((Path(a.out)/('replay-%d.json'%i)).read_text()) for i in range(a.shards)],[])
    assert sorted(tuple(r[:3]) for r in records)==CASES
    print('EXACT TEN-SITE TARGETED REPLAY',sum(r[-1] for r in records),'of',len(records))
    print('UNRESOLVED',[r for r in records if not r[-1]])
    assert all(r[-1] for r in records),'not all local discoveries reproduced'
    print('PASS 97 disjoint ten-site placements; structural + targeted = 86772/94680')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('mode',choices=('discover','replay','summarize'))
    p.add_argument('--out',default='ten-targeted-proof');p.add_argument('--shard',type=int,default=0)
    p.add_argument('--shards',type=int,default=4);p.add_argument('--limit',type=int,default=5000)
    a=p.parse_args()
    if a.mode=='summarize':summarize(a)
    else:run(a)
