"""Certify the complete fixed grouped-cap R10 atlas in parallel.

Every cell is verified exactly; the worklist is the exhausted geometry
atlas, and every computed neighbor must belong to that same atlas.
Completed rows are inert JSON and can be resumed.
"""
import argparse, contextlib, hashlib, json, os, pickle, sys, time
from multiprocessing import get_context
from pathlib import Path
from r10_grouped_caps89 import GroupedModel, GroupedCert
from r10_chambers89 import vsum
from r10_capbatchnp89 import CHECKCACHE

MODEL = None
CERT = None
KNOWN = None

def certify_one(item):
    index,key,mask=item
    m=MODEL;s=CERT
    before=(s.ncell,s.nsimplex,s.npsd,s.nwall)
    forms,rays,active=m.chamber(mask)
    bd=m.dots(vsum(rays,m.N))
    assert m.mask_from_dots(bd)==mask
    facets=m.facets(forms,rays,active);neighbors=[];outside=0
    for face,fi in facets.items():
        neighbor=m.across(rays,face,bd)
        if neighbor:
            assert m.canon(neighbor) in KNOWN
        else:outside+=1
        neighbors.append((face,fi,neighbor))
    s.oncell(mask,forms,rays,active,neighbors)
    after=(s.ncell,s.nsimplex,s.npsd,s.nwall)
    delta=tuple(a-b for a,b in zip(after,before))
    assert delta[0]==1
    return {'index':index,'mask':str(key),'simplices':delta[1],
            'psd_matrices':delta[2],'internal_facets':delta[3],
            'rays':len(rays),'facets':len(facets),'outside_facets':outside,
            'status':'PASS'}

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--root',default='nine_plus_one_state')
    parser.add_argument('--jobs',type=int,default=3)
    args=parser.parse_args();root=Path(args.root);root.mkdir(exist_ok=True)
    MODEL=pickle.load(open(root/'model.pickle','rb'))
    q,KNOWN,seen,totalr,totalf,outer,maxr,sizes=pickle.load(open(root/'geometry.pickle','rb'))
    assert not q and seen==len(KNOWN) and seen > 0
    keys=sorted(KNOWN)
    path=root/'exact_cells.jsonl'
    completed={}
    if path.exists():
        for line in path.read_text().splitlines():
            row=json.loads(line);i=row['index']
            assert row['status']=='PASS' and row['mask']==str(keys[i]) and i not in completed
            completed[i]=row
    for cache in [root/'psdcache.pickle',Path('twocap_state/cache.pickle'),Path('twocap_aux/cache.pickle')]:
        if cache.exists():
            try:
                with cache.open('rb') as stream:cached=pickle.load(stream)
            except (EOFError,pickle.UnpicklingError,OSError) as error:
                print('SKIP OPTIONAL CACHE',cache,type(error).__name__,flush=True)
                continue
            CHECKCACHE.update(cached)
    setup=root/'contributions.pickle'
    if setup.exists():
        CERT=GroupedCert.__new__(GroupedCert)
        CERT.m=MODEL;CERT.n=MODEL.N;CERT.den,CERT.ct=pickle.load(open(setup,'rb'))
        CERT.Pcache={};CERT.ncell=CERT.nsimplex=CERT.npsd=CERT.nwall=CERT.nmono=0;CERT.start=time.time()
    else:
        CERT=GroupedCert(MODEL);pickle.dump((CERT.den,CERT.ct),open(setup,'wb'))
    todo=[(i,k,tuple(j for j in range(MODEL.nt) if k>>j&1)) for i,k in enumerate(keys) if i not in completed]
    print('ATLAS',len(keys),'completed',len(completed),'remaining',len(todo),'cache',len(CHECKCACHE),flush=True)
    with open(path,'a') as report, get_context('fork').Pool(args.jobs) as pool:
        for row in pool.imap_unordered(certify_one,todo,chunksize=1):
            assert row['index'] not in completed
            completed[row['index']]=row
            report.write(json.dumps(row,sort_keys=True)+'\n');report.flush()
            print('PROGRESS',len(completed),'of',len(keys),flush=True)
    assert len(completed)==len(keys)
    result={'status':'PASS','class':'R10, grouped arbitrary nonnegative caps', 'groups':MODEL.groups,
            'chambers':len(keys),'bases':MODEL.nt,'forms':MODEL.nf,'symmetries':len(MODEL.perms)}
    for field in ['simplices','psd_matrices','internal_facets','rays','facets','outside_facets']:
        result[field]=sum(row[field] for row in completed.values())
    result['max_rays']=max(row['rays'] for row in completed.values())
    result['geometry_queue']=0
    assert result['rays']==totalr and result['facets']==totalf and result['outside_facets']==outer
    (root/'result.json').write_text(json.dumps(result,sort_keys=True,indent=2)+'\n')
    print('GROUPED COMPLETE',json.dumps(result,sort_keys=True),flush=True)
