#!/usr/bin/env python3
"""Compact sharded forest; generation and literal replay remain separate.
No unverified guide exclusion is imported. A compact replay regenerates
numerical proposals and checks all resulting inequalities exactly.
"""
from fractions import Fraction as F
from pathlib import Path
from collections import Counter
import argparse,base64,bz2,hashlib,json
import difference_profile11 as d
p=d.p

def compact(src,out,part,parts,start,stop):
    R=[];H=hashlib.sha256();counts=Counter()
    with open(src,'rb') as f:
        for line in f:
            H.update(line);i,path,raw,w=json.loads(line);r=base64.b64decode(raw,validate=True)
            assert r and 255 not in r;R.append((i,r));counts.update(r)
    expected=[i for i in range(max(0,start),min(stop,23694)) if i%parts==part]
    assert [i for i,r in R]==expected,('missing or unexpected guide leaf',len(R),len(expected))
    raw=b''.join(r+b'\xff' for i,r in R)
    data={'target':'37/100','guide_sha256':'e1d01d815442f1875fde28d88a1ea874fd0fa2900410b0e30035194eb8ffe2d2','part':part,'parts':parts,'start':start,'stop':stop,'leaves':len(R),'nodes':len(raw)-len(R),'codes':dict(counts),'raw_sha256':hashlib.sha256(raw).hexdigest(),'literal_sha256':H.hexdigest(),'forest':base64.b64encode(bz2.compress(raw)).decode()}
    Path(out).write_text(json.dumps(data,separators=(',',':'))+'\n')
    print('COMPACT',json.dumps({k:v for k,v in data.items() if k!='forest'}),flush=True)

def load(path):
    z=json.loads(Path(path).read_text());assert z['target']=='37/100' and z['guide_sha256']=='e1d01d815442f1875fde28d88a1ea874fd0fa2900410b0e30035194eb8ffe2d2'
    assert 0<=z['part']<z['parts']
    raw=bz2.decompress(base64.b64decode(z['forest'],validate=True));assert hashlib.sha256(raw).hexdigest()==z['raw_sha256'];R=raw.split(b'\xff');assert R.pop()==b'' and len(R)==z['leaves'] and len(raw)-len(R)==z['nodes']
    ids=[i for i in range(max(0,z['start']),min(z['stop'],23694)) if i%z['parts']==z['part']];assert len(ids)==len(R)
    return dict(zip(ids,R)),z

def replay(paths,guide,allow_partial=False):
    R={};m=p.Model(F(37,100));G=json.loads(Path(guide).read_text());assert G['sha256']=='e1d01d815442f1875fde28d88a1ea874fd0fa2900410b0e30035194eb8ffe2d2' and G['leaves']==23694 and m.D<=4*F(G['target'])-1
    for path in paths:
        a,z=load(path);assert not R.keys()&a.keys(),('overlap',path);R.update(a)
    if not allow_partial:assert set(R)==set(range(G['leaves']))
    counts=Counter();low=None;n=0
    for i,path,A in p.guide_leaves(guide):
        if i not in R:continue
        raw=R.pop(i);stack=[A]
        for t in raw:
            assert stack;B=m.restrict(stack.pop())
            if B is None:assert t==63;counts['empty']+=1;continue
            assert t!=63
            if t in (0,61,62):
                b=d.DifferenceBox(m,B)
                if t==62:assert b.impossible;counts['pair' if b.pair_impossible else 'profile']+=1;continue
                assert not b.impossible
                _,lb,w,phase=b.solve();assert w is not None,('no exact dual',i,t,B)
                # A valid phase proof can replace an area proof and vice versa.
                assert b.phase(w)>0 if phase else b.dual(w)>=m.target
                counts['phase' if phase else 'dual']+=1;counts['cuts']+=len(b.cuts)
                if not phase:low=lb if low is None else min(low,lb)
            else:
                assert 1<=t<=60 or t>=64;k,g=('add',t-64) if t>=64 else ('split',t-1);counts[k]+=1;stack.extend(reversed(m.children(B,k,g)))
        assert not stack;n+=1
    assert not R
    print('COMPACT REPLAY PASS',n,dict(counts),'min',low,flush=True)

if __name__=='__main__':
    a=argparse.ArgumentParser();sub=a.add_subparsers(dest='mode',required=True);c=sub.add_parser('compact');c.add_argument('src');c.add_argument('out');c.add_argument('--part',type=int,required=True);c.add_argument('--parts',type=int,required=True);c.add_argument('--start',type=int,default=0);c.add_argument('--stop',type=int,default=23694);r=sub.add_parser('replay');r.add_argument('files',nargs='+');r.add_argument('--guide',default=str(Path(__file__).with_name('global3625_skeleton.json')));r.add_argument('--allow-partial',action='store_true');q=a.parse_args()
    if q.mode=='compact':compact(q.src,q.out,q.part,q.parts,q.start,q.stop)
    else:replay(q.files,q.guide,q.allow_partial)
