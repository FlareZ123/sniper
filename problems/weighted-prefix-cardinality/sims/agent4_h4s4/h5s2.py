#!/usr/bin/env python3
"""New exact phase-color screen and saturated residual completion, H5[2]."""
import closure_general as c
import json,concurrent.futures as cf,collections,os,time,itertools,sys
from pathlib import Path

def screen(job):
    root,ids,orient=job;start=time.monotonic();base=[c.dec(i) for i in ids];B=c.g(c.J,c.S)-c.STRICT-sum(map(c.score,base));F=[w for w in base if 'a' in w]
    if orient=='column':base=[w[::-1] for w in base];F=[w[::-1] for w in F]
    P=c.Phase(F,c.pool(base));res=dict(root=root,orientation=orient,budget=B)
    if P.Freach&1:return dict(res,status='PHASE_CONFLICT')
    P=P.restrict();N=len(P.V);res['pool']=N;weights=[c.score(w) for w in P.V]
    if sum(weights)<=B:return dict(res,status='DIRECT')
    bad=P.pair_graph();allmask=(1<<N)-1
    # All greedy colors are exact verified incompatibility cliques; order is
    # just a proposal. Each color contributes at most its maximum weight.
    orders=[sorted(range(N),key=lambda i:(-bad[i].bit_count(),-weights[i],i)),sorted(range(N),key=lambda i:(-weights[i],-bad[i].bit_count(),i)),list(range(N)),list(reversed(range(N)))]
    best=sum(weights)
    for order in orders:
        left=allmask;cost=0;colors=[]
        while left:
            h=c.clique_greedy(left,bad,order);assert h
            assert all(bad[i]>>j&1 for i,j in itertools.combinations(h,2));cost+=max(weights[i] for i in h);colors.append(h)
            left^=sum(1<<i for i in h)
        best=min(best,cost)
        if cost<=B:return dict(res,status='COLOR',upper=cost)
    res['color']=best
    # Exact LP dual with clique partition + all pair inequalities + literal
    # pressure. Only use expensive guarded branching if this screen fails.
    R=c.Rows(N,1);G=c.cliques(P,bad)
    for H in G:R.unit(H)
    for i in range(N):
        for j in c.bits(bad[i]&~((1<<(i+1))-1)):R.unit([i,j])
    for order in orders:
        left=allmask
        while left:
            H=c.clique_greedy(left,bad,order);R.unit(H);left^=sum(1<<i for i in H)
    for row,rhs,cert in c.prices(base,P.V):R.add(enumerate(row),rhs,'finite-pressure',cert)
    bounds=[(0,1)]*N
    for _ in range(8):
        U,x,lam,farkas=R.dual(weights,bounds)
        if farkas or U<c.D*(B+1):return dict(res,status='DUAL',upper_num=U,upper_den=c.D)
        order=sorted([i for i in range(N) if x[i]>1e-8],key=lambda i:(-x[i],-bad[i].bit_count(),i));active=sum(1<<i for i in order);added=0
        for i in order:
            H=[i]+c.clique_greedy(bad[i]&active,bad,order)
            if sum(x[j] for j in H)>1+1e-8:added+=R.unit(H)
        if not added:break
    res['lp_upper']=U/c.D
    return dict(res,status='RESIDUAL',seconds=round(time.monotonic()-start,3))

def solve(job):
    r,ids,orient=job;B=c.g(c.J,c.S)-c.STRICT-sum(c.score(c.dec(i)) for i in ids)
    return c.solve(r,ids,B,orient,seconds=60,maxnodes=3000,cutrounds=10,detail=False,tracepath=None)

def main():
    ap=__import__('argparse').ArgumentParser();ap.add_argument('--degree',type=int,default=2);ap.add_argument('--workers',type=int,default=3);ap.add_argument('--only-residual',action='store_true');args=ap.parse_args();c.S=args.degree
    rows=json.load(open('bases-rs3.json'));allowed=None
    if args.degree!=2:
        # Skip exact pressure-covered bases using the independent degree screen.
        allowed=set(tuple(sorted(ids)) for ids in json.load(open(f'h5s{args.degree}_ratio_remaining.json')))
    jobs=[];sym=[]
    for i,ids in enumerate(rows):
        if allowed is not None and tuple(sorted(ids)) not in allowed:continue
        jobs.append((i,ids,'row'))
        if sorted(c.dec(n) for n in ids)==sorted(c.dec(n)[::-1] for n in ids):sym.append(i)
        else:jobs.append((i,ids,'column'))
    print('degree',c.S,'jobs',len(jobs),'symmetric',len(sym),flush=True);json.dump(sym,open(f'h5s{c.S}_sym.json','w'))
    P=f'h5s{c.S}_screen.jsonl';residual=[];done=set();counts=collections.Counter()
    if os.path.exists(P):
        for line in open(P):
            v=json.loads(line);done.add((v['root'],v['orientation']));counts[v['status']]+=1
            if v['status']=='RESIDUAL':residual.append((v['root'],rows[v['root']],v['orientation']))
    jobs=[j for j in jobs if (j[0],j[2]) not in done]
    if not args.only_residual:
        with cf.ProcessPoolExecutor(max_workers=args.workers) as ex,open(P,'a',buffering=1) as log:
            for i,res in enumerate(ex.map(screen,jobs,chunksize=8)):
                log.write(json.dumps(res)+'\n');counts[res['status']]+=1
                if res['status']=='RESIDUAL':residual.append((res['root'],rows[res['root']],res['orientation']))
                if (i+1)%200==0:print('screen',i+1,dict(counts),flush=True)
    print('screen complete',dict(counts),'residual',len(residual),flush=True)
    Q=f'h5s{c.S}_residual.jsonl';done=set();cc=collections.Counter()
    if os.path.exists(Q):
        for l in open(Q):
            v=json.loads(l);done.add((v['root'],v['orientation']));cc[v['status']]+=1
    residual=[j for j in residual if (j[0],j[2]) not in done]
    with cf.ProcessPoolExecutor(max_workers=args.workers) as ex,open(Q,'a',buffering=1) as log:
        for i,res in enumerate(ex.map(solve,residual,chunksize=1)):
            log.write(json.dumps(res)+'\n');cc[res['status']]+=1
            if (i+1)%20==0:print('residual',i+1,dict(cc),flush=True)
    print('COMPLETE',dict(counts),dict(cc),flush=True)
if __name__=='__main__':main()
