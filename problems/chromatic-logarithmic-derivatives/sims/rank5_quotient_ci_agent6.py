#!/usr/bin/env python3
"""Plan balanced two-coordinate shards and independently join their certificates."""
import collections, functools, json, pathlib, re, sys
from rank5_quotient_prepare_agent6 import REPS,data,burnside

@functools.lru_cache(None)
def bounded(p,cap,L):
    if p==0:return int(cap>=0)
    if cap<p:return 0
    return sum(bounded(p-1,cap-x,L) for x in range(1,min(2*L,cap-p+1)+1))

def can_prefix(v,A):
    for a in A:
        for i,x in enumerate(v):
            if a[i]>=len(v):break
            if x<v[a[i]]:break
            if x>v[a[i]]:return False
    return True

def plan(lengths,batches):
    assert 1<=batches<=48 and all(6<=L<=13 for L in lengths) and len(set(lengths))==len(lengths)
    A=[data(s)[0] for s in REPS]; tasks=[]
    for L in lengths:
        for i,s in enumerate(REPS):
            p=len(s)
            if p<=6: groups=[(1,2*L,1,2*L)]
            elif p==7: groups=[(a,a,1,2*L) for a in range(1,2*L+1)]
            else: groups=[(a,a,c,c) for a in range(1,2*L+1) for c in range(1,2*L+1)]
            for a,b,c,d in groups:
                # A non-proof workload estimate; all rectangles, even empty ones, are included.
                weight=0
                for x in range(a,b+1):
                    for y in range(c,d+1):
                        if can_prefix([x,y],A[i]):
                            stab=sum(g[0]==0 and g[1]==1 for g in A[i]); weight+=bounded(p-2,55-L-x-y,L)/max(1,stab)
                tasks.append((weight,(L,i,a,b,c,d)))
    workers=[[] for _ in range(4*batches)]; loads=[0.0]*len(workers)
    for w,t in sorted(tasks,reverse=True):
        j=min(range(len(workers)),key=lambda k:(loads[k],len(workers[k]))); workers[j].append(t); loads[j]+=w
    out=[]
    for j in range(batches):
        row={'batch':j}
        for k in range(4):row[f't{k}']='\n'.join(' '.join(map(str,t)) for t in workers[4*j+k])
        out.append(row)
    print(json.dumps({'include':out},separators=(',',':')))

def verify(lengths,root):
    A=[data(s)[0] for s in REPS]; sums=collections.defaultdict(collections.Counter);cells=collections.defaultdict(collections.Counter)
    expected=collections.defaultdict(collections.Counter);seen=collections.defaultdict(collections.Counter); lift=collections.defaultdict(collections.Counter)
    task_files=sorted(root.rglob('task-*.log'));assert task_files
    for path in task_files:
        s=path.read_text();rows=re.findall(r'^TASK (\d+) (\d+) (\d+) (\d+) (\d+) (\d+) raw (\d+) simple (\d+) failed (\d+) nodes (\d+) tangent (\d+) cap (\d+) basis (\d+) builds (\d+)$',s,re.M)
        z=re.findall(r'^TOTAL tests (\d+) failed (\d+) nodes (\d+) maxdepth (\d+)$',s,re.M);assert len(z)==1,(path,z)
        tot=collections.Counter()
        for row in rows:
            L,i,a,b,c,d,r,t,f,n,ta,ca,ba,rb=map(int,row);assert L in lengths and 0<=i<16 and 1<=a<=b<=2*L and 1<=c<=d<=2*L
            for x in range(a,b+1):
                for y in range(c,d+1):cells[L,i][x,y]+=1
            sums[L,i].update(raw=r,simple=t,failed=f,nodes=n,tangent=ta,capacity=ca,basis=ba,builds=rb);tot.update(simple=t,failed=f,nodes=n)
        t,f,n,dep=map(int,z[0]);assert (t,f,n)==(tot['simple'],tot['failed'],tot['nodes'])
        err=path.with_suffix('.err').read_text();fs=re.findall(r'^L=(\d+) FAIL (\d+) M=(\d+):((?: \d+)+) h:$',err,re.M)
        assert len(fs)==f,(path,len(fs),f)
        for L,i,M,ls in fs:
            L,i,M=map(int,(L,i,M));key=(i,M,tuple(map(int,ls.split())));expected[L][key]+=1
    for path in sorted(root.rglob('lift-*.log')):
        L=int(path.stem.split('-')[1]);assert L in lengths;s=path.read_text();rows=re.findall(r'^profile (\d+) M=(\d+):((?: \d+)+) raw (\d+) tested (\d+) failed (\d+)$',s,re.M);raw=tested=0
        for i,M,ls,r,t,f in rows:
            key=(int(i),int(M),tuple(map(int,ls.split())));seen[L][key]+=1;assert int(f)==0;raw+=int(r);tested+=int(t)
        z=re.findall(r'^profiles (\d+) raw (\d+) nonsimple (\d+) prior (\d+) tests (\d+) witnesses (\d+) unresolved (\d+) exact (\d+) nodes (\d+) depth (\d+)$',s,re.M);assert len(z)==1,(path,z)
        p,r,n,prior,t,w,u,e,node,dep=map(int,z[0]);assert p==len(rows) and r==raw and t==tested and r==n+prior+t and w==u==0
        lift[L].update(profiles=p,raw=r,nonsimple=n,prior=prior,tests=t,witnesses=w,unresolved=u,exact=e,nodes=node)
    for L in lengths:
        total=collections.Counter()
        for i,s in enumerate(REPS):
            assert cells[L,i]==collections.Counter({(x,y):1 for x in range(1,2*L+1) for y in range(1,2*L+1)}),(L,i,'rectangle coverage')
            c=sums[L,i];assert c['raw']==burnside(s,A[i],55-L,L),(L,i,c)
            total.update(c);print('CORE',L,i,dict(c))
        assert expected[L]==seen[L] and all(x==1 for x in expected[L].values()) and len(expected[L])==total['failed']==lift[L]['profiles'],(L,'exception join',len(expected[L]),len(seen[L]))
        print('COMPLETE',L,'quotient',dict(total),'lift',dict(lift[L]),'16 Burnside counts, complete disjoint rectangles, exact exception join PASS',flush=True)

if __name__=='__main__':
    lengths=list(map(int,sys.argv[2].split(',')))
    if sys.argv[1]=='plan':plan(lengths,int(sys.argv[3]))
    elif sys.argv[1]=='verify':verify(lengths,pathlib.Path(sys.argv[3]))
    else:raise ValueError(sys.argv[1])
