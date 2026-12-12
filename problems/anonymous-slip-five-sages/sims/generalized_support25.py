#!/usr/bin/env python3
"""Exact/relaxed factored support tables for remaining two-mark representatives.

Every permitted canonical anchor extends all added clauses. A full table
selector needs only mark colors, endpoint histogram values and root colors:
edge histogram minus one endpoint color determines the other endpoint.
Pair mode drops row selectors (a safe supermodel for UNSAT).
"""
import argparse,hashlib,itertools,json,os,re,subprocess,time
from pathlib import Path
import numpy as np
from other_masks107 import census,reps
from geometry107 import P,V,SV,VS,TV,FF,word
import translate25 as trans
from translate25 import H,count,plus

EXPECTED={4098:(146916,62152,84764),4104:(73692,22233,51459),
          4160:(749088,67872,681216),32776:(37212,11272,25940),
          32784:(49080,30866,18214),65568:(563688,0,563688)}

def digest(data):
    return hashlib.sha256(data).hexdigest()

def iddigest(ids):
    return digest(np.asarray(ids,dtype='<u4').tobytes())

def geom(mask):
    marks=[v for j,v in enumerate(TV) if mask>>j&1]
    assert len(marks)==2
    wi=sorted({v for m in marks for s in VS[m] for v in SV[s][1:4] if v!=m})
    adj={}
    for m in marks:
        for s in VS[m]:
            u,v=SV[s][0],SV[s][4]
            adj.setdefault(u,set()).add(v);adj.setdefault(v,set()).add(u)
    remaining=set(adj);roots=[]
    while remaining:
        r=min(remaining);roots.append(r);stack=[r];remaining.remove(r)
        while stack:
            for v in adj[stack.pop()]:
                if v in remaining:remaining.remove(v);stack.append(v)
    return marks,wi,roots

def channels(mask,vs,R):
    marks,wi,roots=geom(mask);ix={int(v):i for i,v in enumerate(vs)}
    A=[]
    for m in marks:
        s=VS[m][0];u,v=SV[s][0],SV[s][4]
        ep=[tuple(map(int,x)) for x in R[:,[ix[u],ix[v]]]]
        E=np.array([H(2).index(count(list(x))) for x in ep],dtype=np.int64)
        T=np.array([H(3).index(plus(H(2)[int(e)],count([int(c)]))) for e,c in zip(E,R[:,ix[m]])],dtype=np.int64)
        # Exact equality at every edge in each marked star.
        for s in VS[m]:
            u,v=SV[s][0],SV[s][4]
            for c in range(3):
                assert np.array_equal((R[:,ix[u]]==c).astype(np.int64)+(R[:,ix[v]]==c),np.array([H(2)[e][c] for e in E]))
        A.extend([E,T])
    return np.array(A).T

def residual_conflicts(q,vs,R,cap=729):
    """Add exact canceled-histogram nogoods on small slice domains.

    All singleton colors are unit clauses of the support table. For each
    conflict, cancel shared views, then enumerate the residual color domains
    only if their product is bounded. An equal-histogram assignment is
    forbidden by its nonsingleton literals. This is a consequence of the
    full model and the unary slice restrictions, not a heuristic cut.
    """
    from geometry107 import PR
    from collections import defaultdict
    D={int(v):tuple(sorted(set(map(int,R[:,i])))) for i,v in enumerate(vs)}
    for v in range(100):D.setdefault(v,(0,1,2))
    n0=len(q.cl)
    for L,B in PR:
        fields=L+B
        cost=1
        for v in fields:cost*=len(D[v])
        if cost>cap:continue
        side=[]
        for F in (L,B):
            hmap=defaultdict(list)
            for w in itertools.product(*(D[v] for v in F)):
                h=count(list(w))
                hmap[h].append(tuple(-q.x(v,c) for v,c in zip(F,w) if len(D[v])>1))
            side.append(hmap)
        for h in sorted(side[0].keys() & side[1].keys()):
            for x in side[0][h]:
                for y in side[1][h]:q.add(*x,*y)
    return len(q.cl)-n0

def table_formula(mask,o,vs,R,ids,C,mode):
    stars=mode.startswith('star-');cuts=mode.startswith('cut-') or stars;coremode=mode.removeprefix('cut-').removeprefix('star-')
    marks,wi,roots=geom(mask);trans.MARKS=marks;trans.WI=wi
    q=trans.CNF().build(int(o))
    ix={int(v):i for i,v in enumerate(vs)}
    # 300 colors, 12 endpoint histogram literals, 20 translations.
    domains=[[q.x(int(v),c) for c in range(3)] for v in vs]+[
        list(range(301,307)),list(range(313,323)),list(range(307,313)),list(range(323,333))]
    fields=np.column_stack([R,C])
    assert len(fields)==len(ids)>0 and len(set(map(tuple,R)))==len(R)
    # Factor by one root per connected endpoint graph and both mark colors.
    signature=[ix[v] for v in roots+marks]+list(range(len(vs),len(vs)+4))
    assert len(set(map(tuple,fields[:,signature])))==len(R)
    bits={}
    rows=[]
    for i,vals in enumerate(fields):
        row=tuple(domains[j][int(x)] for j,x in enumerate(vals))
        rows.append(row)
        for x in row:bits[x]=bits.get(x,0)|(1<<i)
    start=len(q.cl)
    universe=(1<<len(R))-1
    # Unit clauses and all binary projection nogoods over the complete row.
    for D in domains:
        for x in D:
            b=bits.get(x,0)
            if not b:q.add(-x)
            elif b==universe:q.add(x)
    for A,B in itertools.combinations(domains,2):
        for x in A:
            bx=bits.get(x,0)
            if not bx or bx==universe:continue
            for y in B:
                by=bits.get(y,0)
                if by and by!=universe and not bx&by:q.add(-x,-y)
    if coremode=='factor':
        sel=[q.var() for r in rows];q.add(*sel)
        support={}
        for i,(s,row) in enumerate(zip(sel,rows)):
            for j in signature:
                x=row[j]
                if bits[x]!=universe:q.add(-s,x)
            for x in row:support.setdefault(x,[]).append(s)
            bits[s]=1<<i
        for D in domains:
            for x in D:
                if x in support and bits[x]!=universe:q.add(-x,*support[x])
    elif coremode!='pair':raise ValueError(mode)
    # A row plus its own selector satisfies every restriction, independently
    # of whether any row has a completion. Pair mode need not be exact.
    for cl in q.cl[start:]:
        truth=0
        for x in cl:
            b=bits.get(abs(x),0);truth|=b if x>0 else universe^b
        assert truth==universe,cl
    if cuts:residual_conflicts(q,vs,R)
    if stars:
        from star_cycle25 import strengthen
        strengthen(q,vs,R)
    return q,len(roots)

def prepare(mask,out):
    info=census(mask,out);D=np.load(out/'partition.npz')
    assert (info['canonical'],info['fixed_collision'],info['nonforced'])==EXPECTED[mask]
    vs,R,O,ids=(D[k] for k in ('vs','A','orbits','ids'))
    C=channels(mask,vs,R)
    groups={}
    # Stable translation-first, endpoint-histogram-second order within each orbit.
    for o in sorted(map(int,np.unique(O))):
        I=np.flatnonzero(O==o)
        c=C[I]
        J=np.lexsort((ids[I],c[:,2],c[:,0],c[:,3],c[:,1]))
        I=I[J];groups[o]=(R[I],ids[I],C[I])
    print('PARENT',mask,info['nonforced'],info['words_sha256'],'interior',len(groups),'roots',len(geom(mask)[2]),flush=True)
    return vs,groups,info

def certify(mask,o,a,b,vs,groups,mode,args):
    R,ids,C=groups[o];R,ids,C=R[a:b],ids[a:b],C[a:b]
    q,roots=table_formula(mask,o,vs,R,ids,C,mode)
    stem=args.out/f'{mask}-{o}-{a}-{b}-{mode}'
    cnf=stem.with_suffix('.cnf');lrat=stem.with_suffix('.lrat');log=stem.with_suffix('.log')
    q.write(cnf);start=time.monotonic()
    try:
        with log.open('wb') as f:
            p=subprocess.run([args.cadical,'--lrat','--binary',str(cnf),str(lrat)],stdout=f,stderr=subprocess.STDOUT,timeout=args.seconds)
    except subprocess.TimeoutExpired:p=None
    if p is not None and p.returncode==10:
        lits={int(x) for line in log.read_text().splitlines() if line.startswith('v ') for x in line.split()[1:]}
        w=''.join(str(next(c for c in range(3) if 3*v+c+1 in lits)) for v in range(100))
        from countcut107 import validate
        validate(mask,w)
        print('VERIFIED_WITNESS',mask,w,flush=True)
        raise RuntimeError('SAT witness')
    if p is not None and p.returncode==20:
        c=subprocess.run([args.checker,str(cnf),str(lrat)],capture_output=True,text=True,timeout=300)
        assert c.returncode==0 and 'PASS' in c.stdout,c.stdout+c.stderr
        rec=dict(mask=mask,orbit=o,a=a,b=b,nrows=b-a,roots=roots,mode=mode,
                 ids_sha256=iddigest(ids),cnf_sha256=digest(cnf.read_bytes()),
                 lrat_sha256=digest(lrat.read_bytes()),
                 actions=int(re.search(r'actions=(\d+)',c.stdout).group(1)))
        line=json.dumps(rec,separators=(',',':'))
        with (args.out/'receipts.jsonl').open('a') as f:
            f.write(line+'\n');f.flush();os.fsync(f.fileno())
        print('RECEIPT '+line,flush=True)
        print('SECONDS',round(time.monotonic()-start,1),flush=True)
        cnf.unlink();lrat.unlink();log.unlink();return True
    cnf.unlink(missing_ok=True);lrat.unlink(missing_ok=True)
    print('UNKNOWN',mask,o,a,b,mode,flush=True)
    return False

def run_mask(mask,args):
    out=args.out/str(mask);out.mkdir(parents=True,exist_ok=True)
    vs,groups,info=prepare(mask,out)
    if args.replay:
        seen=set();actions=0
        for line in args.replay.read_text().splitlines():
            r=json.loads(line)
            if r['mask']!=mask:continue
            o,a,b=r['orbit'],r['a'],r['b'];R,ids,C=groups[o];R,ids,C=R[a:b],ids[a:b],C[a:b]
            assert len(ids)==r['nrows'] and iddigest(ids)==r['ids_sha256']
            assert not seen.intersection(map(int,ids));seen.update(map(int,ids))
            q,roots=table_formula(mask,o,vs,R,ids,C,r['mode']);assert roots==r['roots']
            f=out/'replay.cnf';q.write(f);assert digest(f.read_bytes())==r['cnf_sha256'];f.unlink()
            actions+=r['actions']
        print('REPLAY',mask,'checked',len(seen),'remaining',info['nonforced']-len(seen),'actions',actions,flush=True)
        return
    covered={o:np.zeros(len(ids),dtype=bool) for o,(R,ids,C) in groups.items()}
    if args.resume:
        for line in args.resume.read_text().splitlines():
            r=json.loads(line)
            if r['mask']!=mask:continue
            o,a,b=r['orbit'],r['a'],r['b'];ids=groups[o][1][a:b]
            assert len(ids)==r['nrows'] and iddigest(ids)==r['ids_sha256']
            assert not covered[o][a:b].any();covered[o][a:b]=True
    previous=sum(int(x.sum()) for x in covered.values())
    tasks=[]
    for o,(R,ids,C) in groups.items():
        # Chunk only the previously unchecked intervals, preserving every ID.
        todo=np.flatnonzero(~covered[o])
        for run in np.split(todo,np.flatnonzero(np.diff(todo)!=1)+1):
            if len(run):
                for a in range(int(run[0]),int(run[-1])+1,args.chunk):tasks.append((o,a,min(a+args.chunk,int(run[-1])+1)))
    assert sum(b-a for o,a,b in tasks)+previous==info['nonforced']
    print('PREVIOUS',mask,previous,flush=True)
    chosen=tasks[args.shard::args.shards]
    if args.max_tasks:chosen=chosen[:args.max_tasks]
    print('TASKS',mask,len(tasks),'shard',args.shard,'of',args.shards,'selected',len(chosen),'rows',sum(b-a for _,a,b in chosen),flush=True)
    def solve(o,a,b,mode,depth=0):
        if certify(mask,o,a,b,vs,groups,mode,args):return b-a
        factor='star-factor' if mode.startswith('star-') else 'cut-factor' if mode.startswith('cut-') else 'factor'
        if mode.endswith('pair') and b-a<=args.chunk//2:
            if certify(mask,o,a,b,vs,groups,factor,args):return b-a
        if b-a<=1 or (args.max_depth>=0 and depth>=args.max_depth):return 0
        m=(a+b)//2
        return solve(o,a,m,factor,depth+1)+solve(o,m,b,factor,depth+1)
    done=0
    for o,a,b in chosen:done+=solve(o,a,b,args.mode)
    print('SHARD_COMPLETE',mask,args.shard,'checked',done,'assigned',sum(b-a for _,a,b in chosen),flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--masks',type=int,nargs='+',required=True)
    p.add_argument('--out',type=Path,required=True)
    p.add_argument('--shard',type=int,required=True);p.add_argument('--shards',type=int,required=True)
    p.add_argument('--chunk',type=int,default=800);p.add_argument('--seconds',type=int,default=45)
    p.add_argument('--max-tasks',type=int,default=0)
    p.add_argument('--mode',choices=['pair','factor','cut-pair','cut-factor','star-pair','star-factor'],default='pair')
    p.add_argument('--cadical',default='cadical');p.add_argument('--checker',required=True)
    p.add_argument('--replay',type=Path)
    p.add_argument('--resume',type=Path)
    p.add_argument('--max-depth',type=int,default=-1)
    a=p.parse_args();assert 0<=a.shard<a.shards and a.chunk>0 and a.seconds>0
    a.out.mkdir(parents=True,exist_ok=True)
    for m in a.masks:assert m in EXPECTED;run_mask(m,a)

if __name__=='__main__':main()
