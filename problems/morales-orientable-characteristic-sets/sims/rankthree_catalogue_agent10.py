#!/usr/bin/env python3
"""Rank-three census extension of A91's exact determinant and orientation scan.
Input is the Matsumoto colex database (xz, pinned external Git blob).
No candidate is certified by timeout; all unresolved rows are retained.
"""
import argparse, collections, itertools, json, lzma, signal, time
from characteristic_scan91 import classify, Limit, alarm

def mask(t):
    return sum(1<<i for i in t)

def prep(n, path, shard, shards):
    """Return all simple minimal-shape candidates in this shard, density sorted.
    A smallest counterexample has no point on fewer than two rich lines:
    after deleting such a point a char-zero representation extends by
    a generic point on its unique prescribed line, or generically in the plane.
    Parallel/loop cases similarly reduce. No other pruning is used.
    """
    T=sorted(itertools.combinations(range(n),3),key=lambda t:tuple(reversed(t)))
    pairs=list(itertools.combinations(range(n),2));pi={t:i for i,t in enumerate(pairs)}
    pm=[mask(t) for t in pairs]
    tm=[mask(t) for t in T]
    tp=[tuple((pi[ab],c) for ab,c in ((t[:2],t[2]),((t[0],t[2]),t[1]),(t[1:],t[0]))) for t in T]
    stat=collections.Counter();out=[]
    with lzma.open(path,'rt') as f:
        for i,line in enumerate(f):
            s=line.strip()
            assert len(s)==len(T) and set(s)<=set('0*'),(i,s)
            stat['catalogue_total']+=1
            if i%shards!=shard:continue
            stat['shard_total']+=1
            # A pair is dependent iff all n-2 triples through it are nonbases.
            C=pm.copy();N=[]
            for j,c in enumerate(s):
                if c=='0':
                    N.append(tm[j])
                    for k,u in tp[j]:C[k]|=1<<u
            if any(m.bit_count()==n for m in C):continue
            stat['simple']+=1
            H=tuple(sorted(set(m for m in C if m.bit_count()>2)))
            degrees=[sum(bool(m>>v&1) for m in H) for v in range(n)]
            if min(degrees)<2:
                stat['low_rich_degree']+=1;continue
            stat['retained']+=1
            out.append((len(N),i,H,N))
    out.sort(reverse=True)
    return stat,out

def rankline(n,H):
    R=[3]*(1<<n);R[0]=0
    for i in range(n):R[1<<i]=1
    for i,j in itertools.combinations(range(n),2):R[(1<<i)|(1<<j)]=2
    for h in H:
        s=h
        while s:
            if s.bit_count()>=3:R[s]=2
            s=(s-1)&h
    return tuple(R)

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('catalogue')
    ap.add_argument('--n',type=int,required=True,choices=[10,11])
    ap.add_argument('--shards',type=int,default=1)
    ap.add_argument('--shard',type=int,default=0)
    ap.add_argument('--timeout',type=int,default=5)
    ap.add_argument('--out',default='result/cases.jsonl')
    ap.add_argument('--stop-on-candidate',action='store_true')
    a=ap.parse_args();n=a.n;t=time.time()
    signal.signal(signal.SIGALRM,alarm)
    stats,rows=prep(n,a.catalogue,a.shard,a.shards)
    expected={10:10037,11:298491}[n]
    assert stats['catalogue_total']==expected,(stats,expected)
    print('PREP',n,a.shard,a.shards,dict(stats),time.time()-t,flush=True)
    counts=collections.Counter()
    with open(a.out,'w') as f:
        for k,(_,i,H,N) in enumerate(rows):
            R=rankline(n,H)
            assert all(R[m]==2 for m in N)
            # All field and sign classification is delegated to A91's pinned scanner.
            signal.alarm(a.timeout)
            try:
                status,details=classify(R,n,3,'cadical')
            except Limit as e:
                status,details='unresolved',{'reason':str(e)}
            except Exception as e:
                status,details='error',{'reason':repr(e)}
            finally:
                signal.alarm(0)
            counts[status]+=1
            rec={'index':i,'n':n,'r':3,'status':status,'lines':H,'nonbases':N,**details}
            f.write(json.dumps(rec)+'\n');f.flush()
            if status in ('candidate','orientation_unresolved','unresolved','error'):
                print('CASE',json.dumps(rec),flush=True)
            if k%250==0:print('PROGRESS',k+1,len(rows),dict(counts),round(time.time()-t,2),flush=True)
            if status=='candidate' and a.stop_on_candidate:break
    print('SUMMARY',json.dumps({'n':n,'shard':a.shard,'shards':a.shards,'prep':dict(stats),'counts':dict(counts),'processed':sum(counts.values()),'retained':len(rows),'seconds':time.time()-t}),flush=True)
if __name__=='__main__':main()
