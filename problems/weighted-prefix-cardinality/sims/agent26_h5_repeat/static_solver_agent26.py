"""Static grouped-dual search for unresolved phase orientations."""
from phase_solver_agent26 import *
import subprocess
from collections import Counter
def static_search(base,ws,adj,R,L,graph,maxnodes=3000000,maxtime=35):
    words,n0,states,starts,edges=graph;N=len(ws);V=len(states)
    assert words[n0:]==ws
    res,U,lam,red,c=R.solve()
    if U<(L+1)*globals()['D']:return 'static-dual',0,{'upper':U}
    ids=[i for i,l in enumerate(lam) if l]
    Q=len(ids);P= [[-1]*(n0+N) for _ in range(n0+N)]
    for i,j,t in starts:P[i][j]=P[j][i]=V if t==-2 else t
    E=[[-1]*(n0+N) for _ in range(V)]
    for u,i,v in edges:E[u][i]=V if v==-2 else v
    lines=[f'{n0} {N} {V} {Q} {L} {maxnodes} {maxtime}', ' '.join(map(str,R.sc))]
    lines+=[' '.join(str(P[i][j]) for i in range(j)) for j in range(1,n0+N)]
    lines+=[' '.join(map(str,row)) for row in E]
    mask=(1<<N)-1
    for i in range(N):
        a=mask&~adj[i]&~(1<<i)
        lines.append(' '.join(str((a>>(64*k))&((1<<64)-1)) for k in range((N+63)//64)))
    for i in ids:
        row=[int(z) for z in R.rows[i]];b=int(R.rhs[i]);l=int(lam[i])
        assert all(z>=0 for z in row) and sum(row)<2**60 and 0<=b<2**60 and l>=0
        lines.append(' '.join(map(str,[l,b,*row])))
    assert sum(int(lam[i])*(sum(int(z) for z in R.rows[i])+int(R.rhs[i])) for i in ids)+sum(map(int,R.sc))*globals()['D']<2**120
    p=subprocess.run([str(Path(__file__).parent/'graph_exact')],input='\n'.join(lines)+'\n',text=True,capture_output=True,timeout=maxtime+25)
    assert p.returncode==0,(p.returncode,p.stderr[-1000:])
    last=p.stdout.strip().splitlines()[-1].split();assert last[0]=='RESULT'
    status,n=int(last[1]),int(last[2]);return ('static' if status==1 else 'open'),n,{'result':p.stdout.strip()[-1000:]}
def solve_orientation_static(case,m,rs,M,D,maxnodes,maxtime):
    ids,j,S,L=case[:4];base=list(map(decode,ids))
    assert L==g(j,S)-1-sum(cost(a,j,S-b) for a,b in map(typ,base))
    score=lambda w:cost(typ(w)[0],j,S-typ(w)[1])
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
    for row,b in zip(R.rows,R.rhs):
        heavy=[i for i,z in enumerate(row) if 2*int(z)>b]
        for i in heavy:
            for jj,z in enumerate(row):
                if i!=jj and int(row[i])+int(z)>b:adj[i]|=1<<jj;adj[jj]|=1<<i
    parts2=partitions(ws,adj,score,N=20)
    if parts2[0][0]<=L:return 'color2',0,{}
    for _,grs in parts2[:8]:
        for gr in grs:R.group(gr)
    return static_search(base,ws,adj,R,L,ph.graph(base,ws,M,D),maxnodes,maxtime)
def worker_static(args):
    case,m,rs,maxnodes,maxtime=args
    t=time.monotonic();records=[];status='closed';total=0
    try:
        todo=case[4] if len(case)>4 and isinstance(case[4],list) else None
        for M,D0 in ph.differences(m,case[2]):
            if todo is not None and sorted(D0) not in todo:continue
            s,n,r=solve_orientation_static(case,m,rs,M,D0,maxnodes,maxtime)
            total+=n;records.append({'D':sorted(D0),'status':s,'nodes':n,'result':r})
            if s=='open':status='open'
    except Exception as e:
        import traceback
        status='error';records.append({'error':repr(e),'trace':traceback.format_exc()[-2000:]})
    return {'case':case[:4],'status':status,'nodes':total,'orientations':records,'sec':time.monotonic()-t}
def run_static(m,rs,workers,maxnodes,maxtime,source):
    import multiprocessing as mp
    data=json.load(open(source));cases=data['bad'];stats=Counter();out=[];t=time.monotonic()
    key=Path(source).stem
    with mp.Pool(workers) as P,open(Path(__file__).parent/f'static-results-{key}.jsonl','w') as f:
        for k,r in enumerate(P.imap_unordered(worker_static,[(c,m,rs,maxnodes,maxtime) for c in cases],chunksize=1),1):
            f.write(json.dumps(r)+'\n');f.flush();stats[r['status']]+=1
            if r['status']=='open':out.append(r['case']+[[z['D'] for z in r['orientations'] if z['status']=='open']])
            elif r['status']=='error':out.append(r['case'])
            if k%10==0 or r['status']=='error':
                print('static',m,k,'/',len(cases),dict(stats),'sec',round(time.monotonic()-t,1),flush=True)
                if r['status']=='error':print(r,flush=True)
    print('DONE static',m,dict(stats),'sec',round(time.monotonic()-t,1),flush=True)
    (Path(__file__).parent/f'static-next-{key}.json').write_text(json.dumps({'bad':out,'stats':dict(stats)}))
if __name__=='__main__':
    m,rs,workers,maxnodes,maxtime=map(int,sys.argv[1:6])
    run_static(m,rs,workers,maxnodes,maxtime,sys.argv[6])
