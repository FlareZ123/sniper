"""Exact bounded batches for a growing grouped-cap R10 atlas.

Rows are keyed by the complete canonical basis mask. Geometry may continue
in a separate process. Completion requires an exhausted geometry queue and
equality of its complete mask set with the exact algebra certificate rows.
Only one algebra writer may operate on a given root at a time.
"""
import argparse, hashlib, json, os, pickle, time, traceback
from multiprocessing import get_context
from pathlib import Path
from r10_grouped_caps89 import GroupedModel, GroupedCert, grouped_walls
from r10_chambers89 import vsum
from r10_capbatchnp89 import CHECKCACHE
from r10_poly89 import sub, subst, deriv

MODEL = None
CERT = None
ROOT = None
LAST_CACHE = 0.0
CONE_ONLY = {}
MAX_RAYS = 0

def atomic_pickle(path, value):
    temporary = path.with_suffix('.next.pickle')
    with temporary.open('wb') as stream:
        pickle.dump(value,stream)
    temporary.replace(path)

def certify(key):
    global LAST_CACHE
    m=MODEL; s=CERT
    mask=tuple(j for j in range(m.nt) if key>>j&1)
    before=(s.ncell,s.nsimplex,s.npsd,s.nwall)
    forms,rays,active=m.chamber(mask)
    assert m.mask_from_dots(m.dots(vsum(rays,m.N)))==mask
    if MAX_RAYS and len(rays)>MAX_RAYS and key not in CONE_ONLY:
        return {'mask':str(key),'rays':len(rays),'status':'DEFERRED'}
    facets=m.facets(forms,rays,active)
    interior=m.dots(vsum(rays,m.N))
    neighbors=[(face,fi,m.across(rays,face,interior)) for face,fi in facets.items()]
    try:
        if key in CONE_ONLY:
            # This exact cone was already checked by the bounded probe.
            # Complete only its previously unchecked walls; on a fresh
            # root with no probe rows, every cone is computed below.
            old=CONE_ONLY[key];assert old['rays']==len(rays)
            grouped_walls(s,s.poly(mask),rays,neighbors)
            s.nsimplex+=old['simplices'];s.npsd+=old['psd_matrices'];s.ncell+=1
        else:
            s.oncell(mask,forms,rays,active,neighbors)
    except BaseException:
        name=hashlib.sha256(str(key).encode()).hexdigest()[:20]
        atomic_pickle(ROOT/f'failure-{name}.pickle',
                      {'key':key,'mask':mask,'forms':forms,'rays':rays,'active':active,
                       'polynomial':s.poly(mask),'neighbors':neighbors,
                       'traceback':traceback.format_exc()})
        raise
    after=(s.ncell,s.nsimplex,s.npsd,s.nwall)
    delta=tuple(a-b for a,b in zip(after,before))
    assert delta[0]==1
    # Keep acceleration keys in worker memory. Persisting a complete cache
    # per worker duplicates large dictionaries and is unnecessary for the
    # mask-keyed exact certificate rows, which are the durable progress.
    return {'mask':str(key),'simplices':delta[1],'psd_matrices':delta[2],
            'internal_facets':delta[3],'rays':len(rays),'facets':len(facets),
            'outside_facets':sum(not n for _,_,n in neighbors),'status':'PASS'}

def main():
    global MODEL,CERT,ROOT,CONE_ONLY,MAX_RAYS
    p=argparse.ArgumentParser()
    p.add_argument('--root',default='nine_plus_one_state')
    p.add_argument('--jobs',type=int,default=3)
    p.add_argument('--seconds',type=int,default=600)
    p.add_argument('--cells',type=int,default=0)
    p.add_argument('--fast-convolution',action='store_true')
    p.add_argument('--max-rays',type=int,default=0)
    a=p.parse_args(); assert a.jobs>0 and a.seconds>0 and a.cells>=0 and a.max_rays>=0
    MAX_RAYS=a.max_rays
    if a.fast_convolution:
        import r10_capbatchnp89
        from r10_npconvolve89 import checknp_convolve
        r10_capbatchnp89.checknp=checknp_convolve
    ROOT=Path(a.root)
    MODEL=pickle.load(open(ROOT/'model.pickle','rb'))
    geometry=pickle.load(open(ROOT/'geometry.pickle','rb'))
    q,known,seen,*_=geometry
    assert seen+len(q)==len(known)
    path=ROOT/'certified_cells.jsonl'; completed={}
    if path.exists():
        for line in path.read_text().splitlines():
            row=json.loads(line); key=int(row['mask'])
            assert row['status']=='PASS' and key in known and key not in completed
            completed[key]=row
    probes=ROOT/'probe_rows.jsonl'
    if probes.exists():
        for line in probes.read_text().splitlines():
            row=json.loads(line);key=int(row['mask'])
            assert row['status']=='PASS' and key in known and key not in CONE_ONLY
            assert row['simplices']>0 and row['psd_matrices']>=0
            CONE_ONLY[key]=row
    cachepaths=[Path('twocap_state/cache.pickle'),Path('twocap_aux/cache.pickle')]
    cachepaths += sorted(ROOT.glob('checked-cache-*.pickle'))
    for path0 in cachepaths:
        if path0.exists():
            try:
                with path0.open('rb') as stream:cached=pickle.load(stream)
            except (EOFError,pickle.UnpicklingError,OSError) as error:
                # Optional acceleration only. Older independent workers may
                # still rewrite a shared cache nonatomically; all omitted
                # entries are recomputed by the exact arithmetic checker.
                print('SKIP OPTIONAL CACHE',path0,type(error).__name__,flush=True)
                continue
            CHECKCACHE.update(cached)
    setup=ROOT/'contributions.pickle'
    if setup.exists():
        CERT=GroupedCert.__new__(GroupedCert)
        CERT.m=MODEL;CERT.n=MODEL.N;CERT.den,CERT.ct=pickle.load(open(setup,'rb'))
        CERT.Pcache={};CERT.ncell=CERT.nsimplex=CERT.npsd=CERT.nwall=CERT.nmono=0
        CERT.start=time.time()
    else:
        CERT=GroupedCert(MODEL);atomic_pickle(setup,(CERT.den,CERT.ct))
    todo=sorted(known-set(completed),key=lambda key:(key not in CONE_ONLY,key))
    if a.cells:todo=todo[:a.cells]
    initial=len(completed);start=time.monotonic();deferred=0
    print('INCREMENTAL START','geometry',seen,'known',len(known),'queue',len(q),
          'certified',initial,'todo',len(todo),'cache',len(CHECKCACHE),flush=True)
    with path.open('a') as report,get_context('fork').Pool(a.jobs) as pool:
        for offset in range(0,len(todo),2*a.jobs):
            batch=todo[offset:offset+2*a.jobs]
            rows=pool.map(certify,batch,chunksize=1)
            for row in rows:
                if row['status']=='DEFERRED':
                    deferred+=1
                    continue
                assert row['status']=='PASS'
                key=int(row['mask']);assert key not in completed
                completed[key]=row
                report.write(json.dumps(row,sort_keys=True)+'\n')
            report.flush()
            elapsed=time.monotonic()-start
            print('CERTIFIED',len(completed),'of',len(known),'new',len(completed)-initial,
                  'deferred',deferred,'seconds',round(elapsed,2),flush=True)
            if elapsed>=a.seconds:break
    # Geometry may have grown while the independent algebra ran.
    geometry=pickle.load(open(ROOT/'geometry.pickle','rb'))
    q,known,seen,totalr,totalf,outer,maxr,sizes=geometry
    assert seen+len(q)==len(known) and set(completed)<=known
    complete=not q and set(completed)==known
    result={'status':'PASS' if complete else 'PARTIAL',
            'class':'R10, grouped arbitrary nonnegative caps','groups':MODEL.groups,
            'chambers_certified':len(completed),'chambers_processed':seen,
            'chambers_discovered':len(known),'geometry_queue':len(q),
            'bases':MODEL.nt,'forms':MODEL.nf,'symmetries':len(MODEL.perms),
            'deferred_this_batch':deferred,'new_cell_ray_limit':MAX_RAYS}
    for field in ['simplices','psd_matrices','internal_facets','rays','facets','outside_facets']:
        result[field]=sum(row[field] for row in completed.values())
    result['max_rays']=max((row['rays'] for row in completed.values()),default=0)
    if complete:
        assert result['rays']==totalr and result['facets']==totalf
        assert result['outside_facets']==outer and result['max_rays']==maxr
    outfile=ROOT/('result.json' if complete else 'partial_algebra.json')
    temporary=outfile.with_suffix('.next.json')
    temporary.write_text(json.dumps(result,sort_keys=True,indent=2)+'\n')
    temporary.replace(outfile)
    print('INCREMENTAL END',json.dumps(result,sort_keys=True),flush=True)

if __name__=='__main__':main()
