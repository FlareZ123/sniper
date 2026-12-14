#!/usr/bin/env python3
"""Require exact complete rank coverage before accepting a sharded bound."""
import argparse,pathlib,sys
root=pathlib.Path(__file__).resolve().parent
sys.path.insert(0,str(root/'base'))
from tight import good_symmetric

def check(n,g,paths):
    values={};den=good_symmetric(n)
    for path in paths:
        text=pathlib.Path(path).read_text()
        results=[]
        for line in text.splitlines():
            fields=line.split()
            if fields[:1]==['rank']:
                d=int(fields[1]);value=int(fields[fields.index('hex')+1],16)
                assert d not in values,('duplicate rank',d,path)
                assert value>=0
                values[d]=value
            elif fields[:1]==['RESULT']:
                assert int(fields[1])==n and int(fields[2])==g,('wrong parameters',path)
                assert int(fields[fields.index('denominator')+1],16)==den,('wrong denominator',path)
                results.append(fields)
        assert results,('unfinished shard',path)
    assert set(values)==set(range(2,2*n+1)),('incomplete coverage',sorted(set(range(2,2*n+1))-set(values)),sorted(set(values)-set(range(2,2*n+1))))
    num=sum(values.values())
    print('COMPLETE',n,g,'ranks',len(values),'ratio',num/den,'success',num<den)
    print('numerator',hex(num));print('denominator',hex(den))
    return num,den

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('--g',type=int,required=True);p.add_argument('logs',nargs='+')
    a=p.parse_args();check(a.n,a.g,a.logs)
