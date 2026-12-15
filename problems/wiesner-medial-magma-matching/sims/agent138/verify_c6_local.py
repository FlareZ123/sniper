#!/usr/bin/env python3
"""Coverage audit of local C6 exact projection and checked SAT ledgers.
Does not substitute for the mathematical map or replaying the LRAT checker.
"""
import argparse, hashlib, itertools as it, math, re
from pathlib import Path
from rank_c6_f0 import groups
IDS=(1391,1397,1398,1419,1420,1421,1438,1445,1451,1452,1453,1455,1459,1470)
BASE=7;B=6

def decode(v):
    cs=[]
    for _ in range(8):cs.append(v%BASE);v//=BASE
    return v,tuple(cs[::-1])

def check_pack(path,supports,restored):
    expected={}
    for idx in IDS:
        h=[12-s.bit_count() for s in supports[idx]]
        for code in groups(supports[idx]):
            for w in range(8) if restored else (-1,):
                lb=[int(z==0)+int(z==w)*(h[z]-5+int(z==0)) for z in range(8)]
                slack=B-sum(lb)
                if slack>=0:expected[idx,code,w]=(lb,math.comb(slack+8,8))
    rows={};survivors=[];total=0
    for line in Path(path).read_text().splitlines():
        a=line.split();idx,code,w=map(int,a[:3]);key=(idx,code,w)
        assert key in expected and key not in rows,key
        lb,count=expected[key];assert int(a[4])==count
        vals=list(map(int,a[8:]));assert len(vals)==len(set(vals))==int(a[5])
        assert a[3]==('PASS' if vals else 'EXCLUDE')
        for v in vals:
            D,cs=decode(v);assert D>=0 and D+sum(cs)==B and all(x>=y for x,y in zip(cs,lb))
            survivors.append((*key,v))
        rows[key]=set(vals);total+=count
    assert set(rows)==set(expected),(len(rows),len(expected),set(expected)-set(rows))
    return rows,survivors,total

def check_match(path,survivors):
    seen=set();nodes=0
    for line in Path(path).read_text().splitlines():
        a=line.split();j,idx,code,w,v=map(int,a[:5]);assert 0<=j<len(survivors) and j not in seen
        assert (idx,code,w,v)==survivors[j] and a[5]=='EXCLUDE',line
        seen.add(j);nodes+=int(a[7])
    assert len(seen)==len(survivors)
    return nodes

def main():
    p=argparse.ArgumentParser();p.add_argument('census');p.add_argument('f1pack');p.add_argument('f1match');p.add_argument('f0pack');p.add_argument('certledger');a=p.parse_args()
    census=Path(a.census).read_bytes();assert hashlib.sha256(census).hexdigest()=='96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81'
    supports=[tuple(map(int,l.split())) for l in census.decode().splitlines()];assert len(supports)==1479
    r1,s1,t1=check_pack(a.f1pack,supports,True);n=check_match(a.f1match,s1)
    r0,s0,t0=check_pack(a.f0pack,supports,False)
    print('F1',len(r1),t1,len(s1),n);print('F0',len(r0),t0,len(s0))
    certs={};actions=0
    for line in Path(a.certledger).read_text().splitlines():
        if not line or line.startswith('#'):continue
        idx,code,d,st,nv,nc,pa,cnf,lrat=line.split()
        key=(int(idx),int(code),-1);d=int(d)
        assert key in r0 and (key,d) not in certs and st=='UNSAT_LRAT'
        assert all(int(x)>0 for x in (nv,nc,pa)) and re.fullmatch('[a-f0-9]{64}',cnf) and re.fullmatch('[a-f0-9]{64}',lrat)
        certs[key,d]=int(pa);actions+=int(pa)
    missing=[]
    for key,vals in sorted(r0.items()):
        if not vals or (key,-1) in certs:continue
        ds={decode(v)[0] for v in vals}
        missing.extend((key,d) for d in sorted(ds) if (key,d) not in certs)
    print('checked certificates',len(certs),'actions',actions,'uncovered partition/deficits',missing)
    assert not missing
if __name__=='__main__':main()
