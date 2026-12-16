#!/usr/bin/env python3
"""Require exact complete rank coverage before accepting a sharded bound."""
import argparse,pathlib,sys,json,hashlib
root=pathlib.Path(__file__).resolve().parent
sys.path.insert(0,str(root/'base'))
from tight import good_symmetric

def check(n,g,paths,minimum=False,manifest=None):
    values={};sources={};inputs=[];den=good_symmetric(n)
    for path in paths:
        text=pathlib.Path(path).read_text()
        results=[];local={}
        for line in text.splitlines():
            fields=line.split()
            if fields[:1]==['rank']:
                d=int(fields[1]);value=int(fields[fields.index('hex')+1],16)
                assert d not in local,('duplicate rank within shard',d,path)
                assert value>=0
                local[d]=value
            elif fields[:1]==['RESULT']:
                assert int(fields[1])==n and int(fields[2])==g,('wrong parameters',path)
                assert int(fields[fields.index('denominator')+1],16)==den,('wrong denominator',path)
                results.append(fields)
        assert results,('unfinished shard',path)
        assert len(results)==1,('multiple shard footers',path)
        fields=results[0];first,last=int(fields[3]),int(fields[4])
        assert set(local)==set(range(first,last+1)),('shard coverage',path)
        assert sum(local.values())==int(fields[fields.index('numerator')+1],16),('shard sum',path)
        inputs.append({'path':str(path),'sha256':hashlib.sha256(text.encode()).hexdigest(),
                       'first':first,'last':last})
        for d,value in local.items():
            assert minimum or d not in values,('duplicate rank',d,path)
            if d not in values or value<values[d]:values[d]=value;sources[d]=str(path)
    assert set(values)==set(range(2,2*n+1)),('incomplete coverage',sorted(set(range(2,2*n+1))-set(values)),sorted(set(values)-set(range(2,2*n+1))))
    num=sum(values.values())
    print('COMPLETE',n,g,'ranks',len(values),'ratio',num/den,'success',num<den)
    print('numerator',hex(num));print('denominator',hex(den))
    if manifest:
        output={'n':n,'g':g,'selection':'minimum of valid bounds' if minimum else 'disjoint shards',
                'numerator':hex(num),'denominator':hex(den),'success':num<den,
                'inputs':inputs,'ranks':[{'d':d,'bound':hex(values[d]),'source':sources[d]} for d in sorted(values)]}
        pathlib.Path(manifest).write_text(json.dumps(output,indent=2)+'\n')
    return num,den

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('--g',type=int,required=True);p.add_argument('logs',nargs='+')
    p.add_argument('--minimum',action='store_true',help='allow overlap and retain the least valid bound at each rank')
    p.add_argument('--manifest',help='write exact selected ranks, source hashes and total')
    a=p.parse_args();check(a.n,a.g,a.logs,a.minimum,a.manifest)
