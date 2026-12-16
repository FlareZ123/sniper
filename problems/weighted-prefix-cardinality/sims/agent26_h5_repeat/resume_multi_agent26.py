"""Decode exact branch coverage, not solver logs.
Reproduce initial screen with screen_multi_agent26.py before using this file.
By default output only roots/orientations not already certified.
"""
import json,hashlib,sys
from pathlib import Path
from phase_residual_agent26 import differences
HERE=Path(__file__).resolve().parent
def key(c):return json.dumps(c[:4],separators=(',',':'))
def ordered(path,S):
    cases=sorted((c[:4] for c in json.load(open(path))['bad'] if c[2]==S),key=key)
    assert len({key(c) for c in cases})==len(cases)
    return cases
def digest(cases):return hashlib.sha256(json.dumps(cases,separators=(',',':')).encode()).hexdigest()
def decode(manifest,source,m,S,mode='resume'):
    entry=manifest[f'{m}:{S}'];cases=ordered(source,S)
    assert len(cases)==entry['size'] and digest(cases)==entry['sha256']
    rootmask=int(entry['root_mask'],16)
    if mode=='root':return [c for i,c in enumerate(cases) if rootmask>>i&1]
    residual=[c for i,c in enumerate(cases) if not rootmask>>i&1]
    ds=[sorted(D) for M,D in differences(m,S)]
    full=(1<<len(ds))-1;width=(len(ds)+3)//4
    masks=[]
    for name,value in entry['phase_masks'].items():
        assert len(value)==width*len(residual)
        masks.append((name,[int(value[i:i+width],16) for i in range(0,len(value),width)]))
    out=[]
    for i,c in enumerate(residual):
        mask=0
        if mode=='resume':
            for _,a in masks:mask|=a[i]
            mask=full^mask
        else:
            assert mode in entry['phase_masks']
            mask=next(a[i] for name,a in masks if name==mode)
        assert mask&~full==0
        if mask:out.append(c+[[d for k,d in enumerate(ds) if mask>>k&1]])
    return out
if __name__=='__main__':
    m,S=map(int,sys.argv[1:3])
    source=Path(sys.argv[3]);out=Path(sys.argv[4]);mode=sys.argv[5] if len(sys.argv)>5 else 'resume'
    data=json.load(open(HERE/'multi_h3_agent26_coverage.json'))
    rows=decode(data,source,m,S,mode)
    out.write_text(json.dumps({'bad':rows}))
    print(mode,m,S,len(rows),'roots')
