#!/usr/bin/env python3
"""Disjoint support-table certificates for the exact frozen mask-20 frontier.

A row selector entails every anchor color and each marked-star translation.
Conversely every selected color/translation has a supporting selector.
Distinct rows cannot simultaneously select, because their colors differ.
All additional clauses admit the single selected row as an explicit model.
"""
from pathlib import Path
import argparse, csv, hashlib, json, os, re, subprocess, time
from itertools import combinations
import numpy as np
from residual25 import original, frozen, ordered, formula
from residual_replay25 import load, merge, slice_receipts, digest_ids
from translation_replay25 import CNF
from geometry107 import census

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def prepare(im):
    vs,A,C,bad,stab=census()
    D=dict(vs=vs,A=A,C=C,bad=bad,stab=stab)
    old,C1=original(D,im)
    records=merge(load(im/'translation25-checkpoint1.b64'),load(im/'translation25-checkpoint2-delta.b64'))
    extra=json.loads((im/'translation25-mdd-extra.json').read_text())
    mask,closed=frozen(D,old,records,extra)
    assert int(mask.sum())==28708 and len(closed)==18
    assert hashlib.sha256(np.packbits(mask,bitorder='little').tobytes()).hexdigest()=='02336c32770f02062f4fbfc08f41cf3a62b39c852e945dc1b76dc06cc800c8ff'
    remain=mask.copy()
    byorbit={}
    for o in sorted(map(int,np.unique(C1[mask]))):
        byorbit[o]=ordered(D,o,mask)
    receipt_paths=[im/'residual25-receipts1.json',im/'residual25-receipts2.csv']
    for path in receipt_paths:
        for r in slice_receipts(path):
            o,a,b=r['orbit'],r['a'],r['b']
            ids=byorbit[o][2][a:b]
            assert len(ids)==b-a and digest_ids(ids)==r['ids_sha256']
            assert remain[ids].all()
            remain[ids]=False
    assert int(remain.sum())==17056 and len(np.unique(C1[remain]))==18
    print('PARENT_FRONTIER',int(remain.sum()),'sha',hashlib.sha256(np.packbits(remain,bitorder='little').tobytes()).hexdigest(),flush=True)
    return D,mask,remain,byorbit

def support_formula(o,vs,R,ids,p,mode='support'):
    q=CNF().build(o,'hybrid' if mode=='support-hybrid' else 'translate')
    assert len(R)==len(ids)==len(p)>0 and len(set(map(tuple,R)))==len(R)
    for c in range(100):
        if c not in set(p):q.add(-(313+c//10),-(323+c%10))
    start=len(q.cl)
    # Row truth includes its actual translations; those are computed from
    # the two marked stars, not guessed independently of the colors.
    literals=[]
    for row,t in zip(R,p):
        literals.append(tuple([q.x(int(v),int(c)) for v,c in zip(vs,row)]+[313+int(t)//10,323+int(t)%10]))
    sel=[q.var() for row in literals]
    q.add(*sel)
    support={}
    for s,row in zip(sel,literals):
        for x in row:
            q.add(-s,x)
            support.setdefault(x,[]).append(s)
    domains=[[q.x(int(v),c) for c in range(3)] for v in vs]+[list(range(313,323)),list(range(323,333))]
    for domain in domains:
        for x in domain:q.add(-x,*support.get(x,[]))
    # Explicit binary support among every pair of domains. This is redundant
    # semantically but propagates without traversing selector implications.
    # Bitsets also give an independent exact clause audit.
    bits={}
    for i,row in enumerate(literals):
        for x in row:bits[x]=bits.get(x,0)|(1<<i)
    for A,B in combinations(domains,2):
        for x in A:
            for y in B:
                if not (bits.get(x,0)&bits.get(y,0)):q.add(-x,-y)
    # For each admitted anchor the unique selected row is a satisfying
    # extension to *all* added table clauses. Bitsets test all rows at once.
    for i,s in enumerate(sel):bits[s]=1<<i
    universe=(1<<len(R))-1
    for clause in q.cl[start:]:
        truth=0
        for x in clause:
            z=bits.get(abs(x),0)
            truth|=z if x>0 else universe^z
        assert truth==universe,clause
    return q,len(sel)

def reconstruct_task(D,mask,byorbit,o,a,b,mode):
    vs,R,ids,p=byorbit[o]
    assert 0<=a<b<=len(ids)
    if mode.startswith('support'):
        q,n=support_formula(o,vs,R[a:b],ids[a:b],p[a:b],mode)
    elif mode=='strong':
        from strongtable25 import strongtable
        q=CNF().build(o)
        for c in range(100):
            if c not in set(p[a:b]):q.add(-(313+c//10),-(323+c%10))
        n=strongtable(q,vs,R[a:b])
    else:
        assert mode=='forward'
        from translation_replay25 import table
        q=CNF().build(o)
        for c in range(100):
            if c not in set(p[a:b]):q.add(-(313+c//10),-(323+c%10))
        n=table(q,vs,R[a:b])
    return q,ids[a:b],n

def tasks(remain,byorbit,chunk):
    for o,(_,_,ids,p) in sorted(byorbit.items(),key=lambda x:(int(remain[x[1][2]].sum()),x[0])):
        pos=np.flatnonzero(remain[ids])
        if not len(pos):continue
        # Maximal contiguous runs are split into bounded nonoverlapping pieces.
        for run in np.split(pos,np.flatnonzero(np.diff(pos)!=1)+1):
            for a in range(int(run[0]),int(run[-1])+1,chunk):
                yield o,a,min(a+chunk,int(run[-1])+1)

def check_one(D,mask,remain,byorbit,o,a,b,mode,args):
    q,ids,n=reconstruct_task(D,mask,byorbit,o,a,b,mode)
    assert remain[ids].all()
    stem=args.out/f'{o}-{a}-{b}-{mode}'
    f=stem.with_suffix('.cnf');l=stem.with_suffix('.lrat');log=stem.with_suffix('.log')
    q.write(f);start=time.monotonic()
    try:
        with log.open('wb') as out:
            r=subprocess.run([args.cadical,'--lrat','--binary',str(f),str(l)],stdout=out,stderr=subprocess.STDOUT,timeout=args.seconds)
    except subprocess.TimeoutExpired:r=None
    if r is not None and r.returncode==10:
        print('SAT_CANDIDATE',o,a,b,mode,flush=True)
        raise RuntimeError(f'SAT candidate: {log}')
    if r is not None and r.returncode==20:
        c=subprocess.run([args.checker,str(f),str(l)],capture_output=True,text=True,timeout=300)
        assert c.returncode==0 and 'PASS' in c.stdout,c.stdout+c.stderr
        actions=int(re.search(r'actions=(\d+)',c.stdout).group(1))
        rec=dict(orbit=o,a=a,b=b,nodes=n,actions=actions,cnf_sha256=sha(f),lrat_sha256=sha(l),ids_sha256=digest_ids(ids),mode=mode)
        # Flush each checked receipt before attempting another case.
        with (args.out/'receipts.jsonl').open('a') as out:
            out.write(json.dumps(rec,separators=(',',':'))+'\n');out.flush();os.fsync(out.fileno())
        print('RECEIPT '+json.dumps(rec,separators=(',',':')),flush=True)
        print('PASS_SECONDS',round(time.monotonic()-start,1),flush=True)
        f.unlink();l.unlink();log.unlink()
        return True
    f.unlink(missing_ok=True);l.unlink(missing_ok=True)
    print('UNKNOWN',o,a,b,mode,flush=True)
    return False

def main():
    p=argparse.ArgumentParser()
    p.add_argument('im',type=Path);p.add_argument('out',type=Path)
    p.add_argument('--shard',type=int,required=True);p.add_argument('--shards',type=int,required=True)
    p.add_argument('--chunk',type=int,default=190);p.add_argument('--seconds',type=int,default=75)
    p.add_argument('--cadical',default='cadical');p.add_argument('--checker',required=True)
    p.add_argument('--mode',choices=['support','support-hybrid','strong','forward'],default='support')
    p.add_argument('--replay',type=Path)
    args=p.parse_args()
    args.out.mkdir(parents=True,exist_ok=True)
    D,mask,remain,byorbit=prepare(args.im)
    if args.replay:
        seen=set();actions=0
        for line in args.replay.read_text().splitlines():
            r=json.loads(line);o,a,b=r['orbit'],r['a'],r['b']
            q,ids,n=reconstruct_task(D,mask,byorbit,o,a,b,r['mode'])
            assert n==r['nodes'] and digest_ids(ids)==r['ids_sha256'] and remain[ids].all()
            assert not seen.intersection(map(int,ids));seen.update(map(int,ids))
            f=args.out/'replay.cnf';q.write(f);assert sha(f)==r['cnf_sha256'];f.unlink()
            actions+=r['actions']
        print('REPLAY_COVERAGE',len(seen),'remaining',int(remain.sum())-len(seen),'actions',actions,flush=True)
        return
    work=list(tasks(remain,byorbit,args.chunk))
    assert sum(b-a for o,a,b in work)==int(remain.sum())
    print('TASKS',len(work),'shard',args.shard,'of',args.shards,flush=True)
    def solve(o,a,b,mode):
        if check_one(D,mask,remain,byorbit,o,a,b,mode,args):return b-a
        if b-a<=1:return 0
        m=(a+b)//2
        # Smaller parts use the alternate exact encoding if the larger support table was hard.
        nextmode='forward' if mode.startswith('support') else 'support'
        return solve(o,a,m,nextmode)+solve(o,m,b,nextmode)
    covered=0
    for i,(o,a,b) in enumerate(work):
        if i%args.shards==args.shard:covered+=solve(o,a,b,args.mode)
    print('SHARD_COMPLETE',args.shard,'checked',covered,flush=True)

if __name__=='__main__':main()
