from literal_multi_agent26 import *
import phase_residual_agent26 as ph
from functools import partial
def solve_orientation(case,m,rs,M,D,maxnodes,stage):
    ids,j,S,L=case[:4];base=list(map(decode,ids))
    assert L==g(j,S)-1-sum(cost(a,j,S-b) for a,b in map(typ,base))
    score=lambda w:cost(typ(w)[0],j,S-typ(w)[1])
    rb.score=score
    ws0,R0=pool(base,j,S,rs)
    ws,R,Rs=ph.phase_pool(base,ws0,M,D,rs,typ)
    if ws is None:return 'phase-base',0,{}
    if sum(map(score,ws))<=L:return 'direct',0,{}
    adj=ph.incompat(base,ws,Rs,M,D,rs,typ)
    parts=partitions(ws,adj,score,N=50)
    if parts[0][0]<=L:return 'color',0,{}
    R=constraints(base,ws,adj,parts,m,rs,score)
    for t in range(5):
        res,U,lam,red,c=R.solve()
        if U<(L+1)*globals()['D']:return 'dual',0,{'bound':U/globals()['D']}
        if not gp.separate(R,adj,res.x,limit=30):break
    for anchor in ('a','b'):
        if any(anchor in w for w in base+ws):
            GapLaw(base,ws,m,anchor).rank_rows(R,ntrial=10,saturation='inverse')
    cap=literal_conditioned_rows(R,base,ws,m,full_counts,info)
    for t in range(5):
        res,U,lam,red,c=R.solve()
        if U<(L+1)*globals()['D']:return 'pressure-dual',0,{'bound':U/globals()['D']}
        if not repeated_type_cuts(R,base,ws,m,full_counts,info,res.x,cap):break
    if stage==0:return 'open',0,{'bound':U/globals()['D']}
    rb.gapgraph=lambda b,w:ph.graph(b,w,M,D)
    B=rb.Model(base,ws,adj,R);B.sparse_ranks=tuple(range(1,rs+1))
    result=rb.close(B,L,maxnodes)
    return ('reach' if result['ok'] else 'open'),result['stats'].get('nodes',0),result
def worker_phase(args):
    case,m,rs,maxnodes,stage=args
    t=time.monotonic();records=[];status='closed';total=0
    try:
        todo=case[4] if len(case)>4 and isinstance(case[4],list) else None
        for M,D0 in ph.differences(m,case[2]):
            if todo is not None and sorted(D0) not in todo:continue
            s,n,r=solve_orientation(case,m,rs,M,D0,maxnodes,stage)
            total+=n;records.append({'D':sorted(D0),'status':s,'nodes':n,'result':r})
            if s=='open':status='open'
    except Exception as e:
        import traceback
        status='error';records.append({'error':repr(e),'trace':traceback.format_exc()[-2000:]})
    return {'case':case[:4],'status':status,'nodes':total,'orientations':records,'sec':time.monotonic()-t}
def run_phase(m,rs,workers,maxnodes,stage,source):
    import multiprocessing as mp
    data=json.load(open(source));cases=data['bad'];stats=Counter();out=[];t=time.monotonic()
    key=Path(source).stem
    with mp.Pool(workers) as P,open(Path(__file__).parent/f'phase-results-{key}-stage{stage}.jsonl','w') as f:
        for k,r in enumerate(P.imap_unordered(worker_phase,[(c,m,rs,maxnodes,stage) for c in cases],chunksize=1),1):
            f.write(json.dumps(r)+'\n');f.flush();stats[r['status']]+=1
            if r['status']=='open':out.append(r['case']+[[z['D'] for z in r['orientations'] if z['status']=='open']])
            elif r['status']=='error':out.append(r['case'])
            if k%10==0 or r['status']=='error':
                print('phase',m,k,'/',len(cases),dict(stats),'sec',round(time.monotonic()-t,1),flush=True)
                if r['status']=='error':print(r,flush=True)
    print('DONE phase',m,dict(stats),'sec',round(time.monotonic()-t,1),flush=True)
    (Path(__file__).parent/f'phase-next-{key}-stage{stage}.json').write_text(json.dumps({'bad':out,'stats':dict(stats)}))
if __name__=='__main__':
    m,rs,workers,maxnodes,stage=map(int,sys.argv[1:6])
    run_phase(m,rs,workers,maxnodes,stage,sys.argv[6])
