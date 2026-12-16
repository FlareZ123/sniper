"""Bounded exact coefficient viability sample; not an atlas certificate."""
import argparse, json, pickle, time
from multiprocessing import get_context
from pathlib import Path
from r10_grouped_caps89 import GroupedModel, GroupedCert

MODEL = None
CERT = None

def probe(item):
    index, key = item
    mask = tuple(j for j in range(MODEL.nt) if key >> j & 1)
    forms, rays, active = MODEL.chamber(mask)
    before = CERT.nsimplex, CERT.npsd
    CERT.check_cone(CERT.poly(mask), forms, rays, active)
    return {'index':index, 'mask':str(key), 'rays':len(rays),
            'simplices':CERT.nsimplex-before[0],
            'psd_matrices':CERT.npsd-before[1], 'status':'PASS'}

if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--root', default='nine_plus_one_state')
    p.add_argument('--limit', type=int, default=64)
    p.add_argument('--jobs', type=int, default=2)
    a = p.parse_args(); root = Path(a.root)
    MODEL = pickle.load(open(root/'model.pickle', 'rb'))
    state = pickle.load(open(root/'geometry.pickle', 'rb'))
    keys = sorted(state[1]); count = min(a.limit, len(keys))
    sample = [(i,keys[i*len(keys)//count]) for i in range(count)]
    setup = root/'contributions.pickle'
    if setup.exists():
        CERT = GroupedCert.__new__(GroupedCert)
        CERT.m=MODEL; CERT.n=MODEL.N
        CERT.den,CERT.ct=pickle.load(open(setup,'rb'))
        CERT.Pcache={}; CERT.ncell=CERT.nsimplex=CERT.npsd=CERT.nwall=CERT.nmono=0
        CERT.start=time.time()
    else:
        CERT=GroupedCert(MODEL)
        pickle.dump((CERT.den,CERT.ct),open(setup,'wb'))
    print('PROBE',len(sample),'of',len(keys),'known cells',flush=True)
    results=[]
    with open(root/'probe_rows.jsonl','w') as out,get_context('fork').Pool(a.jobs) as pool:
        for row in pool.imap_unordered(probe,sample,chunksize=1):
            results.append(row);out.write(json.dumps(row,sort_keys=True)+'\n');out.flush()
            print('PROBE PASS',len(results),'of',len(sample),'rays',row['rays'],'PSD',row['psd_matrices'],flush=True)
    result={'status':'PARTIAL_SAMPLE_PASS','sample_cells':len(results),
            'known_cells':len(keys),'geometry_processed':state[2],
            'geometry_remaining':len(state[0]),
            'psd_matrices':sum(r['psd_matrices'] for r in results)}
    (root/'probe_result.json').write_text(json.dumps(result,sort_keys=True,indent=2)+'\n')
    print('PARTIAL ONLY',json.dumps(result,sort_keys=True),flush=True)
