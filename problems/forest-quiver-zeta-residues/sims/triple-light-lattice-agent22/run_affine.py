#!/usr/bin/env python3
"""Deterministic cover driver; any error or admissible projection hit fails.
A node-limit failure is subdivided, never reported as an exclusion.
"""
import concurrent.futures as cf
from pathlib import Path
import sys,json,time,traceback
from affine import cases,unrestricted_cases,solve,make_case,load

def children(bins,d,P,neg,logs,mandatory):
    options=[]
    for i,(l,r) in enumerate(bins):
        if l==r:continue
        mid=(l+r)//2;bs=[]
        for q in [(l,mid),(mid+1,r)]:
            c=list(bins);c[i]=q;c=tuple(c)
            # A nondecreasing threshold triple exists iff the greedy minimum
            # completion respects every upper endpoint.
            v=0;ok=True
            for a,b in c:
                v=max(v,a)
                if v>b:ok=False;break
            if ok:bs.append(c)
        sizes=[len(make_case(d,b,P,neg,logs,mandatory)[0]) for b in bs]
        if sizes:options.append((max(sizes),sum(sizes),i,bs))
    return min(options)[3] if options else []

def run(task):
    d,h,i,bins,mandatory=task;P,neg,logs=load()
    name='mandatory' if mandatory else 'unrestricted'
    def visit(bins):
        tag='_'.join(f'{a}-{b}' for a,b in bins)
        cert=f'basis-d{d}-{name}-{tag}.json'
        try:
            a=solve(d,bins,certificate=cert,mandatory=mandatory,stop=3000000)
        except RuntimeError as e:
            if 'enumeration budget' not in str(e):raise
            bs=children(bins,d,P,neg,logs,mandatory)
            if not bs:raise
            a=dict(status='subdivided',children=[visit(b) for b in bs])
            if not all(x['status'] in ('excluded','gcd','subdivided') for x in a['children']):
                a['status']='relaxation_hit'
        a['bins']=bins;return a
    try:a=visit(bins)
    except Exception as e:
        a=dict(bins=bins,status='error',error=repr(e),traceback=traceback.format_exc())
    a.update(d=d,h=h,i=i,mode=name);return a

if __name__=='__main__':
    d,h=map(int,sys.argv[1:3]);n=int(sys.argv[3]) if len(sys.argv)>3 else 4
    mode=sys.argv[4] if len(sys.argv)>4 else 'mandatory'
    assert mode in ('mandatory','unrestricted');mandatory=mode=='mandatory'
    shard=int(sys.argv[5]) if len(sys.argv)>5 else 0
    nshards=int(sys.argv[6]) if len(sys.argv)>6 else 1
    assert 0<=shard<nshards
    cs=cases(d,h) if mandatory else unrestricted_cases(d,h)
    path=Path(f'results-d{d}-h{h}-{mode}-{shard}-of-{nshards}.jsonl');done={}
    good=('excluded','gcd','subdivided')
    if path.exists():
        for l in path.read_text().splitlines():
            x=json.loads(l)
            if x['status'] in good:done[x['i']]=x
    indices={i for i in range(len(cs)) if i%nshards==shard}
    assert set(done)<=indices
    todo=[(d,h,i,c,mandatory) for i,c in enumerate(cs) if i in indices and i not in done]
    print('total',len(cs),'shard',shard,'of',nshards,'assigned',len(indices),'remaining',len(todo),'workers',n,flush=True)
    start=time.monotonic()
    with path.open('a') as f, cf.ProcessPoolExecutor(n) as pool:
        futs=[pool.submit(run,t) for t in todo]
        for ft in cf.as_completed(futs):
            a=ft.result();f.write(json.dumps(a)+'\n');f.flush();print(json.dumps(a),flush=True)
            done[a['i']]=a
    print('finished',time.monotonic()-start,'statuses',{s:sum(x['status']==s for x in done.values()) for s in set(x['status'] for x in done.values())},flush=True)
    assert set(done)==indices and all(x['status'] in good for x in done.values())
