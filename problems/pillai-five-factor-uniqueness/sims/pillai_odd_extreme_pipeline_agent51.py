#!/usr/bin/env python3
"""Exact segmented prime census of the two residual extreme-ratio prefixes."""
import argparse, collections, hashlib, json, math, os, pathlib, subprocess

STAGES=[
    ('180000','200000','2000','50000','8','15000','0'),
    ('1500000','1000000','12000','250000','18','30000','0'),
    ('15000000','1000000','50000','1000000','60','50000','777'),
    ('30000000','2000000','100000','1000000','100','100000','919'),
]

def primes_to(n):
    z=bytearray(b'\1')*(n+1);z[:2]=b'\0\0'
    for p in range(2,math.isqrt(n)+1):
        if z[p]:z[p*p::p]=b'\0'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if z[p]]

def intervals(path,low,high,den):
    out=[]
    for line in open(path):
        *pp,A,B,a,lo,hi=map(int,line.split())
        if B<=100000*a*a:continue
        lo=max(lo,((2*den+low)*B+a*den-1)//(a*den));hi=min(hi,((2*den+high)*B-1)//(a*den))
        if lo<=hi:out.append((*pp,A,B,a,lo,hi))
    out.sort();assert {r[:4] for r in out}=={(17,29,659,90911),(17,29,659,90917)}
    return out

def partition(rows,shards,shard):
    total=sum(r[-1]-r[-2]+1 for r in rows)
    start,end=total*shard//shards,total*(shard+1)//shards
    offset=0;selected=[]
    for *v,lo,hi in rows:
        width=hi-lo+1;left=max(start,offset);right=min(end,offset+width)
        if left<right:selected.append((*v,lo+left-offset,lo+right-offset-1))
        offset+=width
    assert sum(r[-1]-r[-2]+1 for r in selected)==end-start
    return selected

def tasks(rows):
    for *pp,A,B,a,lo,hi in rows:
        z=bytearray(b'\1')*(hi-lo+1)
        for p in primes_to(math.isqrt(hi)):
            j=max(p*p,((lo+p-1)//p)*p)-lo
            if j<len(z):z[j::p]=b'\0'*((len(z)-1-j)//p+1)
        for j,t in enumerate(z):
            q=lo+j
            if t and B%q and math.gcd(122*A,2*q-1)==1:yield (*pp,A,B,a,q)

def key(t):return (*t[:4],t[-1])
def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()

def pair_check(t,fields,trial):
    pp=t[:4];A,B,a,q=t[4:];out=[]
    for piece in ' '.join(fields).split(';'):
        x,y=map(int,piece.split())
        assert q<x<y and x%2==1 and y%2==1
        assert B*(2*q-1)*(2*x-1)*(2*y-1)+1==122*A*q*x*y
        div=None
        for z in (x,y):
            for p in trial:
                if p*p>z:break
                if z%p==0:div=(z,p,z//p);break
            if div:break
        if div:assert div[0]==div[1]*div[2] and min(div[1:])>1
        out.append({'prefix':pp,'q':q,'x':x,'y':y,'factor':div})
    return out

def main():
    p=argparse.ArgumentParser();p.add_argument('prefixes');p.add_argument('checker');p.add_argument('low',type=int);p.add_argument('high',type=int);p.add_argument('den',type=int)
    p.add_argument('--shards',type=int,required=True);p.add_argument('--shard',type=int,required=True);p.add_argument('--threads',type=int,default=4);p.add_argument('--workdir',required=True);p.add_argument('--stage-count',type=int,default=4);a=p.parse_args()
    assert 0<=a.shard<a.shards and 0<=a.low<a.high<=2*a.den and 1<=a.stage_count<=len(STAGES)
    rows=intervals(a.prefixes,a.low,a.high,a.den);selected=partition(rows,a.shards,a.shard)
    all_tasks=list(tasks(selected));assert len(set(map(key,all_tasks)))==len(all_tasks)
    pending=all_tasks;done={};pairs=[];receipts=[];trial=primes_to(1000000)
    work=pathlib.Path(a.workdir);work.mkdir(parents=True,exist_ok=True);checker=str(pathlib.Path(a.checker).resolve())
    print('SHARD',json.dumps({'shard':a.shard,'segments':selected,'compatible':len(all_tasks)}),flush=True)
    for i,stage in enumerate(STAGES[:a.stage_count],1):
        if not pending:break
        pin=work/f'stage{i}.in';pout=work/f'stage{i}.out';perr=work/f'stage{i}.err'
        manifest=''.join(' '.join(map(str,t))+'\n' for t in pending)
        # Reuse only a matching complete stage in the same pinned checker run.
        if not (pin.exists() and pin.read_text()==manifest and pout.exists() and len(pout.read_text().splitlines())==len(pending)):
            pin.write_text(manifest)
            with pin.open() as fi,pout.open('w') as fo,perr.open('w') as fe:
                subprocess.run([checker,*stage],stdin=fi,stdout=fo,stderr=fe,check=True,env={**os.environ,'OMP_NUM_THREADS':str(a.threads)})
        lines=[l.split() for l in pout.open()];assert len(lines)==len(pending)
        stats=collections.Counter();nxt=[];tests=0
        for t,line in zip(pending,lines):
            assert tuple(map(int,line[:5]))==key(t)
            st=int(line[5]);assert st in (0,1,2),line
            stats[st]+=1;tests+=int(line[6]);k=key(t)
            if st==0:nxt.append(t);continue
            assert k not in done
            if st==2:
                evidence=pair_check(t,line[8:],trial);pairs.extend(evidence)
                done[k]='composite_pairs' if all(e['factor'] for e in evidence) else 'pair_unresolved'
            else:done[k]='no_pair'
        receipts.append({'stage':i,'args':stage,'input':len(pending),'statuses':dict(stats),'tests':tests,'in_sha256':digest(pin),'out_sha256':digest(pout)})
        print('STAGE',json.dumps(receipts[-1],sort_keys=True),flush=True);pending=nxt
    unresolved={key(t) for t in pending};assert not unresolved.intersection(done) and len(done)+len(unresolved)==len(all_tasks)
    records=[]
    for *v,lo,hi in selected:
        pp=tuple(v[:4]);ts=[t for t in all_tasks if t[:4]==pp and lo<=t[-1]<=hi]
        counts=collections.Counter(done.get(key(t),'factor_unresolved') for t in ts)
        records.append({'prefix':pp,'interval':[lo,hi],'raw':hi-lo+1,'compatible':len(ts),'statuses':dict(counts)})
    summary={'band':[a.low,a.high,a.den],'shard':a.shard,'shards':a.shards,'global_intervals':[list(r) for r in rows], 'records':records,'receipts':receipts,'pairs':pairs,'unresolved':len(unresolved)+sum(v=='pair_unresolved' for v in done.values())}
    (work/'summary.json').write_text(json.dumps(summary,indent=2,sort_keys=True)+'\n')
    print('SUMMARY',json.dumps(summary,sort_keys=True),flush=True)
if __name__=='__main__':main()
