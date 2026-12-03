#!/usr/bin/env python3
"""Verify all complete bounded-subtree jobs and compress their actual logs."""
import re,sys
fields=['total','visited','skipped','projection_hits','exact_hits','pairs']
def kv(l): return {k:int(v) for k,v in re.findall(r'(\w+)=(\d+)',l)}
all_jobs=set();all_pairs=[];tot={k:0 for k in fields};expected_start=0;meta=None
for fn in sys.argv[1:]:
    lines=open(fn).read().splitlines();header=next(kv(l) for l in lines if l.startswith('K='));tail=next(kv(l) for l in lines if l.startswith('next='));start,end=header.pop('start'),tail['next'];assert start==expected_start
    if meta is None:meta=header;print('metadata', ' '.join(f'{k}={v}' for k,v in meta.items()))
    assert header==meta and tail['jobs']==meta['jobs'];seen=set();sums={k:0 for k in fields};pp=[]
    for i,l in enumerate(lines):
        if l.startswith('job='):
            r=kv(l);j=r['job'];assert j not in seen and j not in all_jobs and r['total']==r['visited']+r['skipped'];seen.add(j)
            for k in fields:sums[k]+=r[k]
        if l.startswith('pair '): pp.append('\n'.join(lines[i:i+3]))
    assert seen==set(range(start,end)) and len(pp)==sums['pairs'];all_jobs|=seen;expected_start=end
    for k in fields:tot[k]+=sums[k]
    all_pairs+=pp
    print(f'batch={start}:{end}',*(f'{k}={v}' for k,v in sums.items()),next(l for l in lines if l.startswith('elapsed=')))
assert expected_start==meta['jobs'] and all_jobs==set(range(meta['jobs'])) and tot['total']==meta['full_universe'] and tot['total']==tot['visited']+tot['skipped']
for p in all_pairs:print(p)
print('K='+str(meta['K']),*(f'{k}={v}' for k,v in tot.items()))
