#!/usr/bin/env python3
"""Validate complete shard coverage, then combine exact aggregate counts."""
import hashlib,json,sys
from pathlib import Path
EXPECTED={2:(3899115,[2138514,1570146,190455],"589da44bffc666fd6832e9917fc5e0603de30aff5bb38b029c2095dfff9d9c35"),3:(1412200,[753427,580139,78634],"1319dfde1e7d595863a9d1122b1197377e9e61072ebf38e647823d3581ca6875")}

def shard(dim,group,groups,input_file,output,*packfiles):
    n,expected,sha=EXPECTED[dim]
    h=hashlib.sha256(); kvec=bytearray(); counts=[0]*3
    with open(input_file,'rb') as f:
        for line in f:
            h.update(line); row=list(map(int,line.split())); assert len(row)==6 and 0<=row[0]<=2
            kvec.append(row[0]); counts[row[0]]+=1
    assert (len(kvec),counts,h.hexdigest())==(n,expected,sha)
    width=len(packfiles); totals=[0]*10; strata=[0]*3; survivors=[]; processed=0
    for j,path in enumerate(packfiles):
        expected_ids=range(width*group+j,n,width*groups)
        seen=0
        with open(path) as f:
            for i,line in enumerate(f):
                row=list(map(int,line.split())); assert len(row)==12 and i<len(expected_ids)
                idx,k,cand,prof,nodes,good,pack,leaf,h0,h1,h2,h3=row
                assert idx==expected_ids[i] and k==kvec[idx] and cand==h0+h1+h2+h3 and leaf in (0,1)
                strata[k]+=1; seen+=1; processed+=1
                for a,v in enumerate(row[2:]):totals[a]+=v
                if leaf:survivors.append(idx)
        assert seen==len(expected_ids),(path,seen,len(expected_ids))
    result=dict(dim=dim,group=group,groups=groups,width=width,input_sha=sha,input_count=n,input_strata=expected,processed=processed,strata=strata,totals=totals,survivors=survivors)
    Path(output).write_text(json.dumps(result,sort_keys=True)+'\n')
    print(json.dumps(result,sort_keys=True))

def aggregate(dim,groups,directory):
    n,expected,sha=EXPECTED[dim]; ss=[json.loads(p.read_text()) for p in Path(directory).glob('summary-*.json')]
    assert len(ss)==groups and sorted(s['group'] for s in ss)==list(range(groups))
    assert all((s['dim'],s['groups'],s['input_sha'],s['input_count'],s['input_strata'])==(dim,groups,sha,n,expected) for s in ss)
    assert len({s['width'] for s in ss})==1
    strata=[sum(s['strata'][k] for s in ss) for k in range(3)]; totals=[sum(s['totals'][k] for s in ss) for k in range(10)]
    survivors=sorted(i for s in ss for i in s['survivors']); assert len(set(survivors))==len(survivors)==totals[5]
    assert sum(s['processed'] for s in ss)==n and strata==expected
    result=dict(dim=dim,groups=groups,input_sha=sha,processed=n,strata=strata,totals=dict(zip(['candidates','profiles','nodes','joint','pack','leaves','k0','k1','k2','k3'],totals)),survivors=survivors)
    print('TYPE3_AGGREGATE '+json.dumps(result,sort_keys=True))
    Path('aggregate.json').write_text(json.dumps(result,sort_keys=True)+'\n')

if __name__=='__main__':
    mode,dim,*args=sys.argv[1:]; dim=int(dim)
    if mode=='shard': shard(dim,int(args[0]),int(args[1]),*args[2:])
    elif mode=='aggregate': aggregate(dim,int(args[0]),args[1])
    else: raise ValueError(mode)
