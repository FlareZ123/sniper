#!/usr/bin/env python3
"""Solver-free replay of the exact disconnected-exterior certificates."""
from pathlib import Path
import base64, hashlib, lzma, json
from collections import defaultdict
import component as c

D=Path(__file__).resolve().parent
raw=base64.b64decode(''.join((D/f'weights.part{i:02d}').read_text() for i in range(4)),validate=True)
assert hashlib.sha256(raw).hexdigest()=='adc18029a87b252da917f88587d37b01b0041d274eec74a286df298bcd8c1c93'
data=lzma.decompress(raw); pos=0
assert len(data)==13262
def vi():
    global pos
    x=0; s=0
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
for fn,d in meta:
    M=c.build(d['r'],d['d'],d['code'],d['strength'],outer_edge=d['outer_edge'],signature=d.get('signature'))
    if 'certs' in d:
        obj={i:x[3] for i,x in enumerate(M.names) if x[0]=='X' and x[1]==0 and x[2]==1 and x[3]}
        for x in d['certs']:
            assert x['kind']=='cross' and x['scale']>0 and x['sign'] in (1,-1)
            w=weights(x['nweights']);L=exact(M,obj,x['sign'],x['scale'],w);B=-((-L)//x['scale']);assert L==x['numerator'] and B==x['bound']
            bounds.append((d['code'],d.get('signature'),x['sign'],B));print('PASS',d['code'],d.get('signature'),x['sign'],B,len(w))
    else:
        w=weights(d['nweights']);g=c.verify(M,w);assert g==d['gap'] and g>0;gaps.append((d['code'],d['signature']));print('PASS',d['code'],d['signature'],len(w),g)
assert pos==len(data)
assert bounds==[(3,None,1,10),(3,None,-1,-19),(7,None,1,5),(7,None,-1,-24),(7,[1],-1,-15)]
assert gaps==[(3,[1]),(3,[1,1]),(7,[1,1]),(7,[1,0,1])]
print('ALL EXACT: 5 bounds and 4 contradictions')
