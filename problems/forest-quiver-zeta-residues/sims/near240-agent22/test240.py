#!/usr/bin/env python3
"""Fail-closed replay checks. Archive core list is checked by the field job."""
import json,sys,ast
from core240 import enumerate_cores

def field():
    s,c,t=enumerate_cores()
    assert len(c)==1035 and len(t)==216
    assert [s['vertices_'+str(n)] for n in range(3,7)]==[4,76,396,559]
    h=[tuple(map(int,l.split())) for l in open('a240-upper-hits.txt') if l.strip()]
    assert sorted(h)==[(879115974674678129,1,119,120),(1024296299439564428,1,119),(3730516889180502364,119,120),(3875697213945388663,119)]
    S=json.load(open('a240-survivors.json'));assert len(S)==4
    assert sorted(x[0] for x in S)==[[1,119],[119],[119],[119]]
    assert json.load(open('a240-cores.json'))==json.load(open('expected-cores.json'))
    assert len(json.load(open('a240-cores.json')))==30
    assert all(x[-1]==6786 for x in json.load(open('a240-cores.json')))
    mass=[l.strip() for l in open('mass.log')]
    assert mass==['k=7 lim=453 left=49568 table=4114144 right=33895457 hits=0','k=8 lim=332 left=159551 table=13242733 right=9711125 hits=0','k=9 lim=211 left=10719 table=889677 right=6874244 hits=0','k=10 lim=90 left=88 table=7304 right=5933 hits=0'],mass
    print('PASS geometry, projections, full field and bounded mass replay')

def close(indices,kind):
    for i in indices:
        f=f'a240-{kind}-{i}-2-117.json'
        result=json.load(open(f));assert not result,(f,len(result),result[:3])
    print('PASS empty residual lists',kind,indices)
if __name__=='__main__':
    if sys.argv[1]=='field':field()
    else:close(list(map(int,sys.argv[2:])),sys.argv[1])
