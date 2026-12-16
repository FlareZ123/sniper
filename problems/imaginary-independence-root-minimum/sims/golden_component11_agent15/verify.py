#!/usr/bin/env python3
"""Solver-free replay: 14 contradictions and two integer objective bounds."""
from pathlib import Path
import base64,hashlib,lzma,json
from collections import defaultdict
import component11 as c
D=Path(__file__).resolve().parent
raw=base64.b64decode(''.join((D/f'weights.part{i:02d}').read_text() for i in range(5)),validate=True)
assert hashlib.sha256(raw).hexdigest()=='4ddbc735102d94c7fb3315d8fb431ffb51658ec9c15ecc1f402c241a39b54423'
data=lzma.decompress(raw);pos=0
assert len(data)==17751

def vi():
    global pos
    x=0;s=0
    while True:
        a=data[pos];pos+=1;x|=(a&127)<<s;s+=7
        if a<128:return x

def weights(n):
    w=[];i=0
    for _ in range(n):
        i+=vi();v=vi();assert v>0;w.append((i,v))
    return w

def exact(M,obj,sign,scale,w):
    L=defaultdict(int,{i:sign*scale*v for i,v in obj.items()});rhs=0
    for i,v in w:
        assert 0<=i<len(M.rows) and isinstance(v,int) and v>=0
        rhs+=v*M.bs[i]
        for j,x in M.rows[i].items():L[j]+=v*x
    return sum(min(0,v)*M.U[j] for j,v in L.items())-rhs

meta=json.loads((D/'weights.meta.json').read_text());bounds=[];gaps=[]
for d in meta:
    code,lo,hi,sig,profiles=d['code'],d['lo'],d['hi'],d['sig'],d.get('profiles',False)
    M=c.build(code,lo,hi,sig,profiles)
    if 'certs' in d:
        obj={i:x[3] for i,x in enumerate(M.names) if x[0]=='X' and x[1]==0 and x[2]==1 and x[3]}
        for x in d['certs']:
            assert x['kind']=='cross' and x['scale']>0 and x['sign']==-1
            w=weights(x['nweights']);L=exact(M,obj,x['sign'],x['scale'],w);B=-((-L)//x['scale']);assert L==x['numerator'] and B==x['bound']
            bounds.append((code,lo,hi,sig,-B));print('BOUND',code,sig,-B,len(w))
    else:
        w=weights(d['nweights']);g=c.c.verify(M,w);assert g==d['gap'] and g>0;gaps.append((code,lo,hi,sig,profiles));print('PASS',code,lo,hi,sig,profiles,len(w),g)
assert pos==len(data)
assert bounds==[(31,14,32,None,26),(63,9,33,None,29)]
assert gaps==[(7,14,28,None,False),(13,14,28,None,False),
              (31,14,26,[1],False),(31,17,26,[1,1],False),(31,24,26,[1,0,1],False),(31,25,26,[1,1,1],False),(31,26,26,[1,2,1],False),
              (63,17,29,[1,1],False),(63,24,29,[1,0,1],False),(63,25,29,[1,1,1],False),(63,26,29,[1,2,1],False),(63,29,29,[1,0,0,1],False),(63,29,29,[1,0,0,0,0,0,0,1],False),(63,9,29,[1],True)]
print('ALL EXACT: two bounds and 14 contradictions')
