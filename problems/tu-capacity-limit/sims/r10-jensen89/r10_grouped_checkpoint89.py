"""Portable JSON-only checkpoint for exact grouped-cap R10 research.

Export uses trusted local process state. Restore reads JSON data, regenerates
the model, and creates fresh local implementation caches. It never unpickles
data received from a repository. The checkpoint is unfinished research unless
the full geometry and algebra obligations are explicitly exhausted.
"""
import argparse,base64,gzip,hashlib,json,pickle
from collections import Counter,deque
from pathlib import Path
from r10_grouped_caps89 import GroupedModel

def load_rows(path):
    if not path.exists():return []
    data=path.read_bytes();lines=data.splitlines();rows=[]
    for i,line in enumerate(lines):
        try:row=json.loads(line)
        except json.JSONDecodeError:
            # An independent writer may be in the middle of its final append.
            # That unfinished row is not part of this snapshot.
            if i==len(lines)-1 and not data.endswith(b'\n'):break
            raise
        assert row['status']=='PASS'
        row=dict(row);row['mask']=hex(int(row['mask']))
        rows.append(row)
    assert len({row['mask'] for row in rows})==len(rows)
    return rows

def dump_rows(path,rows):
    if not rows:return
    output=[]
    for row in rows:
        row=dict(row);row['mask']=str(int(row['mask'],16))
        output.append(json.dumps(row,sort_keys=True))
    path.write_text('\n'.join(output)+'\n')

def atomic_pickle(path,value):
    temporary=path.with_suffix('.next.pickle')
    with temporary.open('wb') as stream:pickle.dump(value,stream)
    temporary.replace(path)

def export(root,path):
    model_path=root/'model.pickle'
    if model_path.exists():
        with model_path.open('rb') as stream:m=pickle.load(stream)
    else:
        with gzip.open(str(model_path)+'.gz','rb') as stream:m=pickle.load(stream)
    with (root/'geometry.pickle').open('rb') as stream:
        q,known,seen,totalr,totalf,outer,maxr,sizes=pickle.load(stream)
    assert seen+len(q)==len(known) and sum(sizes.values())==seen
    actual=[sum(1<<j for j in mask) for mask in q]
    assert len(set(actual))==len(actual)
    rows=load_rows(root/'certified_cells.jsonl')
    probes=load_rows(root/'probe_rows.jsonl')
    assert all(int(row['mask'],16) in known for row in rows+probes)
    state={'queue':[hex(mask) for mask in actual],
           'known':[hex(mask) for mask in sorted(known)],
           'seen':seen,'total_rays':totalr,'total_facets':totalf,
           'outside_facets':outer,'maximum_rays':maxr,
           'ray_histogram':dict(sizes),'certified_rows':rows,'probe_rows':probes}
    raw=json.dumps(state,sort_keys=True,separators=(',',':')).encode()
    compressed=gzip.compress(raw,mtime=0)
    complete=not q and len(rows)==len(known)
    if complete:
        assert sum(row['rays'] for row in rows)==totalr
        assert sum(row['facets'] for row in rows)==totalf
        assert sum(row['outside_facets'] for row in rows)==outer
        assert max(row['rays'] for row in rows)==maxr
    result={'format':'r10-grouped-frontier-v1','status':'COMPLETE' if complete else 'PARTIAL',
            'groups':m.groups,'dimension':m.N,'bases':m.nt,'forms':m.nf,
            'symmetries':len(m.perms),'geometry_processed':seen,
            'geometry_discovered':len(known),'geometry_queue':len(q),
            'certified_cells':len(rows),'probe_cells':len(probes),
            'payload_format':'gzip+base64(JSON)','payload_bytes':len(raw),
            'payload_sha256':hashlib.sha256(raw).hexdigest(),
            'payload':base64.b64encode(compressed).decode()}
    temporary=path.with_suffix('.next.json')
    temporary.write_text(json.dumps(result,sort_keys=True,indent=2)+'\n')
    temporary.replace(path)
    print('EXPORTED',path,'bytes',path.stat().st_size,
          'geometry',seen,len(known),'queue',len(q),'certified',len(rows),flush=True)

def restore(root,path):
    header=json.loads(path.read_text())
    assert header['format']=='r10-grouped-frontier-v1'
    raw=gzip.decompress(base64.b64decode(header['payload'],validate=True))
    assert len(raw)==header['payload_bytes']
    assert hashlib.sha256(raw).hexdigest()==header['payload_sha256']
    state=json.loads(raw)
    root.mkdir(exist_ok=True)
    assert not list(root.iterdir()),'Restore requires an empty destination directory.'
    m=GroupedModel(tuple(header['groups']))
    assert (m.N,m.nt,m.nf,len(m.perms))==(
        header['dimension'],header['bases'],header['forms'],header['symmetries'])
    known={int(mask,16) for mask in state['known']}
    actual=[int(mask,16) for mask in state['queue']]
    assert len(known)==len(state['known'])
    assert all(0<mask<1<<m.nt for mask in known) and all(0<mask<1<<m.nt for mask in actual)
    q=deque(tuple(j for j in range(m.nt) if mask>>j&1) for mask in actual)
    canonical=[m.canon(mask) for mask in q]
    assert len(set(canonical))==len(q) and set(canonical)<=known
    seen=state['seen'];sizes=Counter({int(k):v for k,v in state['ray_histogram'].items()})
    assert seen+len(q)==len(known) and sum(sizes.values())==seen
    assert (seen,len(known),len(q))==(
        header['geometry_processed'],header['geometry_discovered'],header['geometry_queue'])
    rows=state['certified_rows'];probes=state['probe_rows']
    for batch in (rows,probes):
        keys=[int(row['mask'],16) for row in batch]
        assert len(set(keys))==len(keys) and set(keys)<=known
        assert all(row['status']=='PASS' for row in batch)
    assert len(rows)==header['certified_cells'] and len(probes)==header['probe_cells']
    complete=not q and len(rows)==len(known)
    assert header['status']==('COMPLETE' if complete else 'PARTIAL')
    if complete:
        assert sum(row['rays'] for row in rows)==state['total_rays']
        assert sum(row['facets'] for row in rows)==state['total_facets']
        assert sum(row['outside_facets'] for row in rows)==state['outside_facets']
        assert max(row['rays'] for row in rows)==state['maximum_rays']
    atomic_pickle(root/'model.pickle',m)
    atomic_pickle(root/'geometry.pickle',(q,known,seen,state['total_rays'],
        state['total_facets'],state['outside_facets'],state['maximum_rays'],sizes))
    dump_rows(root/'certified_cells.jsonl',rows)
    dump_rows(root/'probe_rows.jsonl',probes)
    print('RESTORED',root,'geometry',seen,len(known),'queue',len(q),
          'certified',len(rows),'probes',len(probes),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('action',choices=['export','restore'])
    p.add_argument('--root',required=True);p.add_argument('--file',required=True)
    a=p.parse_args();globals()[a.action](Path(a.root),Path(a.file))
