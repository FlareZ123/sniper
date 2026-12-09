#!/usr/bin/env python3
"""Exact prefix extrema, adaptive partition, and sharded distinct-node shape-only certificate (Agent35, based on Agent21)."""
import argparse, concurrent.futures, functools, json, math, os, re, subprocess
from collections import Counter
from fractions import Fraction
from pathlib import Path

def mul(p,q):
    c=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): c[i+j]+=a*b
    return c

@functools.lru_cache(None)
def H(t):
    p=[1]
    for k in range(1,t+1): p=mul(p,[k,1])
    return p

@functools.lru_cache(None)
def prefixes(ds,sign):
    out=[((1,),1)]; p=[1]; den=1
    for d in ds:
        den*=d; p=mul(p,[d,sign]); out.append((tuple(p),den))
    return tuple(out)

@functools.lru_cache(None)
def holds(t,ds,signs):
    neg=tuple(sorted(d for d,s in zip(ds,signs) if s==-1))
    pos=tuple(sorted(d for d,s in zip(ds,signs) if s==1))
    h=H(t); f=math.factorial(t)
    for p,dp in prefixes(neg,-1):
        for q,dq in prefixes(pos,1):
            den=dp*dq
            if any(v*f>den*(h[k] if k<len(h) else 0)
                   for k,v in enumerate(mul(p,q))): return False
    return True

def pass_tail(r,Q,L):
    l=len(L)
    for j in range(l,r):
        u=max(Q+j-l,Q+1)
        ds=tuple(max(abs(j-i),u-L[i]) if i<l else abs(j-i)
                 for i in range(r) if i!=j)
        signs=tuple(-1 if i<j else 1 for i in range(r) if i!=j)
        if not holds(Q,ds,signs): return False
    return True

def leaves(r):
    out=[]; todo=[(1,()),(1,(0,))]
    while todo:
        Q,L=todo.pop()
        assert Q<=3*r, "analytic prefix cutoff violated"
        if pass_tail(r,Q,L): out.append((Q,L))
        else:
            todo.append((Q+1,L))
            if len(L)<r: todo.append((Q+1,L+(Q,)))
    return sorted(out)

def envelope(k,absolute=False):
    pp=prefixes(tuple(range(1,k+1)),1)
    pn=prefixes(tuple(range(1,k+1)),-1)
    E=[Fraction(0)]*(k+1)
    for p in range(k+1):
        for q in range(k-p+1):
            a,da=pn[p]; b,db=pp[q]; den=da*db
            for d,v in enumerate(mul(a,b)):
                E[d]=max(E[d],Fraction(abs(v) if absolute else v,den))
    return E

def threshold(r,absolute=False):
    k=r-1; E=envelope(k,absolute); lo=k; hi=3*r-1
    def passed(t):
        h=H(t); den=math.factorial(t)
        return all(h[d]*v.denominator>=den*v.numerator for d,v in enumerate(E))
    assert passed(hi)
    while lo<hi:
        t=(lo+hi)//2
        if passed(t): hi=t
        else: lo=t+1
    return lo

def cases(r):
    a=leaves(r)
    assert all(len(L)<r for Q,L in a), "all-low leaf needs univariate specialization"
    return [(Q,L) for Q,L in a if len(L)>=2]

def ntuples(r,Q,L): return math.comb(Q+r,r-len(L))

def assignment(r,cs,n):
    groups=[[] for _ in range(n)]; weights=[0]*n
    def weight(i):
        Q,L=cs[i]
        return ntuples(r,Q,L)*max(1,Q-L[1])*(r-len(L))
    for i in sorted(range(len(cs)),key=lambda i:(-weight(i),i)):
        j=min(range(n),key=lambda j:(weights[j],j))
        groups[j].append(i);weights[j]+=weight(i)
    return [sorted(g) for g in groups]

def run(r,cs,ids,exe,workers,out):
    def one(i):
        Q,L=cs[i]
        p=subprocess.run([exe,str(r),str(Q),*map(str,L)],capture_output=True,text=True)
        a=re.search(r'tuples=(\d+) reconstructed=(\d+) neg=(\d+) bad_tuples=(\d+)',p.stdout)
        b=re.search(r'shift_stages=(\d+) checked=(\d+) bad=(\d+)',p.stdout)
        if p.returncode not in (0,1) or not a or not b:
            raise RuntimeError((i,Q,L,p.returncode,p.stdout,p.stderr))
        t,recon,raw,bt=map(int,a.groups())
        stages,checks,bad=map(int,b.groups())
        assert t==ntuples(r,Q,L) and 0<=recon<=t and (p.returncode==0)==(bad==0)
        return dict(i=i,Q=Q,L=list(L),tuples=t,reconstructed=recon,raw_neg=raw,bad_tuples=bt,
                    stages=stages,checks=checks,bad=bad,
                    detail=p.stdout if raw or bad else "")
    total=Counter()
    # Persist completed leaves as they finish; failures do not suppress other leaves.
    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool, open(out,'w') as f:
        for fut in concurrent.futures.as_completed([pool.submit(one,i) for i in ids]):
            row=fut.result()
            f.write(json.dumps(row,sort_keys=True)+'\n');f.flush()
            total.update(cases=1,tuples=row['tuples'],reconstructed=row['reconstructed'],
                         raw_neg=row['raw_neg'],checks=row['checks'],bad=row['bad'])
            if row['raw_neg'] or row['bad']:
                print('REPAIR',json.dumps(row),flush=True)
            if total['cases']%25==0: print('progress',dict(total),flush=True)
    assert total['cases']==len(ids)
    print('SHARD_RESULT',dict(total),flush=True)
    # Merge handles any residual sign failure after all shards have reported.

def merge(r,cs,directory):
    seen=set();totals=Counter();files=sorted(Path(directory).rglob('*.jsonl'))
    assert files
    for path in files:
        for line in path.read_text().splitlines():
            row=json.loads(line);i=row['i'];assert 0<=i<len(cs) and i not in seen
            Q,L=cs[i]
            assert (row['Q'],tuple(row['L']))==(Q,L)
            assert row['tuples']==ntuples(r,Q,L) and 0<=row['reconstructed']<=row['tuples']
            seen.add(i);totals.update(cases=1,tuples=row['tuples'],reconstructed=row['reconstructed'],
                    raw_neg=row['raw_neg'],checks=row['checks'],bad=row['bad'])
            if row['bad']: print('RESIDUAL',json.dumps(row),flush=True)
    assert seen==set(range(len(cs))), (len(seen),len(cs))
    assert totals['tuples']==sum(ntuples(r,Q,L) for Q,L in cs)
    print('CERTIFICATE_RESULT',r,'leaves',len(leaves(r)),dict(totals),flush=True)
    assert totals['bad']==0, "mandatory distinct-node shifts insufficient"

def main():
    p=argparse.ArgumentParser()
    p.add_argument('rank',type=int,nargs='?',default=10)
    p.add_argument('--thresholds',type=int,nargs='*')
    p.add_argument('--exe',default='./cert-lazy')
    p.add_argument('--shards',type=int,default=1)
    p.add_argument('--shard',type=int,default=0)
    p.add_argument('--workers',type=int,default=min(4,os.cpu_count() or 1))
    p.add_argument('--out',default='certificate.jsonl')
    p.add_argument('--merge')
    p.add_argument('--plan',action='store_true')
    a=p.parse_args()
    if a.thresholds is not None:
        for r in a.thresholds: print(r,threshold(r),threshold(r,True),flush=True)
        return
    assert a.rank>=2 and 0<=a.shard<a.shards and a.workers>=1
    cs=cases(a.rank)
    groups=assignment(a.rank,cs,a.shards)
    print('rank',a.rank,'leaves',len(leaves(a.rank)),'nontrivial',len(cs),
          'tuples',sum(ntuples(a.rank,Q,L) for Q,L in cs),flush=True)
    if a.plan:
        for j,g in enumerate(groups):
            print(j,len(g),sum(ntuples(a.rank,*cs[i]) for i in g),flush=True)
    elif a.merge: merge(a.rank,cs,a.merge)
    else: run(a.rank,cs,groups[a.shard],a.exe,a.workers,a.out)

if __name__=='__main__': main()
